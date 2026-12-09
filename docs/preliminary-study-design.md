# Preliminary study design

This protocol supports Chapters 1 and 2. It describes a planned experiment, not completed implementation or observed results. Model, scaffold revision, numerical budgets, eligible task identifiers and repetition count must be frozen before analysing outcomes.

## Task population and environment qualification

Use Python issue-resolution tasks from SWE-bench Lite with pinned dataset and repository revisions. Qualify environments before repair-policy runs. Record task ID, repository, base commit, container digest, dependency lock, test commands, baseline collection results and exclusion reason. Exclude only on predefined environment or task-validity criteria, never on a policy's failure to repair the task. Publish the final manifest and counts by repository.

Separate a pilot set for controller development from the final comparison set. Do not tune commands or stopping policies on withheld outcomes from final tasks. Reproduction-test generation failure does not remove a task from the primary comparison denominator: it is a policy outcome.

## Information boundary

The agent sees the issue and buggy source checkout, its editable implementation files and visible development tools. Protect existing tests, controller-owned reproduction tests, check commands and evidence files from modification. Do not provide later local Git history, reference patches, benchmark test patches, withheld test names or evaluation logs during repair. Restrict network access to the model endpoint and resources explicitly common to all conditions; materialise dependencies beforehand.

The controller can execute development checks and return specified diagnostics. It cannot edit source code or read withheld tests. Final evaluation runs separately in a clean environment from a frozen source diff. A pass in the development container alone is insufficient.

These controls establish a run-time boundary, not a proof of absence of training contamination. Report known solution hints in issue text and provenance limitations.

## Primary configurations

1. **Baseline:** fixed repair agent with optional development checking and its own submission decision.
2. **Regression gate:** same agent, but acceptance requires a fixed syntax check, applicable import smoke checks and a fixed visible regression suite.
3. **Reproduction gate:** same regression requirements plus a frozen issue-specific reproduction test.

Select commands before policy comparison. Apply import checks only where the repository has a supported smoke command; do not import every module indiscriminately. Record the applicability rule. Establish pre-existing regression failures and collection counts during qualification. A check must execute its expected tests: zero collection, skipped required tests, or invocation errors cannot count as success.

Limited static analysis is an exploratory extension. If included, freeze its scope and baseline findings and report it as a separate condition rather than adding new lint failures to the primary gate without notice.

## Reproduction policy: primary online setting

Generate a test from only the report and buggy repository state, before candidate repair. Count all generation calls, executions and test-repair attempts against the reproduction policy's declared allowance. Require an issue-related failure on the buggy state and repeat it in fresh processes to detect flakiness; dependency errors, unrelated timeouts and import failures are not evidence of issue reproduction. Record the assertion's rationale and the failure type. Freeze and hash the test before repairing source code.

Do not use the reference patch to construct, repair, select or tune this primary test. If generation fails within its allowance, record `test_unavailable`; the reproduction condition abstains rather than silently reverting to the regression condition. Such tasks remain in the assigned-task denominator. Report generation coverage and its cost.

The agent may read a frozen reproduction test and receive its diagnostics, but cannot modify it. Check integrity before and after each run. Fixed checks may be visible; the *evaluation* suite remains withheld.

## Retrospective test qualification

After policy runs and final decisions are frozen, execute generated tests against the reference repair to assess fail-before/pass-after behaviour. These outcomes cannot trigger regeneration, extra repair attempts or task exclusions from the primary analysis. Report results on reference-qualified tests only as a labelled subset, including its coverage and selection bias.

A separate reference-assisted experimental arm may prequalify tests, but must be labelled an oracle-assisted setting and report additional setup cost. It is not the primary deployment-realistic result.

## Budget, retry and stopping rules

Freeze model version, temperature, prompts outside treatment-specific instructions, context allowance, available tools and repository state. Use common ceilings for model calls/tokens, commands and wall-clock time. Record actual expenditure, since early stopping and gate failures can consume different amounts.

Controller calls and test-generation calls are not free. If a frozen test is reused across repeated repair runs, report both one-time setup cost and amortised cost; do not mix the two silently. Final withheld evaluation and diagnostic evaluation of rejected candidates are measurement costs, reported separately from the repair budget.

A failed gate returns the same defined diagnostic format: check identity, status, exit code, bounded failure output and remaining budget. The controller does not suggest edits. Retry only when all remaining ceilings permit it. Stop on acceptance, explicit agent stop, unavailable required test, fatal environment failure or budget exhaustion. Never grant another retry after withheld feedback.

A gate that times out or crashes yields `unknown` evidence, not a pass. Report whether a timeout is caused by a candidate or by unrelated infrastructure where adjudication permits. Keep candidate and environment failures distinct.

## Outcomes and denominators

For N assigned task-runs, A accepted final patches and S accepted patches passing withheld evaluation:

- Acceptance reliability = S / A; undefined when A = 0.
- Acceptance rate = A / N.
- Delivered repair yield = S / N.
- False-acceptance proportion among accepted patches = (A − S) / A when all accepted outcomes are known.

If an accepted patch has an unresolved infrastructure outcome, do not call it either successful or faulty. Retain the accepted count, disclose the unknowns and report reliability bounds or an explicitly evaluable subset with its denominator. A conservative delivery measure counts only confirmed successes, accompanied by the unknown count.

Evaluate the last retained candidate for non-accepted runs separately where feasible, to distinguish a useful but rejected candidate from a genuinely unsuccessful search. These diagnostic successes are not delivered repairs. Do not call all non-accepted runs false rejections. Candidate-level rejection metrics require independent labels for rejected patches and must state the sampled candidate population.

Report token usage, model calls, command count, check durations, total latency distribution, monetary spend, gate failure categories, generation failures and budget exhaustion. Specify currency, model price/version and accounting date. Cost per successful delivered repair is undefined at zero successes.

## Attribution and uncertainty

Pair runs by task and repetition index; randomise condition order to reduce infrastructure and service-time effects. A shared seed is not assumed to produce identical stochastic trajectories once policy feedback diverges. Use paired task-level differences and uncertainty intervals that respect repeated runs within tasks; report raw counts and repository strata. Freeze repetition count and budget levels before final analysis.

The primary contrast is a *policy effect*: filtering plus diagnostic feedback plus budget reallocation. To isolate discrimination, apply alternative check sets to a common pool of frozen candidate diffs without further repair. Do not interpret that post-hoc filtering study as the effect on interactive search.

For check ablations, report both policy-level reruns and, where available, common-candidate comparisons; their questions differ. Do not infer the marginal value of a check solely from whichever check happened to fail first in a short-circuited gate.

## Evidence to retain

Retain task/run IDs, condition, model and scaffold versions, prompts, tool actions, candidate hashes and diffs, immutable test hashes, collection counts, commands and exit statuses, feedback, stop reasons and budget use. Store final acceptance decisions before attaching withheld results. Use the same candidate hash for a check and its reported outcome.

Report source regressions, issue misunderstandings, invalid or flaky validators, collection failures, environment faults and budget exhaustion separately. Keep uncertain classifications visible rather than assigning a convenient correctness label.
