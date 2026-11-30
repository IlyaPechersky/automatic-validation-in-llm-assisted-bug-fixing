== Review Scope and Organisation

This review examines the evidence needed to design an acceptance policy for repository-level repair. Its organising question is which observations justify accepting an agent's patch, and what those observations cost. The discussion connects automated program repair, repository benchmarks, repair agents, test generation and resource-aware evaluation. Multi-agent frameworks are included where they clarify the separation of responsibilities; they are not treated as evidence that adding agents necessarily improves repair.

The review is a focused narrative synthesis. The starting collection is the project's literature matrix. Bibliographic identities and the claims used below were checked against primary publication records, author-hosted papers and arXiv. Foundational work on test oracles and repair plausibility was added to explain problems that predate LLMs. Recent benchmark work is included to delimit the suitability of SWE-bench Lite. This process does not constitute a systematic review: no exhaustive database search, screening count or claim of complete coverage is made. Preprints are identified as such in the references rather than assigned an unverified conference venue.

The sources play different evidential roles. A benchmark defines a task and an operational outcome; it does not by itself establish the benefit of a controller. A repair system demonstrates a complete workflow; its aggregate success rate does not isolate a particular check. A test-generation study may establish coverage improvements without establishing detection of the reported defect. Keeping these roles separate is necessary to avoid deriving a stronger conclusion than an experiment supports.

== Test Oracles, Plausibility and Repair Correctness

A test oracle determines whether observed behaviour is acceptable. Barr et al. survey approaches based on specifications, models, contracts and other forms of expected-behaviour information @Barr2015. The difficulty is not confined to generating inputs: even an execution that reaches the relevant branch needs an appropriate assertion. For repository issues, that assertion may have to be inferred from incomplete prose and existing conventions. Automating execution cannot by itself resolve ambiguity in those expectations.

Generate-and-validate repair exposes the consequence of incomplete oracles. Qi et al. distinguish patches that satisfy the validation suite from genuinely correct repairs, and identify failures in both the produced patches and the evaluation infrastructure @Qi2015. Their analysis makes the acceptance rule itself an object of scrutiny. A successful command is weak evidence if it checks the wrong property, suppresses the relevant exception or never executes the intended test. This historical result motivates auditing test selection and collection as well as patch content.

EvalPlus supplies a related warning for LLM-generated code. Liu et al. strengthen function-level evaluation suites and identify solutions whose apparent success does not survive the additional tests @Liu2023. That finding supports withholding stronger evaluation evidence from the repair loop. It does not provide an estimate of how much a repository-level validation controller will improve performance: the task scale, specification and execution environment differ.

For this thesis, a candidate that passes development checks is therefore _development-plausible_. A candidate that passes the withheld benchmark suite is _evaluation-successful_. Neither label asserts universal correctness. This terminology matters when analysing rejection. A controller can correctly enforce its rules yet reject an evaluation-successful patch because one visible assertion is inappropriate. Conversely, an accepted candidate can pass a weak development suite and still fail the benchmark. The analysis must retain both decisions rather than replace them with a single “tests passed” flag.

Consider an illustrative parser defect at an empty input. A patch may prevent the reported exception by returning a default for every input. An issue-specific empty-input test then passes, while non-empty inputs regress. Existing regression tests and a focused reproduction test supply complementary evidence in this example. Adding more empty-input assertions need not compensate for the missing behavioural coverage. The example is hypothetical, but it explains why the proposed gate combines check types instead of assuming that one generated test is a complete specification.

== Repository Benchmarks and Evaluation Boundaries

SWE-bench frames repair as modification of an existing repository in response to a real issue @Jimenez2024. The resulting task is richer than function synthesis: relevant assumptions may lie in callers, dependencies, tests and project conventions. Its benchmark tests provide a reproducible operational outcome, but they remain an imperfect proxy for satisfying every aspect of an issue. A patch should not be required to match the human reference textually, since several implementations may satisfy the same behaviour.

SWE-bench Lite is a practical starting point for the planned controlled study, rather than a representative sample of all maintenance. Its value lies in reusing the same tasks across policies while keeping environment setup manageable. This choice narrows the inference to the selected Python tasks and check environments. Reporting a result on an environment-qualified subset requires publishing that subset and its exclusion reasons; it does not justify silently reporting the original benchmark's denominator.

Broader benchmarks expose the limits of this choice. SWE-Bench Pro targets longer-horizon repository work across a more diverse collection of projects @Deng2025. Multi-SWE-bench extends issue resolution to languages including Java, JavaScript, Go, Rust, C and C++ @MultiSWE2025. These sources motivate later replication, especially because import behaviour, static analysis and regression-test cost vary across ecosystems. Their scores cannot be used to predict the effect of a Python-specific acceptance policy.

