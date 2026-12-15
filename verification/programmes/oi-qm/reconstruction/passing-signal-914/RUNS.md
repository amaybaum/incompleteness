# Execution record

[Scope](SCOPE.md) · [Reproduction and output fields](METHOD.md)

Codex scientific author, 15 December 2026 UTC. Baseline `a568a11c6baf2297adc56b6e7ff1ed2aaedbee44`. Standard library with CPython 3.12.14 on Linux. The [admission](ADMISSION.md) decision preceded any run. No package installation, Lean, Lake, external source of updates, random input or timed device control. Each serial launch used Bash, CPU 2 and a virtual memory limit of 524288 KiB. Shell start and finish include interpreter startup. Peak RSS uses the Python process high-water mark in KiB. Timings include setup, measured before the command and immediately after exit. Author and reviewer budgets are separate.

## Author commands

The full validation command and hashes are in [CONTROLS.md](CONTROLS.md). In execution order after validation

```sh
( ulimit -v 524288 && timeout -s KILL 5s taskset -c 2 python3 -B -c 'import resource,sys
for p in sys.argv[1:]:
    compile(open(p,"rb").read(),p,"exec")
print(sys.version_info[:3], resource.getrusage(resource.RUSAGE_SELF).ru_maxrss)' study.py primary.py challenge.py )
```

The compile step checks syntax only and executes none of the compiled modules.

| Operation | Start UTC | End UTC | Elapsed s | User s | System s | Peak RSS | Exit | Allocated keys used |
|---|---|---|---|---|---|---|---|---|
| Validation | 08:56:00.556865 | 08:56:00.888925 | 0.332060 | 0.267 | 0.062 | 10496 | 0 | 29 |
| Compile | 09:06:24.818002 | 09:06:24.935099 | 0.117097 | 0.081 | 0.033 | 9856 | 0 | 0 |
| Primary | 09:11:00.599435 | 09:11:02.022740 | 1.423305 | 1.357 | 0.066 | 19692 | 0 | 126 |
| Challenge | 09:13:11.642826 | 09:13:11.977880 | 0.335054 | 0.265 | 0.069 | 15960 | 0 | 21 |

The primary comparison used

```sh
( ulimit -v 524288 && timeout -s KILL 48s taskset -c 2 python3 -B primary.py )
```

After the primary comparison and [the prediction](PREDICTION.md), the coordinator confirmed the [prediction checkpoint](https://github.com/amaybaum/incompleteness/pull/1959#issuecomment-7729667581) at 09:12:54 UTC. This timestamp records the order of work. The prediction and the full data are here. The last command was

```sh
( ulimit -v 524288 && timeout -s KILL 20s taskset -c 2 python3 -B challenge.py )
```

**Author total** 2.207516 elapsed seconds, peak Python RSS 19,692 KiB. Author scratch below 1 MiB at the last execution and below 3 MiB including the record copy and subsequent text. Four program invocations with exit 0, no failures, retries or extra trajectories. The 176 charged keys include 29 calibration and scorer keys, 126 primary, 12 altered preparation and nine relay. Duplicate starts remain charged. No design reached mark interventions. The investigative limits in [SCOPE.md](SCOPE.md) are unchanged. Reading the written tables, reference lookup, text editing and file integrity checks are outside the measured numerical programs.

## Expected deterministic files

Together with [the control digests](CONTROLS.md), these identify the exact programs and data used here. Hash the file bytes including the final LF.

```text
5432b5b4b0f098013ce495e1415f77f6acdcb4cfc6a0d29ff3a384288613119f  study.py
c395f63bda21cc900fe18d261f7d351ec136293c9dbeb247d5f31a12b9fb5dd7  primary.py
5293c739f470d55a96846d6567f02ad57b7a85df37c69aa3a48af59f07d5a118  challenge.py
e4135e22686efaab9e330faf3f7219ea9647df7d77a98a4fec36f0834fc4d7eb  designs.tsv
df5388e51adbe00564a68d303b411f13a1aec3cb3a8dbcfb892cc13c51b92a6d  assessment.json
d345ededea5bb9a0037ff82f63652f77820494bad5dbbd6f4872e36a3db5559b  base.json
ce1f8d8833804eea439699ad7e9d68181d12ec38ef7654a7c65ab02fff0aae05  contacts.json
9db9d6a9a6df70731b5311a3b18697d5297d45feeff74a0377f8cea990e96786  observations.json
4c3f5e0b731dd784c8ef36f696e648461e816706e847b99ecdd9d447640eb251  emission.json
9c339379d8319fe3b40b7e1e4a17da5a4b6ad03bf42d26d1a29321fe592ed597  local.json
ca3d163bab055381827226140568f3bef7eaac187cebd76878e0b63e9e442356  edits.json
ce498e694c614a961d969964d9b8ab62de1440ebcc80ce22a83778d957fc37a7  ancestors.json
6d82d217af47fe24df0383a66a495ef21a4e66b9ba4b8ff3406c6175578e2429  phases.json
25c170ad143d59e5229abfc14d25e60825b42e32aad2aef943708286c8aa74bb  PREDICTION.md
3627d14a038e4e76fcbce5d56a66d3e39d1277cc6f0ae83e85012ad4a7177907  challenge.json
9e05aa770cce49668e0e92b937546bb4940da2835ceea25a04d7d3f4b10a1e92  challenge-local.json
```
