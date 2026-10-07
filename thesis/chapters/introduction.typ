Software-maintenance tasks are increasingly used to assess language-model agents because they require more than producing a short code fragment. An agent must interpret a report, inspect an unfamiliar repository, modify the relevant code, and use development tools to determine whether the modification is adequate. In this setting, an executable test suite is both a development resource and an acceptance mechanism. These two roles should not be conflated. A patch can satisfy the checks available to an agent during development while failing a stronger, independently held evaluation.

Repository-level benchmarks have made this distinction practically important. SWE-bench evaluates patches for real GitHub issues against tests associated with resolved changes @Jimenez2024. Subsequent work has shown that the interface and workflow used by an agent affect its repair performance @Yang2024, and that fixed, structured workflows can remain competitive with more autonomous approaches @Xia2024. However, a successful development run does not by itself establish that the decision to accept a patch was reliable.

This thesis studies automatic validation as a decision mechanism in tool-using bug fixing. The focus is not whether an agent can generate a plausible patch, but whether a workflow should accept that patch, request another repair attempt, or stop without accepting a solution. The study therefore separates development-time validation from an independent evaluation that remains inaccessible during repair. Passing the independent evaluation is treated as the operational definition of a successful repair; it is not a claim of complete program correctness.

The central comparison uses the same underlying repair agent in two configurations. In the baseline configuration, the agent may inspect the repository, edit files, and run the development tools available in its environment before deciding to submit a patch. In the enforced-validation configuration, an external controller applies predefined checks to every candidate submission and accepts a patch only when those checks pass. The controller can otherwise request another attempt, provided that the shared task budget has not been exhausted. Both configurations receive the same repository access, tool set, model, and overall budget.

The study addresses three research questions.

*RQ1.* How does an externally enforced validation stage affect the reliability of a tool-using LLM agent's bug fixes?

The corresponding hypothesis is that enforced validation reduces the proportion of accepted patches that fail the independent evaluation. This measure concerns the quality of acceptance decisions. It may improve even if a stricter workflow accepts fewer patches overall.

*RQ2.* What is the contribution of different validation checks?

The initial validation components are syntax and import checks, the repository's existing regression tests, issue-specific reproduction tests, and a limited set of static-analysis checks. The hypothesis is that adding issue-specific reproduction tests to regression testing rejects more patches that later fail the independent evaluation than regression testing alone. This is an empirical question because a reproduction test can also misrepresent the reported defect.

*RQ3.* How does enforced validation change the relationship between repair success, cost, and execution time?

The expected direct cost of validation is additional execution time. Whether this cost is offset by a greater proportion of successfully repaired tasks under a fixed overall budget remains open. The experiment will therefore report acceptance reliability, repair success across all assigned tasks, model and tool cost, and elapsed execution time at predefined budget levels.

The contribution of the thesis is an experimentally controlled account of acceptance reliability in automated repair. Rather than treating a passing development suite as final evidence, it evaluates whether explicit validation rules can make an agent's acceptance decision more dependable while preserving a transparent relationship between quality, cost, and time.
