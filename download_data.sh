#!/bin/bash
# Download dataset from Kaggle - requires Kaggle API credentials
mkdir -p data
kaggle datasets download -d podsulgerut/poland-air-quality-monitoring-dataset -p data --unzip