Freshness is a separate concern. SWE-rebench develops automated task collection and decontaminated evaluation @Rebench2025, while SWE-bench Goes Live! addresses the limitations of static task collections with newer repository instances @GoesLive2025. Such approaches make temporal replication possible. For an initial Lite study, the relevant implication is to record model versions and task provenance and to avoid claiming that a public historical task set is contamination-free.

Benchmark integrity also depends on the execution boundary. SWE-Bench Pro V2 reports task revision and a hardened protocol that restricts network access and evaluates patches in clean containers @Dan2026. This is relevant even when the benchmark differs: a repair workflow should not receive credit for an untracked environment modification or an upstream solution retrieved during the run. The present design consequently separates the editable working tree, protected controller checks and final evaluation environment.

Withholding evaluation tests addresses direct feedback leakage, but not every form of prior information. Issue reports can contain solution hints; repositories may preserve later commits in local history; a model may have memorised public code. Removing accessible reference patches and restricting network access are enforceable controls. Proving the absence of all training contamination is generally outside the experiment's reach. The study will state that limitation explicitly and will not describe “hidden during this run” as equivalent to “never seen by the model”.

== Repair Workflows and the Location of Control

=== Tool-Using and Structured Repair

SWE-agent gives the model a purpose-built interface for repository navigation, editing and execution @Yang2024. Its contribution establishes that tool presentation affects the behaviour being measured. In a validation experiment, changing the interface together with the gate would therefore confound two interventions. The planned comparison keeps the repair interface fixed and changes only the controller policy and the feedback it necessarily produces.

AutoCodeRover uses program structure and targeted search to retrieve relevant context, with test-based fault localisation where available @Zhang2024. This illustrates a different use of execution evidence: tests can direct _where_ to repair, before they decide _whether_ to accept. A study that enables additional localisation only in its validation condition cannot attribute the resulting difference solely to acceptance control. Localisation support must either remain common or be analysed as another treatment.

Agentless is particularly close to the proposed work. Its published workflow separates localisation, repair and patch validation, including regression and reproduction-based evidence @Xia2025. It is consequently inappropriate to describe the thesis as introducing validation into a field of unchecked agents. The distinction sought here is experimental: hold the repair mechanism fixed, vary mandatory acceptance checks, and report conditional reliability alongside all-task yield and cost. Agentless provides an architectural precedent rather than a directly interchangeable baseline with the same model, tools and budget.

OpenHands supplies an open platform for agents that interact with development environments @OpenHands2024. Such infrastructure can support reproducible actions and observations, but platform availability does not fix a study's stopping rule. At the other end of the design space, Live-SWE-agent allows the agent to evolve its own scaffold during a task @LiveAgent2025. Adaptive tooling is a useful contrast: if the acceptance machinery can change during repair, the experiment must record those changes or it no longer compares a stable policy. The initial study favours a fixed controller so its decisions remain interpretable.

=== Role Separation and Coordination

AutoGen supports configurable conversations among agents, tools and human participants @AutoGen2023. ChatDev organises software development through specialised conversational roles @ChatDev2023, while MetaGPT uses structured operating procedures and handoffs @MetaGPT2023. These frameworks demonstrate ways to organise work, not a general guarantee that a second model independently verifies the first. Two agents can repeat the same unsupported assumption, and a well-formed handoff can carry an incorrect patch.

AgentCoder separates programming, test design and execution in an iterative code-generation workflow @AgentCoder2023. The separation is relevant to protecting the test oracle from the patch author. However, role separation alone does not establish statistical independence, and evidence from short code-generation tasks needs to be distinguished from repository maintenance. The broader review by He et al. maps multi-agent software-engineering work and its research challenges @He2025. Its breadth supports considering coordination explicitly, while the present study deliberately isolates one boundary: authority to accept a repair.

A controller need not be another language-model agent. It can be a deterministic process that verifies patch identity, executes fixed commands, records results and enforces a stopping rule. This distinction keeps _control_ separate from _judgement_: command scheduling and budget enforcement can be deterministic even when a generated assertion remains fallible. The proposed controller will own its check definitions and evidence store. The repair agent will receive diagnostics but will not be able to redefine “pass” by editing the test or replacing the command.

== Test Generation as Validation Evidence

=== Coverage and Integration

Test generation has several objectives, and they should not be collapsed into one quality score. CodaMosa combines search-based generation with language-model suggestions to escape coverage plateaus @CodaMosa2023. CoverUp uses coverage, code context and execution feedback to improve Python tests @CoverUp2025. These approaches show how targeted feedback can guide test construction. Coverage, however, measures exercised code; it does not establish that the generated assertion captures the issue's intended behaviour.

