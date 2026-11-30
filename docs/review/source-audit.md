# Source audit for Chapters 1 and 2

Checked during the December restoration against primary publication records, author-hosted papers and arXiv. This is a source and argument audit, not a record of experiments. No lost work or past activity is claimed to have been recovered.

| Citation key | Primary record | Correction or relevance |
| --- | --- | --- |
| Jimenez2024 | https://arxiv.org/abs/2310.06770 | Full author list; ICLR 2024; repository issue-resolution setting. |
| Yang2024 | https://arxiv.org/abs/2405.15793 | Full author list; interface design is part of the treatment context. |
| Xia2025 | https://lingming.cs.illinois.edu/publications/fse2025.pdf | Published FSE 2025 title and DOI replace 2024 preprint entry; explicitly includes patch validation and reproduction tests. |
| Zhang2024 | https://arxiv.org/abs/2404.05427 | First author is Yuntong Zhang, not Yuhang Zhang. |
| Mundler2024 | https://proceedings.neurips.cc/paper_files/paper/2024/hash/94f093b41fc2666376fb1f667fe282f3-Abstract-Conference.html | Authors are Mündler, Müller, He, Vechev; not Wang et al. Direct prior evidence for test-based filtering means novelty must be narrower. |
| Liu2023 | https://arxiv.org/abs/2305.01210 | EvalPlus supports stronger evaluation, not a repository-level effect estimate. NeurIPS 2023 publication also confirmed against the proceedings PDF. |
| CoverUp2025 | https://doi.org/10.1145/3729398 | Pizzorno and Berger; published title and journal corrected. Coverage is not issue reproduction. |
| ChatUniTest2023 | https://arxiv.org/abs/2305.04764 | Yinghao Chen et al., not Yingjie Wang et al.; verified preprint cited explicitly. |
| Chen2025 | https://aclanthology.org/2025.acl-long.881/ | Xiancai Chen et al., not Ming Zhong et al.; DOI and pages added. |
| Kapoor2024 | https://arxiv.org/abs/2407.01502 | Cost, holdouts and reproducibility; no numerical repair claim imported. |
| Qi2015 | https://people.csail.mit.edu/rinard/paper/issta15.pdf | Historical distinction between plausible and correct patches; evaluation infrastructure can itself fail. |
| Barr2015 | https://discovery.ucl.ac.uk/id/eprint/1471263/ | Oracle problem; journal metadata and DOI checked. |
| ElYaniv2010 | https://jmlr.csail.mit.edu/papers/v11/el-yaniv10a.html | Risk–coverage analogy only; no claim that its theoretical guarantees apply to repair. |
| Deng2025 | https://arxiv.org/abs/2509.16941 | Broader, longer-horizon benchmark; motivates limits of Lite, not a substitute outcome measure. |
| Dan2026 | https://arxiv.org/abs/2610.24206 | Current benchmark-maintenance work; clean-container evaluation and network restrictions. Version 2 dated 11 November 2026. |

## Argument corrections

- Do not claim that validation or reproduction-based patch selection is absent from previous repair systems.
- Distinguish online test construction without the reference patch from retrospective reference-assisted test qualification.
- “Independent” means withheld from the repair process; it does not establish semantic completeness or statistical independence from public benchmark training data.
- Do not call all non-accepted tasks false rejections: the rejected candidate must itself be independently evaluated.
- Equal budget ceilings support a policy-level comparison. They do not force equal actual expenditure or isolate filtering from feedback-induced search.
- No experimental results are available in this repository. Research questions, expected contributions and design choices must use prospective wording.

## User-supplied literature matrix

The public CSV export became accessible after the user changed sharing permissions. All 35 rows were read. `literature-matrix-corrected.csv` preserves the ranking and relevance scores, replaces indirect evidence links with primary records, and adds verification notes. Those scores are the matrix author's assessments, not published effect sizes.

Every row has an identifiable real publication or preprint. This does not mean every original date, title, venue or source link was correct. Important corrections include Agentless's published 2025 title, CoverUp's published title, the current LDB and TrickCatcher titles, and links pointing to unrelated papers. The metrics catalogue is an AGENT workshop contribution, not an ICSE main-track paper. Ciancarini's JLAMP article is assigned to January 2027; a 2026 DOI suffix does not establish a 2026 issue date. The supplied manuscript itself was not available and has not been compared; it is not cited in the chapter submission.

The source checks establish identity and support for the specific claims used in the chapters. They do not certify every claim made in each entire paper. A verified preprint is not relabelled as peer-reviewed. The chapters cite a relevant subset rather than all 35 entries; historical coordination sources, performance-of-generated-code studies and distant architecture baselines remain in the matrix when they do not directly support the acceptance-policy experiment.

### Additional records used in the expanded review

| Citation key | Primary record | Use and boundary |
| --- | --- | --- |
| OpenHands2024 | https://arxiv.org/abs/2407.16741 | Platform architecture; not evidence for a particular stopping rule. |
| SWEGym2024 | https://arxiv.org/abs/2412.21139 | Learned verifiers contrasted with executable gates. |
| AgentCoder2023 | https://arxiv.org/abs/2312.13010 | Role separation; function-generation evidence is not transferred as a repository effect estimate. |
| LDB2024 | https://arxiv.org/abs/2402.16906 | Runtime-state feedback; title corrected from older version. |
| AutoGen2023 | https://arxiv.org/abs/2308.08155 | Configurable conversation; no guarantee of semantic independence. |
| ChatDev2023 | https://arxiv.org/abs/2307.07924 | Development roles; bibliography intentionally cites the 2023 preprint. |
| MetaGPT2023 | https://arxiv.org/abs/2308.00352 | Structured handoffs; bibliography intentionally cites the 2023 preprint. |
| LiveAgent2025 | https://arxiv.org/abs/2511.13646 | Adaptive scaffold contrasted with a fixed controller. |
| Rebench2025 | https://arxiv.org/abs/2505.20411 | Task collection and contamination-aware evaluation. |
| MultiSWE2025 | https://arxiv.org/abs/2504.02605 | Language-generalisation boundary. |
| GoesLive2025 | https://arxiv.org/abs/2505.23419 | Benchmark freshness. |
| TestEval2024 | https://arxiv.org/abs/2406.04531 | Coverage goals differ from issue reproduction. |
| TrickCatcher2024 | https://arxiv.org/abs/2404.10304 | Current title and differential-oracle strategy checked. |
| He2025 | https://arxiv.org/abs/2404.04834 | TOSEM DOI 10.1145/3712003; broad survey, not a gate-effect estimate. |
| Meta2024 | https://arxiv.org/abs/2402.09171 | Staged test-quality filters; developer review differs from autonomous repair acceptance. |
| CodaMosa2023 | https://doi.org/10.1109/ICSE48619.2023.00085 | Publisher-deposited Crossref metadata checked; coverage-generation precedent. |
| Lima2026 | https://github.com/gesad-lab/LMA-Metrics-Catalogue | Author repository plus official AGENT programme confirm identity; workshop status retained. |

### Version policy

For entries cited as arXiv preprints, the year is the first submission year, even when the abstract page contains a later revision. Verified published versions are used for Agentless, CoverUp, SWE-bench, SWE-agent, SWT-Bench, the oracle survey and the self-debugging paper. No citation is used to imply that the proposed repair experiments have already been conducted.
