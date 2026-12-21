# Two-field greybody rigidity for spherical black-hole exteriors

张皓钦 · Shanghai Jiao Tong University · Preprint v1.1.0 · 21 December 2026

[English preprint](paper.pdf) · [中文图解](guide.pdf) · [Computational checks](checks.txt)

We study a restricted four-dimensional static spherical geometry with one metric function and a simple or double horizon. Our main uniqueness argument uses exact positive-frequency transmission probabilities, resolved by angular momentum, of two massless test fields. For a simple horizon, or a double horizon under the dominant energy condition, the proof allows multiple peaks and requires only C² regularity in reciprocal radius. It recovers common tails, interpolates a finite-interval matching identity in angular momentum, and distinguishes low-energy Weyl asymptotics. The paper includes an equal-mass extremal Maxwell ambiguity and a failure of uniform stability.

Without the energy inequality, the proof leaves the multi-peak double-horizon cases C = 1 and Mh = ±1 open. It gives no general Maxwell-only classification beyond the analytic class. No assertion is made for rotating holes, finite-band reconstructions or the information paradox. AI assisted derivations, writing and code. This work has not undergone peer review. Numerical regression checks do not establish the analytic theorem.

## Reproduce the calculations

From this directory, with Python 3.12 and a clean virtual environment, run

    python -m pip install -r requirements.txt
    python verify.py
    python thresholds.py
    python scan.py

The first script checks polynomial certificates exactly, then integrates cut scattering systems at three cutoffs. The second checks a nonanalytic two-peak example, inverse-square powers and the logarithmic coefficient. The third rewrites scan.csv (the 101-point scalar monopole scan) and checks the analytic tail allowance. The difference column equals scalar_plus minus scalar_minus, in probability units. Flux conservation is an internal diagnostic. It does not bound the total numerical error. Expected output is in checks.txt. Small differences in the last digits are normal.

For typesetting only, compile paper.typ with Typst 0.15.2, Libertinus Serif, Arial and Microsoft YaHei. The Chinese guide can be rebuilt from scan.csv with guide.py on Windows with Microsoft YaHei and ReportLab. Data are simulated. No external observations are required.

## 复核提示

英文稿第 5 节为多峰唯一性证明。可优先复核复角动量插值的有界型条件、端点对数项的符号与反平方尾项的幂次。第 3 节反例仅适用于电磁透射数据。论文和复现材料按 [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) 发布。


## Citation

张皓钦 (2026). *Two-field greybody rigidity for spherical black-hole exteriors*. Zenodo. [All versions](https://doi.org/10.5281/zenodo.25465296). [Original release](https://doi.org/10.5281/zenodo.25465297).

Version 1.1.0 reformats the manuscript, clarifies the exposition, numbers equations and tables, and revises references. The mathematical claims, computations and data are unchanged.
[Version 1.1.0 on Zenodo](https://doi.org/10.5281/zenodo.25470887)
