# Krakow Air Quality Bayesian Modeling

This project analyzes air pollution in Krakow using Bayesian regression models with Stan via cmdstanpy. Data come from Kaggle's [Poland Air Quality Monitoring Dataset (2017–2023)](https://www.kaggle.com/datasets/podsulgerut/poland-air-quality-monitoring-dataset).

## Setup
1. Install Docker.
2. Build the container:
   ```bash
   docker build -t krakow_air_quality .
   ```
3. Download the dataset via Kaggle CLI (requires API credentials):
   ```bash
   ./download_data.sh
   ```
4. Start the notebook server:
   ```bash
   docker run -p 8888:8888 -it krakow_air_quality
   ```

## Contents
- `analysis.ipynb` – main notebook with data cleaning, Bayesian modeling, prior/posterior analysis and model comparison.
- `models/base_regression.stan` – linear regression model for PM2.5.
- `models/season_regression.stan` – model with additional seasonal effect.
- `Dockerfile` – container definition.
- `download_data.sh` – helper script to fetch the dataset from Kaggle.
- `requirements.txt` – Python dependencies.

Place downloaded data inside the `data/` directory before running the notebook.