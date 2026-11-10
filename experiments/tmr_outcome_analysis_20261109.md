# TMR outcome analysis: 2026-11-09 campaigns

The companion `tmr_outcome_sites_20261109.csv` contains one row for every SDC and crash across Basicmath, LULESH, qsort, stringsearch, and HeFFTe, with the campaign trial number, LLTFI fault index, dynamic cycle, flipped bit, indexed instruction and function, error message, and the first differing output line for SDCs. `fi_index` is a static instruction ID, not the trial number; use the campaign's `llfi/program-llfi_index.ll` to locate it. Categories below describe **where the fault was injected**, not a confirmed stack trace or an independently replayed root cause. Each record had one mapped instruction.

## SDCs

| Injection site | Basicmath | LULESH | qsort | stringsearch | HeFFTe | Total |
|---|---:|---:|---:|---:|---:|---:|
| Final majority-vote result (`tmr.voted` select) | 24 | 2 | 31 | 2 | 19 | 78 |
| Unreplicated call result | 0 | 0 | 3 | 0 | 6 | 9 |
| Unreplicated PHI result | 0 | 0 | 2 | 0 | 0 | 2 |
| Unreplicated `extractvalue` | 0 | 0 | 0 | 0 | 7 | 7 |
| Load result | 0 | 0 | 0 | 0 | 3 | 3 |
| **Total** | **24** | **2** | **36** | **2** | **35** | **99** |

A fault in the final vote's result happens after the copies have been compared; the resulting value is consumed without another vote. This is distinct from claiming that the majority comparison chose the wrong replica. Examples:

- Basicmath trial `0-451`, index 1169, targets a floating-point vote in `SolveCubic`; a printed solution changes from `0.489079` to `nan`. Trial `0-25`, index 1744, targets a voted branch condition in `usqrt`; `sqrt(97)` changes from `645454` to `0`.
- LULESH trial `0-947`, index 63874, targets a voted `double` in `SumElemFaceNormal`; printed `MaxAbsDiff` changes from `5.400125e-13` to `4.978347e-10`. Trial `0-986`, index 35180, targets a voted condition in `EvalEOSForElems`; `MaxAbsDiff` changes to `6.063460e-07`. These are output differences, not evidence of a particular simulation state or threshold violation.
- In qsort, 12 SDCs target index 59, the voted comparison condition in `compare`; four target index 24, a voted distance in `compare`. The resulting output order changes. Other voter cases affect input count, values or indices, as shown in the CSV.
- Both stringsearch SDCs, trials `0-420` and `0-601`, target index 28, the final vote on the `init_search` loop condition. Both change a reported match for `the` into a non-match.
- HeFFTe has 35 SDCs: 19 target the final voter result, seven an unreplicated `extractvalue`, six an unreplicated call result, and three a load result in complex-number operations. All 35 change its printed `Max error` from the golden `4.7472e-16`; observed values range from roughly `4.45e-16` to `63.5545`. Some remain below its printed tolerance (`1e-11`), while others exceed it. One voter-result example targets a pointer in a `heffte::stock::Complex` operation and coincides with `Max error` rising to `0.02468`.

For the three qsort call-result cases, trials `0-360` and `0-894` target `fscanf` return values and the program reads fewer vectors; trial `0-785` targets a `pow` return value used by all three copies of the following addition, so the vote sees a shared input. The two qsort PHI cases target a loop condition after its incoming vote (`0-960`, index 216) and the comparator's return value (`0-993`, index 84). PHIs and these calls were not replicated in the saved IR.

## Crashes

| Injection site | Basicmath | LULESH | qsort | stringsearch | HeFFTe | Total |
|---|---:|---:|---:|---:|---:|---:|
| Load result | 17 | 83 | 58 | 2 | 28 | 188 |
| Address calculation (`getelementptr`) | 11 | 83 | 42 | 3 | 47 | 186 |
| Stack allocation address (`alloca`) | 17 | 29 | 32 | 0 | 25 | 103 |
| Final voter result | 6 | 19 | 3 | 17 | 45 | 90 |
| Sign extension (`sext`) | 4 | 32 | 3 | 3 | 0 | 42 |
| Call result | 0 | 8 | 0 | 0 | 1 | 9 |
| Integer multiplication | 0 | 0 | 0 | 0 | 1 | 1 |
| Integer addition | 0 | 4 | 0 | 0 | 1 | 5 |
| **Total** | **55** | **258** | **138** | **25** | **148** | **624** |

