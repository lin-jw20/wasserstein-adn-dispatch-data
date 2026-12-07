# Modified 33-Bus Distribution System Data

This repository provides the deterministic inputs and renewable generation scenarios for the 33-bus experiments in “Wasserstein Distributionally Robust Scheduling in Active Distribution Networks with Decision-Dependent Uncertainty.”

The 33-bus network used in the study is specified in `IEEE_33_Bus_System_24.m`. The scheduling horizon consists of 24 one-hour intervals.

## Files

| File | Contents |
| --- | --- |
| [`IEEE_33_Bus_System_24.m`](IEEE_33_Bus_System_24.m) | Bus and branch data, hourly load and renewable generation forecasts, resource parameters, electricity tariffs, and operating cost coefficients. |
| [`33bus_tableII_scenarios.mat`](scenarios/33bus_tableII_scenarios.mat) | Training, validation, and independent test trajectories shared by the fixed and adjustable participation cases in Table II. |
| [`33bus_baseline_scenarios.mat`](scenarios/33bus_baseline_scenarios.mat) | Two training sets and a shared test set for the standard 33-bus comparison shown in Fig. 2. |
| [`33bus_voltage_stress_scenarios.mat`](scenarios/33bus_voltage_stress_scenarios.mat) | Training and test forecast errors for the voltage stress test shown in Fig. 3. |

## Network and resource inputs

The distributed generator is at bus 7, the photovoltaic (PV) unit at bus 23, stationary energy storage at bus 30, the wind unit at bus 32, and the electric vehicle (EV) aggregator at bus 33. The installed capacities are 1,800 kW for PV and 1,600 kW for wind.

| MATLAB variable | Description and units |
| --- | --- |
| `bus`, `branch` | Bus and branch matrices. Column definitions are given in the script. |
| `Bus_load_P_kW`, `Bus_load_Q_kW` | Hourly active and reactive loads by bus, in kW and kVAr, respectively. Each matrix has 33 rows and 24 columns. |
| `PV`, `WP` | Hourly PV and wind generation forecasts, in kW. |
| `Pij_limit`, `Qij_limit` | Branch active- and reactive-power limits, in kW and kVAr, respectively. |
| `MGprice`, `EV_ch_price`, `EV_dis_price` | Hourly grid electricity price, EV charging tariff, and EV discharging compensation, respectively, in CNY/kWh. |

## Renewable scenario data

Each scenario matrix has 24 rows, one per scheduling hour, and one column per trajectory. Matching column indices in paired PV and wind arrays identify the same joint trajectory.

### Table II. Participation-factor ablation

Case A uses fixed participation factors, and Case B optimizes the hourly participation factors. Both cases use the same training, validation, and independent test trajectories.

| Split | Trajectories | MATLAB `twister` seed | PV and wind arrays |
| --- | ---: | ---: | --- |
| Training | 50 | 1 | `PV_s`, `WP_s` |
| Validation | 10,000 | 2 | `PV_s_validation`, `WP_s_validation` |
| Test | 10,000 | 20261130 | `PV_s_test`, `WP_s_test` |

The arrays contain simulated generation in kW after clipping to the physical output bounds. The hourly forecasts are stored as `PV_forecast` and `WP_forecast`. Forecast errors are calculated as simulated output minus the corresponding hourly forecast.

### Fig. 2. Standard 33-bus comparison

Data sets 1 and 2 each contain 50 training trajectories, generated with seeds 1 and 3, respectively. The two data sets share 10,000 test trajectories.

| Split | PV and wind arrays |
| --- | --- |
| Data set 1 training | `PV_train_set1`, `WP_train_set1` |
| Data set 2 training | `PV_train_set2`, `WP_train_set2` |
| Shared test | `PV_test`, `WP_test` |

These arrays contain simulated generation in kW. Subtract `PV_forecast` or `WP_forecast` to obtain the corresponding forecast errors.

### Fig. 3. Voltage stress test

The file contains the hourly PV and wind forecasts for the stress case and 50 training trajectories stored as `PV_error_train` and `WP_error_train`. Each element of `test` contains the seed and 10,000 test trajectories for one column of Fig. 3. `test(1)` corresponds to the left column, and `test(2)` to the right column.

The training arrays and the test fields `PV_error_kW` and `WP_error_kW` store forecast errors directly in kW. The file also records the stress hours, wind and load scaling factors, substation voltage setpoint, and feeder impedance multiplier.

## Loading the data in MATLAB

Run the following commands from the repository root.

```matlab
run('IEEE_33_Bus_System_24.m')

tableII = load(fullfile('scenarios', '33bus_tableII_scenarios.mat'));
baseline = load(fullfile('scenarios', '33bus_baseline_scenarios.mat'));
stress = load(fullfile('scenarios', '33bus_voltage_stress_scenarios.mat'));

% Example test forecast-error matrices in kW.
pv_error_tableII_kW = tableII.PV_s_test - tableII.PV_forecast(:);
wind_error_baseline_kW = baseline.WP_test - baseline.WP_forecast(:);
pv_error_stress_left_kW = stress.test(1).PV_error_kW;
```

Each example produces a test forecast-error matrix of size `24 × 10000`.

## Currency conversion

The input monetary values are expressed in Chinese yuan (CNY). Monetary results in the paper are reported in U.S. dollars (USD), using a conversion rate of 6.6668 CNY per USD.
