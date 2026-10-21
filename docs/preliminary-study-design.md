# Preliminary study design

## Scope

The initial experiment will use Python repository-level bug-fixing tasks from SWE-bench Lite. Python is selected to keep the language, test conventions, and execution environment fixed during the first study. The task set will be restricted to instances that build in the pinned container environment and for which the benchmark evaluation can be run without modification.

The repair agent, model, repository checkout, shell access, available development tools, context limit, and task-level budget will be identical in every condition. Independent evaluation tests will not be mounted, copied, named, or exposed to the agent or to the validation controller during repair.

## Configurations

The first comparison contains three configurations:

1. **Baseline.** The repair agent may run development checks and submits when it decides that the patch is ready.
2. **Regression gate.** An external controller accepts a submission only after syntax/import checks and the repository's visible regression tests pass.
3. **Reproduction-test gate.** The controller applies the regression gate and an issue-specific reproduction test.

The controller is not allowed to modify the patch. It records the outcome of each check and returns only a concise failure signal to the repair agent when another attempt is permitted.

## Reproduction tests

For each selected issue, a reproduction test will be created from the issue report and the pre-fix repository state. It will be retained only if it satisfies the following criteria:

1. it fails on the benchmark's buggy revision;
2. it passes on the reference patch supplied with the benchmark;
3. it runs deterministically in the pinned environment; and
4. it does not import or inspect the independent evaluation tests.

The test author will record the issue identifiers, test location, commands, pre-fix failure, and reference-patch result. Tests that cannot meet these criteria will be excluded before running repair experiments.

## Budget, retry, and stopping rules

Each task receives the same predefined maximum number of model calls, wall-clock time, and command executions in every configuration. A failed mandatory check consumes budget. A configuration may request another repair attempt only while all remaining limits permit it. Execution stops when a patch is accepted, the agent explicitly stops, a non-recoverable environment error occurs, or any task-level limit is exhausted. No configuration receives an additional retry after seeing an independent evaluation result.

## Outcomes

The primary measure is acceptance reliability: the number of accepted patches that pass independent evaluation divided by all accepted patches. The secondary measure is task repair success: the number of assigned tasks whose final patch passes independent evaluation divided by all assigned tasks. The study will additionally report acceptance rate, false-acceptance rate, false-rejection rate where measurable, model calls, command executions, elapsed time, and monetary cost.
