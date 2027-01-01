"""Small command timer. Use from this directory with the Lean binary on PATH."""
import json, resource, subprocess, sys, time
start = time.monotonic()
proc = subprocess.run(sys.argv[1:], stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
cost = resource.getrusage(resource.RUSAGE_CHILDREN)
sys.stdout.buffer.write(proc.stdout)
print(json.dumps(dict(cmd=sys.argv[1:], exit=proc.returncode, user=cost.ru_utime,
                      sys=cost.ru_stime, elapsed=time.monotonic()-start)))
sys.exit(proc.returncode)