Across these 624 trials, LLTFI reported 623 system terminations with return code `-11` (SIGSEGV) and one self-termination with return code `255`. The latter was LULESH trial `0-821`, index 22326, a voted floating-point value in `CollectDomainNodesToElemNodes`; the stored error gives no more specific cause. All 148 HeFFTe crashes report SIGSEGV. The HeFFTe campaign also had 816 benign outcomes, one hang, and zero unknowns; the hang is not included in the crash-site table. SIGSEGV identifies the termination signal, not the faulting address or the exact failing instruction.

The main plausible mechanisms, grounded in the indexed IR, are:

- **A bad address reaches a memory operation before a vote.** A replicated GEP, pointer load, or index calculation can feed a replicated load directly. For example, qsort's comparator computes three `distance` addresses and loads from each before voting on the loaded values. A corrupted replica's pointer can fault on its load even if the other two copies are correct. Among the 188 load-result sites, 149 load pointers (12 Basicmath, 55 LULESH, 54 qsort, 28 HeFFTe); the other 39 load integer values, often used in indexing. The 42 `sext` and four addition sites likewise include index calculations. These are injection-site counts, not proof that every associated crash followed this precise path.
- **A shared stack address is corrupted.** `alloca` results are not replicated, so a fault at the allocation address can affect later access to that stack object. All 103 such outcomes are SIGSEGV. In qsort, examples include the comparator's `elem1.addr`, `elem2.addr`, `distance1`, and `distance2` stack slots.
- **A pointer is corrupted after the vote.** Of 90 final-voter crash sites, 82 vote on pointers: six Basicmath, 16 LULESH, two qsort, all 17 stringsearch, and 41 HeFFTe. A bad voted pointer can reach a later load, store or call. All 17 stringsearch cases target the same `init_search` voted pointer, index 50. The remaining eight voter crash sites vote on scalars or, in LULESH’s return-code-255 trial, a double. HeFFTe’s 45 voter-result crash sites include 41 pointer votes; across its crashes, the other injection sites are 47 GEPs, 28 loads, 25 stack allocation addresses, one call result, one multiplication, and one addition.
- **An unreplicated pointer returned from a call is corrupted.** Eight LULESH and one HeFFTe call-result crashes target pointer-returning calls, including `std::vector<double>::operator[]`, `Domain` accessors, and a HeFFTe `std::min` call. A later dereference is a plausible mechanism.

## Method and limits

The five saved campaigns are `basicmath_small_tmr-20261109T175307Z`, `lulesh_tmr-20261109T175619Z`, `qsort_large_tmr-20261109T174141Z`, `stringsearch_small_tmr-20261109T174928Z`, and `heffte_tmr-20261109T211628Z` under `/scratch/rmengle/fast-compiler-level-recovery-experiments`. Each requested 1,000 LLTFI bit-flip runs, seed 3417, destination-register selection, all instruction types except `ret`. LULESH used `-s 5 -i 5`; qsort used `input_large.dat`; stringsearch had no program arguments; HeFFTe used `stock double 8 8 8 -n1`. Each campaign's own `llfi/baseline/golden_std_output` is its comparison baseline.

Outcomes reproduce `characterize_results.py`: error files containing `hang` or `crash` take precedence; absent errors, a difference in stdout after removing lines starting `Time per run:` or `Performance:` is an SDC. Thus SDC means an observed output mismatch under this rule, not necessarily a validated application-level correctness failure. For Basicmath, LULESH, qsort, and stringsearch, results have zero hangs and unknowns and respectively 921, 740, 826, and 973 benign trials. The classification uses saved outputs, fault records, and indexed IR; it does not replay faults, trace propagation, inspect a core dump, or prove causality. LLVM and LLTFI version identifiers and the full original launch commands were not established from these campaign files; do not infer them from the current environment.

