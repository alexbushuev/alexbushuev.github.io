# A/B testing notebooks

Educational projects on public data (notebook 3 uses synthetic data; 05 uses a dataset released by ASOS). They are not company work.

| Notebook | Data | What it shows |
|---|---|---|
| [01 Email campaign](nb/01_email_campaign_hillstrom.ipynb) | Hillstrom MineThatData, 64k customers, 3 arms | SRM and balance checks, Bonferroni, bootstrap CIs for heavy-tailed revenue, segments, MDE |
| [02 Cookie Cats gate test](nb/02_cookie_cats_gate_test.ipynb) | 90k mobile game players | SRM found (p=0.009), 7-day retention -0.82 pp (95% CI -1.33..-0.31), recommendation |
| [03 Paywall test design](nb/03_subscription_paywall_test_design.ipynb) | Synthetic | Sample size and duration, A/A test, peeking risk, CUPED, decision rule |
| [04 Ad vs PSA](nb/04_marketing_ad_vs_psa.ipynb) | Marketing A/B, 588k users | +0.77 pp conversion (+43%), unbalanced 96/4 split and its power cost, day-level assignment imbalance, slices under FDR, dose-response trap |
| [05 99 real experiments](nb/05_asos_99_experiments.ipynb) | ASOS Digital Experiments Dataset | Win rate 27.6%, 68 of 105 survive FDR, peeking: half of early "wins" are not significant at the end |
| [06 Headline features, replication](nb/06_upworthy_headlines_replication.ipynb) | Upworthy Research Archive, 27k tests | Exploratory vs confirmatory split: 10 of 10 features replicate, effects shrink 20-40% for several, winner's curse inside tests |

To rerun: `sh download_data.sh`, then open the notebooks (Python, pandas, scipy, statsmodels). Notebooks keep their outputs, so GitHub shows the results without running anything.
