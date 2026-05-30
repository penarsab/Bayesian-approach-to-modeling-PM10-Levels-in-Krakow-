data {
  int<lower=0> N;
  array[N] int<lower=1, upper=4> season;
  vector[N] temp_z;
  vector[N] humidity_z;
  vector[N] wind_speed_z;
  vector[N] pressure_z;
  vector<lower=0>[N] pm10;               // PM10 w µg/m³
}

parameters {
  real alpha;                     // baseline log(PM10) 
  vector[4] beta;                 // effect per 1 SD of predictor on log-scale
  vector[4] season_raw;           // raw seasonal effects on log-scale
  real<lower=0> sigma;            // residual scale parameters
}

transformed parameters {
  vector[4] season_effect;
  season_effect = season_raw - mean(season_raw);   // centered (sum=0)
}

model {
  // Priors 
  alpha ~ normal(3.3, 0.35);
  beta ~ normal(0, 0.2);
  season_raw ~ normal(0, 0.5);
  sigma ~ exponential(2);      

  // Likelihood
  for (n in 1:N) {
    real mu_n = alpha
                + beta[1] * temp_z[n]
                + beta[2] * humidity_z[n]
                + beta[3] * wind_speed_z[n]
                + beta[4] * pressure_z[n]
                + season_effect[season[n]];

    pm10[n] ~ lognormal(mu_n, sigma);
  }
}

generated quantities {
  vector[N] log_lik;
  vector[N] y_rep;

  for (n in 1:N) {
    real mu_n = alpha
                + beta[1] * temp_z[n]
                + beta[2] * humidity_z[n]
                + beta[3] * wind_speed_z[n]
                + beta[4] * pressure_z[n]
                + season_effect[season[n]];

    log_lik[n] = lognormal_lpdf(pm10[n] | mu_n, sigma);
    y_rep[n] = lognormal_rng(mu_n, sigma);
  }
}