ChatUniTest provides a generation–validation–repair pipeline for unit tests @ChatUniTest2023. Its relevance is the need to check tests as executable artefacts before relying on them. TestGen-LLM at Meta similarly filters generated test improvements through build, execution and coverage checks before developer consideration @Meta2024. These stages are useful design precedents for a controller, but industrial acceptance of test improvements is a different endpoint from autonomous acceptance of repository bug fixes.

TESTEVAL further distinguishes overall coverage, targeted line or branch coverage, and targeted path coverage @TestEval2024. That distinction helps select a metric for the claim being made. In the thesis, a reproduction test is intended to discriminate issue-related behaviours, so its successful collection, coverage and repeated execution are supporting diagnostics. None replaces evidence that its assertion is relevant to the defect.

=== Issue Reproduction and Oracle Quality

SWT-Bench is the closest direct precedent. It evaluates issue-generated tests using a fail-before/pass-after protocol on the buggy revision and reference repair, and investigates filtering proposed fixes with generated tests @Mundler2024. It therefore supplies evidence that reproduction tests can improve patch selection. The remaining question here concerns their use in an enforced, resource-bounded acceptance-and-revision policy with a fixed repair agent. It also requires distinguishing online test availability from retrospective reference-assisted qualification.

This distinction changes the interpretation of a test. Failing on the buggy revision is necessary evidence of discrimination, but a missing dependency or unrelated timeout is not a reproduction of the issue. Passing on the human reference repair is stronger retrospective evidence, yet using that repair to select tests introduces an oracle unavailable during ordinary repair. The primary experiment will freeze a test derived only from the report and buggy state. Its agreement with the reference repair will be checked later, without changing the already completed run. Results on the reference-qualified subset will be labelled as such and accompanied by test-generation coverage over all eligible tasks.

TrickCatcher studies test generation for plausible programs using program variants and differential evidence @TrickCatcher2024. It broadens the set of possible oracle strategies, but differential testing still needs an account of why the compared implementations should agree. For this thesis, the general lesson is to preserve provenance: an assertion inferred from the report, an assertion copied from existing code, and an assertion calibrated against a known repair have different evidential status.

Generated tests can also become circular. If a test is written after inspecting a candidate and simply asserts that candidate's output, passing it shows agreement between two generated artefacts. Freezing reproduction tests before repair reduces that particular risk. It does not eliminate correlated misunderstanding, so the final evaluation remains withheld and test failures are analysed rather than treated as unquestionable ground truth.

== Execution Feedback and Learned Verification

A failing check can act both as a filter and as information for the next attempt. Chen et al. examine self-debugging with generated tests and distinguish post-execution feedback from use of intermediate execution states @Chen2025. Their findings caution that generated tests can bias the repair process. They motivate checking whether failures are meaningful, rather than treating every additional feedback round as a reliable improvement.

LDB inspects runtime execution step by step, using intermediate state to support debugging @LDB2024. This differs from a gate that returns a final pass/fail outcome. Rich traces may help locate a fault, but supplying them only to the gated condition would change more than the stopping decision. The main comparison will specify exactly what diagnostics are returned. A future feedback-granularity experiment could vary binary outcomes, exception summaries and traces while keeping the check itself fixed.

Learned verification is another distinct mechanism. SWE-Gym provides environments for training software-engineering agents and verifiers @SWEGym2024. A learned verifier can rank or score candidates using information that is not reducible to a single executable assertion. In contrast, the proposed gate accepts only on specified check outcomes. A verifier's score can be useful without being a proof of correctness; an executable test can be reproducible without having a correct oracle. Comparing these approaches requires matching candidate pools and accounting for verifier inference or training costs, rather than equating “verifier” with “test runner”.

Feedback also changes the causal question. If a controller rejects a candidate and the agent repairs it, improved final success may arise from the new search trajectory as well as the filtering decision. The primary study will estimate the effect of that complete policy. A secondary frozen-candidate analysis will apply checks without allowing revision. The latter can reveal discrimination on a common candidate pool, but cannot by itself estimate how an interactive agent responds to the checks.

== Reliability, Abstention and Resource Accounting

Kapoor et al. argue for evaluating agents through cost as well as accuracy, and identify problems with holdouts and reproducibility @Kapoor2024. For validation, this matters because successful checks, failed checks and corrective attempts all consume resources. An equal number of permitted retries is not sufficient if one condition receives uncounted test-generation calls. Likewise, a shared wall-clock ceiling alone does not establish an equal monetary allowance. The experiment must state its ceilings and record realised token, command and time expenditure.

