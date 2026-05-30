data {
  int<lower=0> N;
  array[N] int<lower=1, upper=4> season;
  vector[N] temp;
  vector[N] humidity;
  vector[N] wind_speed;
  vector[N] pressure;
  vector[N] pm10;
}
parameters {
  real alpha;
  vector[4] beta;
  vector[4] season_effect;
  real<lower=0> sigma;
}
model {
  alpha ~ normal(50, 20);
  beta ~ normal(0, 2);
  season_effect ~ normal(0, 2);
  sigma ~ exponential(0.1);

  for (n in 1:N) {
    pm10[n] ~ normal(
      alpha + beta[1] * temp[n]
            + beta[2] * humidity[n]
            + beta[3] * wind_speed[n]
            + beta[4] * pressure[n]
            + season_effect[season[n]],
      sigma
    );
  }
}
generated quantities {
  vector[N] log_lik;
  vector[N] y_rep;

  for (n in 1:N) {
    real mu_n = alpha + beta[1] * temp[n]
                        + beta[2] * humidity[n]
                        + beta[3] * wind_speed[n]
                        + beta[4] * pressure[n]
                        + season_effect[season[n]];

    log_lik[n] = normal_lpdf(pm10[n] | mu_n, sigma);
    y_rep[n] = normal_rng(mu_n, sigma);
  }
}
