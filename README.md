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

#### Dataset Description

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
