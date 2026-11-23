#!/usr/bin/env bash
set -euo pipefail

choose_python_bin() {
  local candidate
  for candidate in "${PYTHON_BIN:-}" python python3 python3.12 python3.11 python3.10; do
    if [[ -n "${candidate}" ]] && command -v "${candidate}" >/dev/null 2>&1; then
      if "${candidate}" -c 'import sys; raise SystemExit(0 if sys.version_info >= (3, 10) else 1)' >/dev/null 2>&1; then
        command -v "${candidate}"
        return 0
      fi
    fi
  done
  return 1
}

PYTHON_BIN="$(choose_python_bin)"
UV_BIN="$(command -v uv || true)"
TMP_ROOT="$(mktemp -d /tmp/continuity-loop-prepublish.XXXXXX)"
PACKAGE_OUT="${TMP_ROOT}/dist"
WHEEL_VENV="${TMP_ROOT}/wheel-venv"

contains_fixed() {
  local needle="$1"
  local file="$2"

  if command -v rg >/dev/null 2>&1; then
    rg -F --quiet "$needle" "$file"
    return $?
  fi

  grep -F "$needle" "$file" >/dev/null
}

SECURITY_WORKFLOW=".github/workflows/security.yml"
if [[ ! -f "$SECURITY_WORKFLOW" ]]; then
  echo "Continuity Loop prepublish checks expected ${SECURITY_WORKFLOW}." >&2
  exit 1
fi
if ! contains_fixed "gitleaks" "$SECURITY_WORKFLOW"; then
  echo "Continuity Loop prepublish checks expected gitleaks in ${SECURITY_WORKFLOW}." >&2
  exit 1
fi

run_ruff() {
  if [[ -n "${UV_BIN}" ]]; then
    "${UV_BIN}" run --extra dev --python "${PYTHON_BIN}" ruff check .
    "${UV_BIN}" run --extra dev --python "${PYTHON_BIN}" ruff format --check .
  else
    "${PYTHON_BIN}" -m ruff check .
    "${PYTHON_BIN}" -m ruff format --check .
  fi
}

run_pytest() {
  if [[ -n "${UV_BIN}" ]]; then
    "${UV_BIN}" run --extra dev --python "${PYTHON_BIN}" pytest
  else
    "${PYTHON_BIN}" -m pytest
  fi
}

run_python() {
  if [[ -n "${UV_BIN}" ]]; then
    "${UV_BIN}" run --extra dev --python "${PYTHON_BIN}" python "$@"
  else
    "${PYTHON_BIN}" "$@"
  fi
}

run_agent_resume_guard() {
  if [[ -n "${UV_BIN}" ]]; then
    "${UV_BIN}" run --extra dev --python "${PYTHON_BIN}" agent-resume-guard "$@"
  else
    "${PYTHON_BIN}" -m ai_agent_resume_guard "$@"
  fi
}

run_continuity_loop() {
  if [[ -n "${UV_BIN}" ]]; then
    "${UV_BIN}" run --extra dev --python "${PYTHON_BIN}" continuity-loop "$@"
  else
    PYTHONPATH=src "${PYTHON_BIN}" -c \
      'import sys; from ai_agent_resume_guard.cli import continuity_main; raise SystemExit(continuity_main(sys.argv[1:]))' \
      "$@"
  fi
}

run_doneproof_continuity() {
  if [[ -n "${UV_BIN}" ]]; then
    "${UV_BIN}" run --extra dev --python "${PYTHON_BIN}" doneproof-continuity "$@"
  else
    PYTHONPATH=src "${PYTHON_BIN}" -c \
      'import sys; from ai_agent_resume_guard.cli import doneproof_main; raise SystemExit(doneproof_main(sys.argv[1:]))' \
      "$@"
  fi
}

run_ruff
run_pytest
run_python -m compileall -q src tests
./scripts/privacy_check.sh
run_continuity_loop --version
run_doneproof_continuity --version
run_agent_resume_guard --version
run_continuity_loop --root "${TMP_ROOT}/smoke" init --force
run_continuity_loop --root "${TMP_ROOT}/smoke" ingest --adapter-export examples/multi-lineage-adapter-export.json
run_continuity_loop --root "${TMP_ROOT}/smoke" pick-session --format json >"${TMP_ROOT}/selection.json"
run_continuity_loop --root "${TMP_ROOT}/smoke" doctor
run_python -m build --outdir "${PACKAGE_OUT}"
run_python -m twine check "${PACKAGE_OUT}"/*
"${PYTHON_BIN}" -m venv "${WHEEL_VENV}"
"${WHEEL_VENV}/bin/python" -m pip install --quiet --disable-pip-version-check --no-deps \
  "${PACKAGE_OUT}"/continuity_loop-*-py3-none-any.whl
"${WHEEL_VENV}/bin/continuity-loop" --version
"${WHEEL_VENV}/bin/doneproof-continuity" --version
"${WHEEL_VENV}/bin/agent-resume-guard" --version
"${WHEEL_VENV}/bin/continuity-loop" --root "${TMP_ROOT}/installed-smoke" init --force
"${WHEEL_VENV}/bin/continuity-loop" --root "${TMP_ROOT}/installed-smoke" doctor

echo "Continuity Loop prepublish checks passed."
