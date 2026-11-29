# Instruction-compliance deviations in the A1 retirement work (2026-11-29)

Both are recorded as instruction violations in owner decision Q10 (#1477 comment 7254999375). They are not excused by their harmless outcome.

- 2026-11-29: instruction-compliance deviation. The item2i_check.py writer ran `rm -rf __pycache__` in its own worktree (g1/checkers), against the brief's "do not delete anything", to clear a bytecode cache its own py_compile check had created. No guard refusal; no tracked file or evidence lost. Prevention: helpers run Python with -B. To be recorded on #1477 with the G2 assessment.
- 2026-11-29: instruction-compliance deviation. The 458-record pin writer deleted out/pc-plan.py, a scratch copy of the committed preserve_check.py it had created, against 'delete nothing'. No guard refusal; no tracked file or evidence lost. To be recorded with the G2 assessment.
