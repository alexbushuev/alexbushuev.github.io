# A/B testing notebooks

Educational projects on public data (notebook 3 uses synthetic data). They are not company work.

| Notebook | Data | What it shows |
|---|---|---|
| [01 Email campaign](nb/01_email_campaign_hillstrom.ipynb) | Hillstrom MineThatData, 64k customers, 3 arms | SRM and balance checks, Bonferroni, bootstrap CIs for heavy-tailed revenue, segments, MDE |
| [02 Cookie Cats gate test](nb/02_cookie_cats_gate_test.ipynb) | 90k mobile game players | SRM found (p=0.009), 7-day retention -0.82 pp (95% CI -1.33..-0.31), recommendation |
| [03 Paywall test design](nb/03_subscription_paywall_test_design.ipynb) | Synthetic | Sample size and duration, A/A test, peeking risk, CUPED, decision rule |

To rerun: `sh download_data.sh`, then open the notebooks (Python, pandas, scipy, statsmodels). Notebooks keep their outputs, so GitHub shows the results without running anything.
