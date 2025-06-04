data {
  int<lower=0> N;
  vector[N] temp;
  vector[N] humidity;
  vector[N] wind_speed;
  vector[N] pressure;
  vector[N] pm25;
}
parameters {
  real alpha;
  vector[4] beta;
  real<lower=0> sigma;
}
model {
  alpha ~ normal(0, 5);
  beta ~ normal(0, 2);
  sigma ~ exponential(1);
  pm25 ~ normal(alpha + beta[1] * temp + beta[2] * humidity + beta[3] * wind_speed + beta[4] * pressure, sigma);
}