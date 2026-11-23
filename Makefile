.PHONY: test lint format-check compile privacy package prepublish smoke

PYTHON ?= $(shell for candidate in python python3 python3.12 python3.11 python3.10; do \
	if command -v $$candidate >/dev/null 2>&1 && $$candidate -c 'import sys; raise SystemExit(0 if sys.version_info >= (3, 10) else 1)' >/dev/null 2>&1; then \
		command -v $$candidate; \
		break; \
	fi; \
done)
UV := $(shell command -v uv 2>/dev/null)
SMOKE_ROOT := $(shell mktemp -d /tmp/continuity-loop-smoke.XXXXXX)

ifeq ($(strip $(UV)),)
RUFF = $(PYTHON) -m ruff
PYTEST = $(PYTHON) -m pytest
PYTHON_RUN = $(PYTHON)
AGENT_RESUME_GUARD = $(PYTHON) -m ai_agent_resume_guard
CONTINUITY_LOOP = $(PYTHON) -c 'import sys; from ai_agent_resume_guard.cli import continuity_main; raise SystemExit(continuity_main(sys.argv[1:]))'
DONEPROOF_CONTINUITY = $(PYTHON) -c 'import sys; from ai_agent_resume_guard.cli import doneproof_main; raise SystemExit(doneproof_main(sys.argv[1:]))'
BUILD = $(PYTHON) -m build
else
RUN_DEV = $(UV) run --extra dev --python $(PYTHON)
RUFF = $(RUN_DEV) ruff
PYTEST = $(RUN_DEV) pytest
PYTHON_RUN = $(RUN_DEV) python
AGENT_RESUME_GUARD = $(RUN_DEV) agent-resume-guard
CONTINUITY_LOOP = $(RUN_DEV) continuity-loop
DONEPROOF_CONTINUITY = $(RUN_DEV) doneproof-continuity
BUILD = $(RUN_DEV) python -m build
endif

test:
	@$(PYTEST)

lint:
	@$(RUFF) check .

format-check:
	@$(RUFF) format --check .

compile:
	@$(PYTHON_RUN) -m compileall -q src tests

privacy:
	@bash scripts/privacy_check.sh

package:
	@if $(BUILD) >$(SMOKE_ROOT)/build.log 2>&1; then \
		if $(PYTHON_RUN) -m twine check dist/* >$(SMOKE_ROOT)/twine.log 2>&1; then \
			echo "package build passed"; \
		else \
			sed "s#$(CURDIR)#<repo>#g" $(SMOKE_ROOT)/twine.log >&2; \
			exit 1; \
		fi; \
	else \
		sed "s#$(CURDIR)#<repo>#g" $(SMOKE_ROOT)/build.log >&2; \
		exit 1; \
	fi

smoke:
	@$(CONTINUITY_LOOP) --version
	@$(DONEPROOF_CONTINUITY) --version
	@$(AGENT_RESUME_GUARD) --version
	@$(CONTINUITY_LOOP) --root $(SMOKE_ROOT) init --force
	@$(CONTINUITY_LOOP) --root $(SMOKE_ROOT) ingest --adapter-export examples/multi-lineage-adapter-export.json
	@$(CONTINUITY_LOOP) --root $(SMOKE_ROOT) pick-session --format json >$(SMOKE_ROOT)/pick-session.json
	@$(CONTINUITY_LOOP) --root $(SMOKE_ROOT) doctor

prepublish: lint format-check test compile privacy smoke package
