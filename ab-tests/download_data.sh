#!/bin/sh
# Public datasets used by the notebooks
cd "$(dirname "$0")/data" || exit 1
curl -L -o hillstrom.csv http://www.minethatdata.com/Kevin_Hillstrom_MineThatData_E-MailAnalytics_DataMiningChallenge_2008.03.20.csv
curl -L -o cookie_cats.csv https://raw.githubusercontent.com/ryanschaub/Mobile-Games-A-B-Testing-with-Cookie-Cats/master/cookie_cats.csv
curl -L -o marketing_AB.csv.gz https://github.com/jszymon/uplift_sklearn_data/releases/download/marketing_AB/marketing_AB.csv.gz
curl -L -o asos.csv https://osf.io/download/hq8sc/
curl -L -o upworthy_exploratory.csv https://osf.io/download/3vqmp/
curl -L -o upworthy_confirmatory.csv https://osf.io/download/vy8mj/
