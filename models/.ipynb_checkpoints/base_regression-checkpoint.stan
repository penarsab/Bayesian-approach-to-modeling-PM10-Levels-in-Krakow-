data {
  int<lower=0> N;
  vector[N] temp;
  vector[N] humidity;
  vector[N] wind_speed;
  vector[N] pressure;
  vector[N] pm10;
}
parameters {
  real alpha;
  vector[4] beta;
  real<lower=0> sigma;
}
model {
  alpha ~ normal(50, 20);
  beta ~ normal(0, 2);
  sigma ~ exponential(.1);

  pm10 ~ normal(alpha + beta[1] * temp + beta[2] * humidity + beta[3] * wind_speed + beta[4] * pressure, sigma);
}

generated quantities {
  vector[N] log_lik;
  vector[N] y_rep;

  for (n in 1:N) {
    log_lik[n] = normal_lpdf(pm10[n] | alpha + beta[1] * temp[n] +
                                        beta[2] * humidity[n] +
                                        beta[3] * wind_speed[n] +
                                        beta[4] * pressure[n], sigma);

    y_rep[n] = normal_rng(alpha + beta[1] * temp[n] +
                          beta[2] * humidity[n] +
                          beta[3] * wind_speed[n] +
                          beta[4] * pressure[n], sigma);
  }
}


