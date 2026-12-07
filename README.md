# Modified 33-Bus Distribution System Data

This repository provides the deterministic inputs for the modified 33-bus distribution system and the renewable generation trajectories used in the participation-factor ablation in Table II of “Wasserstein Distributionally Robust Scheduling in Active Distribution Networks with Decision-Dependent Uncertainty.”

The system is adapted from the Baran–Wu 33-bus distribution network [1]. The scheduling horizon consists of 24 one-hour intervals.

## Files

| File | Contents |
| --- | --- |
| `IEEE_33_Bus_System_24.m` | Bus and branch data, hourly load and renewable forecasts, resource parameters, electricity tariffs, and operating cost coefficients. |
| `scenarios/33bus_tableII_scenarios.mat` | Training, validation, and independent test trajectories shared by the fixed and adjustable participation cases in Table II. |

## Network and resource inputs

The distributed generator is at bus 7, the photovoltaic (PV) unit at bus 23, stationary energy storage at bus 30, the wind unit at bus 32, and the electric vehicle (EV) aggregator at bus 33. The installed capacities are 1,800 kW for PV and 1,600 kW for wind.

| MATLAB variable | Description and units |
| --- | --- |
| `bus`, `branch` | Bus and branch matrices. Column definitions are given in the script. |
| `Bus_load_P_kW`, `Bus_load_Q_kW` | Hourly active and reactive loads by bus, in kW and kVAr, respectively. Each matrix has 33 rows and 24 columns. |
| `PV`, `WP` | Hourly PV and wind generation forecasts, in kW. |
| `Pij_limit`, `Qij_limit` | Branch active- and reactive-power limits, in kW and kVAr, respectively. |
| `MGprice`, `EV_ch_price`, `EV_dis_price` | Hourly grid electricity price, EV charging tariff, and EV discharging compensation, respectively, in CNY/kWh. |

## Forecast-error trajectories for Table II

Case A uses fixed participation factors, and Case B optimizes the hourly participation factors. Both cases use the same training, validation, and independent test trajectories.

| Split | Trajectories | MATLAB `twister` seed | PV and wind arrays |
| --- | ---: | ---: | --- |
| Training | 50 | 1 | `PV_s`, `WP_s` |
| Validation | 10,000 | 2 | `PV_s_validation`, `WP_s_validation` |
| Test | 10,000 | 20261130 | `PV_s_test`, `WP_s_test` |

Each array stores simulated renewable power output in kW after clipping to the physical output bounds. Rows correspond to the 24 scheduling hours, and columns correspond to trajectories. Matching column indices in the PV and wind arrays identify the same joint trajectory. The file also stores the hourly forecasts as `PV_forecast` and `WP_forecast`. Forecast errors are calculated as simulated output minus forecast.

## Loading the data in MATLAB

Run these commands from the repository root.

```matlab
run('IEEE_33_Bus_System_24.m')

scenarios = load(fullfile('scenarios', '33bus_tableII_scenarios.mat'));

pv_error_test_kW = scenarios.PV_s_test - scenarios.PV_forecast(:);
wind_error_test_kW = scenarios.WP_s_test - scenarios.WP_forecast(:);
```

The last two commands produce test forecast-error matrices of size `24 × 10000`. Use the corresponding training or validation arrays to compute forecast errors for those splits.

## Currency conversion

The input monetary values are stored in Chinese yuan (CNY). Monetary results in the paper are reported in U.S. dollars (USD), using 6.6668 CNY per USD.

## Network reference

[1] M. E. Baran and F. F. Wu, “Network reconfiguration in distribution systems for loss reduction and load balancing,” *IEEE Trans. Power Del.*, vol. 4, no. 2, pp. 1401–1407, Apr. 1989.

