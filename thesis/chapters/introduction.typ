== Background and Motivation

A repository-level bug report rarely provides a complete specification. It may describe an exception, include a short example, or refer to behaviour that changed after an earlier release. To repair the defect, a developer must connect that report to existing code, preserve behaviour on other inputs, and decide when the available evidence is sufficient to submit a change. A language-model agent faces the same distributed specification, but its ability to produce a convincing explanation does not establish that its change meets it.

Repository-level evaluation makes this problem concrete. SWE-bench presents a repository revision and a real GitHub issue, and assesses the submitted patch using tests associated with the resolved issue @Jimenez2024. The task involves maintenance of an existing system rather than completion of an isolated function. Work on SWE-agent shows that the interface for navigating files, editing code and executing commands affects the agent's performance @Yang2024. These results motivate studying the repair workflow as a whole: a model is one component, alongside the information it receives, the actions it can take and the rules under which it stops.

Testing occupies two different positions in that workflow. During repair, a failing test can help locate a defect or reject an unsuccessful attempt. After repair, a withheld suite can assess the final patch. Confusing these positions makes a weak stopping rule appear stronger than it is. A candidate may pass every check the agent has chosen to run yet fail tests that examine a missed boundary case. Conversely, an incomplete or incorrectly configured development check may reject a useful candidate. The question is therefore not simply whether tests are executed, but how test evidence controls acceptance.

This distinction predates language-model agents. Automated program repair has long separated a patch that satisfies a validation suite from a patch that correctly implements the intended behaviour @Qi2015. The oracle problem explains the underlying difficulty: observing an execution is different from knowing what its result should have been @Barr2015. Language models make it easier to propose both patches and assertions, but generating both does not remove that difficulty. It can instead place the same mistaken assumption in the repair and the test.

== Problem Statement

This thesis studies whether an externally enforced validation policy makes the acceptance decisions of a tool-using repair agent more dependable under a bounded resource budget. The agent proposes a candidate patch; a controller determines whether predefined development checks permit its acceptance. If a check fails, the controller returns diagnostic feedback and allows revision only while the remaining budget permits it. The controller does not edit the implementation and does not consult the final evaluation suite.

Mandatory validation is not a new idea in program repair. SWT-Bench directly investigates whether issue-reproducing tests can filter proposed fixes @Mundler2024, and Agentless includes test-based patch validation in a structured repair workflow @Xia2025. The narrower unresolved question motivating this study is how an explicit acceptance policy changes the combination of accepted-patch reliability, repair yield and resource consumption when the underlying repair agent and budget ceilings are held fixed. This is a question about a policy in a particular experimental setting, not a claim that existing agents omit testing.

Three distinctions define the problem. First, _development checks_ are available before the workflow terminates; _withheld evaluation_ becomes available only afterwards. Second, an _accepted patch_ is a workflow output permitted by its stopping rule; a _successful repair_ is a final patch that passes the withheld benchmark evaluation. Third, a _non-accepted run_ may reflect a failed check, explicit abstention, budget exhaustion or an environment failure. It is not automatically evidence that the controller rejected a correct repair.

The term _independent evaluation_ refers here to separation from the repair process. It does not imply that the benchmark tests fully specify correctness, that their design is statistically independent of the issue report, or that a public task could not have appeared in model training. The study will interpret success as benchmark-defined functional evidence, rather than a proof that a patch is suitable for production deployment.

== Aim and Objectives

The aim is to evaluate the effect of enforced development-time validation on repository-level bug fixing by a fixed language-model agent. The planned study has five objectives:

+ Define acceptance and rejection decisions precisely enough to distinguish workflow reliability from overall task success.
+ Implement a controller with explicit checks, retry conditions and auditable stopping reasons, while preserving the agent's model and tool interface across conditions.
+ Compare voluntary checking, a regression gate, and a regression gate augmented with an issue-specific reproduction test.
+ Measure the marginal contribution and cost of these checks without exposing withheld evaluation feedback during repair.
+ Analyse failure cases and limitations, including invalid tests, environment errors, selection bias and budget-induced abstention.

These objectives lead to three research questions.

=== RQ1: Acceptance Reliability

*How does enforced validation affect the proportion of accepted patches that pass withheld evaluation?*

The working hypothesis is that mandatory checks reduce false acceptance by preventing submission of candidates that fail available evidence. However, the controller may achieve a higher reliability simply by accepting fewer patches. The primary outcome will therefore be reported together with acceptance rate and the number of successful repairs over all assigned tasks. A configuration that accepts no patches has undefined acceptance reliability; it will not be described as perfectly reliable.

=== RQ2: Contribution of Validation Checks

*What additional discriminatory value does an issue-specific reproduction test provide beyond a fixed regression gate?*