The distinction between acceptance reliability and repair yield resembles the risk–coverage trade-off in selective classification @ElYaniv2010. The analogy concerns the option to abstain; the theory's assumptions and guarantees are not transferred to program repair. A stricter gate can make accepted outputs more trustworthy while leaving more tasks unresolved. The catalogue by Lima et al. likewise motivates distinguishing outcome measures from process and framework measures in multi-agent evaluation @Lima2026.

Let $N$ denote assigned task-runs, $A$ accepted final patches, and $S$ accepted final patches that pass withheld evaluation. The primary measures are

$ "Acceptance reliability" = S / A, quad "Acceptance rate" = A / N, $
$ "Delivered repair yield" = S / N. $

For $A > 0$, delivered yield equals reliability multiplied by acceptance rate. When $A = 0$, reliability is undefined and yield is zero. This identity prevents a misleading improvement from being reported on conditional reliability alone. An illustrative policy accepting 20 patches with 18 successes has 90% reliability and 18% yield over 100 tasks. Another accepting 50 with 35 successes has 70% reliability and 35% yield. These are hypothetical counts, not study results; which policy is preferable depends on the cost of accepting a faulty repair and the cost of abstention.

The proportion of accepted patches failing evaluation is $(A - S) / A$ when evaluation outcomes are known. This is the false-acceptance proportion among accepted outputs; it is not the fraction of all faulty candidates that the controller accepts. Estimating the latter requires evaluating rejected candidates too. Similarly, a non-accepted run does not demonstrate a false rejection. The study will report independently evaluated rejected candidates separately and retain “unknown” for cases in which no interpretable candidate or evaluation result exists.

Cost should be attached to these denominators. Total spend divided by successful delivered repairs is informative, but undefined when there are no successes. Median task latency alone hides expensive tails and timeouts, so the analysis will include distributions and budget-exhaustion counts. Paired comparisons will use the same task set, with repeated runs to expose stochastic variation and uncertainty intervals that respect clustering by task. These are proposed analysis choices; no statistical significance or effect size is claimed in advance.

== Comparative Synthesis and Research Gap

The closest approaches differ in what is being evaluated, where evidence enters the workflow and which outcome is reported. @validation-comparison summarises the distinctions relevant to the proposed experiment. It compares design roles rather than leaderboard numbers obtained under incompatible conditions.

#figure(
  table(
    columns: (1.05fr, 1.65fr, 1.75fr),
    inset: 6pt,
    align: left,
    table.header([*Approach*], [*Evidence or control*], [*Implication for this thesis*]),
    [SWE-agent @Yang2024], [Interactive repository tools and execution feedback], [Keep the repair interface fixed.],
    [Agentless @Xia2025], [Structured repair and test-based patch validation], [Validation already exists; isolate policy effects.],
    [SWT-Bench @Mundler2024], [Issue reproduction and patch filtering], [Closest precedent; separate online and reference-qualified tests.],
    [CoverUp @CoverUp2025], [Coverage-guided test generation], [Distinguish coverage from issue discrimination.],
    [SWE-Gym @SWEGym2024], [Agent and learned-verifier training], [Separate scoring from executable acceptance checks.],
    [AI Agents That Matter @Kapoor2024], [Cost, holdouts and reproducible evaluation], [Include check generation and failed attempts in costs.],
  ),
  kind: table,
  supplement: [Table],
  caption: [Comparison of the closest evidence and design precedents.],
) <validation-comparison>

The literature supports three design decisions. Acceptance must be explicit because development plausibility and withheld success are different observations. Evidence must retain its provenance because coverage, reproduction and reference-qualified agreement support different claims. Resource accounting must cover the whole policy because mandatory checks can improve selection while consuming the opportunity to search.

The resulting gap is specific. Prior work establishes structured repair, generated-test filtering and cost-aware evaluation, but those findings do not determine the effect of the proposed gate when applied to a fixed agent under common resource ceilings. The planned experiment will compare voluntary checking, a regression gate and a reproduction-test gate on the same eligible tasks. It will report reliability, acceptance and delivered yield together; account for test construction, checks and revisions; preserve the evaluation boundary; and examine rejected candidates where the additional evaluation permits it.

This framing leaves several questions deliberately open for the methodology and empirical chapters: the pinned model and scaffold, the exact resource ceilings, the final eligible-task list, and the number of repeated runs affordable after environment qualification. They must be fixed before outcome analysis. The present chapters establish the rationale and the claims the experiment can support, without presenting design intentions as completed findings.
