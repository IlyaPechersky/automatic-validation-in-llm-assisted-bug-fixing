# Source audit for Chapters 1 and 2

Checked during the December restoration against primary publication records, author-hosted papers and arXiv. This is a source and argument audit, not a record of experiments. No lost work or past activity is claimed to have been recovered.

| Citation key | Primary record | Correction or relevance |
| --- | --- | --- |
| Jimenez2024 | https://arxiv.org/abs/2310.06770 | Full author list; ICLR 2024; repository issue-resolution setting. |
| Yang2024 | https://arxiv.org/abs/2405.15793 | Full author list; interface design is part of the treatment context. |
| Xia2025 | https://lingming.cs.illinois.edu/publications/fse2025.pdf | Published FSE 2025 title and DOI replace 2024 preprint entry; explicitly includes patch validation and reproduction tests. |
| Zhang2024 | https://arxiv.org/abs/2404.05427 | First author is Yuntong Zhang, not Yuhang Zhang. |
| Mundler2024 | https://proceedings.neurips.cc/paper_files/paper/2024/hash/94f093b41fc2666376fb1f667fe282f3-Abstract-Conference.html | Authors are Mündler, Müller, He, Vechev; not Wang et al. Direct prior evidence for test-based filtering means novelty must be narrower. |
| Liu2023 | https://arxiv.org/abs/2305.01210 | EvalPlus supports stronger evaluation, not a repository-level effect estimate. Entry intentionally identifies the verified preprint. |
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

The supplied Google Sheets URL (gid 1020339440) initially returned HTTP 401 on CSV export. Its rows have not been treated as read or verified. Reconcile the matrix with this audit when access is supplied; preserve any supervisor-specific classification it contains.
