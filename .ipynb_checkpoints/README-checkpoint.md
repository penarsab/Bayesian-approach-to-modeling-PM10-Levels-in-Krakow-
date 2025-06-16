### Problem Formulation

#### What is the goal of this project?

The aim of this project is to build a **Bayesian linear regression model** that predicts the concentration of **PM10 particulate matter** in the air in Kraków based on meteorological data. PM10 (particulate matter with diameter ≤10 micrometers) is a major air pollutant and poses serious health risks, especially in densely populated urban areas and during the heating season.

#### Why build a predictive model?

A statistical model capable of estimating PM10 levels from weather-related features can be useful in multiple domains:
- **Public health alerts** – early warnings for citizens about dangerous air quality levels;
- **Urban transportation planning** – temporary restrictions on vehicle traffic during peak pollution days;
- **Policy evaluation** – assessing whether implemented anti-smog policies are effective;
- **Environmental monitoring and forecasting** – helping to simulate long-term pollution trends;
- **Educational and research purposes** – as a transparent, data-driven example of environmental modeling.

The model may also be extended to include spatial or temporal effects, or integrated with satellite and industrial emissions data for more comprehensive predictions.

### Dataset Description

The dataset used in this project contains weather and air pollution data for the city of Kraków in the year 2023. It consists of the following columns:

- **`datetime`** – timestamp indicating the exact date and time of each observation, used for merging and time-series analysis  
- **`temp`** – air temperature in degrees Celsius  
- **`humidity`** – relative humidity expressed as a percentage  
- **`dew`** – dew point temperature in degrees Celsius  
- **`windspeed`** – average wind speed measured in km/h  
- **`sealevelpressure`** – atmospheric pressure at sea level in hPa  
- **`PM10`** – concentration of particulate matter PM10 (µg/m³), representing air pollution level

The final dataset was constructed by merging two independent sources:

- **Weather data** were retrieved from [Visual Crossing](https://www.visualcrossing.com) using the **Weather Query Builder** tool. After acquisition, the dataset was filtered to include only the variables relevant to our analysis.
- **Air pollution data** were obtained from the official Polish government website: [https://powietrze.gios.gov.pl](https://powietrze.gios.gov.pl)

After preprocessing, the two datasets were merged based on their timestamps to form a unified dataset for modeling and analysis.


#### DAG and Confounding Structures

The following Directed Acyclic Graph (DAG) illustrates the assumed causal structure between meteorological variables, seasonal effects, and PM10 concentration:

![DAG](dag_pm10_advanced.png)

#### DAG Explanation

- `Season` influences meteorological conditions like temperature, humidity, pressure, and wind speed.
- These weather features in turn influence PM10 levels.
- Additionally, season may have a **direct effect** on PM10 due to factors such as heating practices or vegetation cycles.

#### Confounding Structures

- **Fork:**  
  `Season → Temperature` and `Season → PM10`  
  → Season is a common cause of both; it must be included in the model to avoid confounding.

- **Pipe:**  
  `Season → Humidity → PM10`  
  → If we control for humidity, we block the indirect path from season to PM10. This is usually desirable unless we are interested in total effect.

- **Collider:**  
  If there were a path like:  
  `Wind Speed → PM10 ← Temperature`  
  and we conditioned on PM10, it would create spurious association between wind and temperature.  
  But our model does **not** condition on PM10, so this is not a concern here.

The DAG justifies the structure of both baseline and extended models and helps ensure that we include necessary confounders without introducing bias from conditioning on colliders.


### Data Preprocessing

Before fitting the Bayesian models, a number of preprocessing steps were applied to clean and structure the dataset. These steps ensure that the inputs are numerical, consistent, and ready for modeling in Stan.

#### 1. Selecting relevant columns
Only a subset of columns was retained:
- `datetime` – to extract seasonal information,
- `PM10` – the target variable,
- `temp`, `humidity`, `windspeed`, `sealevelpressure` – meteorological predictors.

#### 2. Handling missing values
All rows containing missing values in the selected columns were dropped using `.dropna()`. Since Bayesian models in Stan do not handle missing data natively, removing them ensures stability and correctness of sampling.

#### 3. Fixing decimal format in PM10
The PM10 column contained values with commas instead of periods as decimal separators (e.g. `57,35`). These were converted to proper floating-point numbers using:
```python
data['PM10'] = data['PM10'].astype(str).str.replace(',', '.').astype(float)

