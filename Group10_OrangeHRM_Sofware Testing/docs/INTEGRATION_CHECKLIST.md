# Group 10 – Integration checklist

## Completed in this integrated package
- [x] Consolidated the common project structure.
- [x] Kept separate folders for all five members.
- [x] Preserved the Time module's local `conftest.py` and `time_ohrm.py`.
- [x] Merged the PIM helper functions required by the member-owned PIM scripts.
- [x] Added shared session caches used by Leave tests.
- [x] Added PowerShell and batch launchers for full-suite/member-level execution.
- [x] Added report/evidence directory initialization.
- [x] Compiled all Python source files successfully.
- [x] Checked `h.*` helper references in all test modules.

## Must be verified on the group's Windows machine
- [ ] Install dependencies from `requirements.txt`.
- [ ] Install Playwright Chromium.
- [ ] Run `python -m pytest --collect-only -q` and confirm test collection.
- [ ] Run one smoke test from each member folder.
- [ ] Run each member folder independently.
- [ ] Run the full suite sequentially.
- [ ] Review `reports/report.html`, `reports/results.xml`, screenshots and traces.
- [ ] Confirm all SKIP reasons are expected and documented.
- [ ] Re-run genuine FAIL cases and distinguish application defects from demo/network instability.

## Static inventory
- 16 test files.
- 461 Python test functions (`test_*`).
- 5 member folders.
- This is source inventory only; it is not a test execution result.
