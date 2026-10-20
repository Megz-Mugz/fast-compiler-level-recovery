import subprocess
import time


executables = [
    "execs/basicmath/basicmath_small_before_20261020_1302",
    "execs/basicmath/basicmath_small_after_20261020_1302",
]


for executable in executables:
    print("Benchmarking {}".format(executable))

    # Run 20 warm-up iterations.
    for _ in range(20):
        subprocess.run(
            [executable],
            stdout=subprocess.DEVNULL,
            stderr=subprocess.DEVNULL,
            check=True,
        )

    times = []

    # Run 80 measured iterations.
    for _ in range(1000):
        # Python 3.6 does not have perf_counter_ns().
        start = time.perf_counter()

        subprocess.run(
            [executable],
            stdout=subprocess.DEVNULL,
            stderr=subprocess.DEVNULL,
            check=True,
        )

        end = time.perf_counter()

        # Convert seconds to nanoseconds.
        elapsed_ns = (end - start) * 1_000_000_000
        times.append(elapsed_ns)

    average_ns = sum(times) / len(times)

    print("Average: {:.3f} microseconds".format(
        average_ns / 1_000.0
    ))

    print("Average: {:.6f} milliseconds".format(
        average_ns / 1_000_000.0
    ))

    print()