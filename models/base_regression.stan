data {
  int<lower=0> N;
  vector[N] temp_z;
  vector[N] humidity_z;
  vector[N] wind_speed_z;
  vector[N] pressure_z;
  vector<lower=0>[N] pm10;         // PM10 w µg/m³
}

parameters {
  real alpha;                  
  vector[4] beta;              
  real<lower=0> sigma;         
}

model {
  // Priors (consistent with the other models)
  alpha ~ normal(3.3, 0.35);
  beta ~ normal(0, 0.2);
  sigma ~ exponential(2);    

  // Likelihood
  pm10 ~ lognormal(
    alpha
    + beta[1] * temp_z
    + beta[2] * humidity_z
    + beta[3] * wind_speed_z
    + beta[4] * pressure_z,
    sigma
  );
}

generated quantities {
  vector[N] log_lik;
  vector[N] y_rep;

  for (n in 1:N) {
    real mu_n = alpha
                + beta[1] * temp_z[n]
                + beta[2] * humidity_z[n]
                + beta[3] * wind_speed_z[n]
                + beta[4] * pressure_z[n];

    log_lik[n] = lognormal_lpdf(pm10[n] | mu_n, sigma);
    y_rep[n] = lognormal_rng(mu_n, sigma);
  }
}