The hypothesis is that a reproduction test exposes issue-related failures that existing regression tests do not cover. This expectation is conditional on the test expressing the intended behaviour. A test that merely imports the wrong symbol or asserts the buggy output supplies misleading evidence. The study must therefore record test-construction failures and distinguish the online availability of a test from retrospective evidence that it agrees with a reference repair. Limited static analysis will be considered an exploratory extension, rather than silently added to the main comparison.

=== RQ3: Resource Trade-offs

*How does enforced validation change repair yield, expenditure and elapsed time under common resource ceilings?*

Checks consume command time, and their feedback can induce further model calls and revisions. The study will test whether the additional evidence is useful within the budget rather than assume that extra checking necessarily improves final outcomes. Equal ceilings do not imply equal realised cost: early acceptance, repeated failures and timeouts produce different trajectories. The analysis will consequently report both the permitted resources and the resources actually used.

== Scope and Study Overview

The initial study is restricted to Python issue-resolution tasks from SWE-bench Lite, using pinned repository revisions and reproducible execution environments. The language restriction reduces variation in build systems and test conventions; it also limits generalisation. Eligibility criteria will be applied before comparing repair policies, and every exclusion will be recorded. A task will not be removed merely because an experimental condition fails to solve it.

The baseline agent can inspect the repository, edit source files and execute available checks, then submit according to its own stopping decision. The regression-gate condition uses the same repair agent but requires a predefined syntax check, applicable import smoke checks and a fixed visible regression suite before acceptance. The reproduction-test condition adds a test derived from the issue report and the buggy repository state. Existing tests and controller-owned checks will be protected from modification, so that changing an assertion or disabling collection cannot count as repairing the implementation.

The primary reproduction policy will not use the reference patch to construct, repair or select tests. It will require a meaningful, repeatable failure on the buggy state and a frozen test before candidate repair begins. Whether that test also passes on the reference repair can be assessed later as a diagnostic of test quality. A separately labelled reference-qualified analysis can estimate behaviour with stronger test evidence, but it cannot be presented as a fully online deployment scenario. This separation avoids granting the controller information that a real repair system would not possess.

All conditions will use the same model version, prompting outside the treatment instructions, tool access, context allowance and task-level ceilings. Repeated runs will be paired by task and run index. The final patch and decision will be frozen before evaluation in a clean environment. Check results from the withheld suite will never trigger another repair attempt. Network restrictions and removal of local Git history beyond the required base state will reduce opportunities to retrieve upstream fixes; they cannot establish that the model has never encountered the task.

#figure(
  block(
    width: 100%,
    inset: 10pt,
    stroke: 0.6pt,
  )[
    #set par(first-line-indent: 0pt, leading: 0.5em, spacing: 0.7em)
    #grid(
      columns: (1fr, auto, 1fr, auto, 1fr),
      column-gutter: 5pt,
      align: center + horizon,
      [*Repair agent* \ Candidate patch],
      [→],
      [*Controller* \ Development checks],
      [→],
      [*Frozen output* \ Patch and decision],
    )
    #v(8pt)
    #align(center)[Failed checks → diagnostic feedback → revision within budget]
    #line(length: 100%, stroke: 0.4pt)
    #align(center)[*Separate evaluation:* frozen output → clean environment → withheld suite]
  ],
  kind: image,
  caption: [Development-time control and the withheld evaluation boundary. Withheld results never return to the repair loop.],
) <validation-workflow>

The main comparison estimates the effect of the complete acceptance policy, including the feedback and retries it causes. It does not isolate a pure filtering effect, because rejecting a candidate can change subsequent search. A secondary analysis of frozen candidate patches, evaluated against several check sets without further repair, will examine filtering separately. Costs of reproduction-test construction will be included in the policy that requires it, with setup costs reported separately from per-run costs where tests are reused.

== Expected Contribution and Boundaries

The expected contribution is a controlled evaluation protocol and an empirical account of when enforced validation is worth its cost. Its artefacts will comprise a configurable acceptance controller, versioned check definitions, per-run decision traces, and an analysis connecting acceptance errors to the evidence available at submission. The intended result is not a new foundation model or a claim that a passing suite establishes semantic correctness.

No repair experiments are reported in these two chapters. The hypotheses are prospective, and the proposed artefacts remain study objectives. A useful outcome may be negative: for example, a gate may increase accepted-patch reliability while reducing successful repairs under a short budget, or reproduction tests may supply little benefit after their construction cost is included. Reporting such an outcome would still clarify the acceptance problem.

The next chapter reviews the evidence behind this design. It first examines test oracles and repair overfitting, then repository benchmarks, repair workflows, test generation and execution feedback. It concludes by comparing the closest approaches and defining the specific gap that the planned evaluation addresses.
