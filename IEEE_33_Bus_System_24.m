%% IEEE 33-Bus Test Case with VPP Components
% Realistic 12.66 kV distribution network for planning and scheduling
% Base: 100 MVA, 12.66 kV distribution network
% Reference: R. Zimmerman, C. Murillo-Sánchez, and R. Thomas, 
%            "MATPOWER: Steady-State Operations, Planning and Analysis 
%            Tools for Power Systems Research and Education"

%% System MVA base
baseMVA = 100;

%% Bus data - IEEE 33 Bus System
%	bus_i	type	Pd	Qd	Gs	Bs	area	Vm	Va	baseKV	zone	Vmax	Vmin
bus = [
	1	3	0	0	0	0	1	1	0	12.66	1	1.1	0.9;        % 1: Slack bus (主变电站)
	2	1	100	60	0	0	1	1	0	12.66	1	1.1	0.9;       % 2: 商业区
	3	1	90	40	0	0	1	1	0	12.66	1	1.1	0.9;        % 3: 住宅
	4	1	120	80	0	0	1	1	0	12.66	1	1.1	0.9;       % 4: 工业
	5	1	60	30	0	0	1	1	0	12.66	1	1.1	0.9;        % 5: 住宅
	6	1	60	20	0	0	1	1	0	12.66	1	1.1	0.9;        % 6: 商业
	7	1	200	100	0	0	1	1	0	12.66	1	1.1	0.9;      % 7: 大型工业(DG节点)
	8	1	200	100	0	0	1	1	0	12.66	1	1.1	0.9;      % 8: 工业负荷
	9	1	60	20	0	0	1	1	0	12.66	1	1.1	0.9;        % 9: 商业
	10	1	60	20	0	0	1	1	0	12.66	1	1.1	0.9;       % 10: 住宅
	11	1	45	30	0	0	1	1	0	12.66	1	1.1	0.9;       % 11: 住宅
	12	1	60	35	0	0	1	1	0	12.66	1	1.1	0.9;       % 12: 商业
	13	1	60	35	0	0	1	1	0	12.66	1	1.1	0.9;       % 13: 工业
	14	1	120	80	0	0	1	1	0	12.66	1	1.1	0.9;      % 14: 工业
	15	1	60	10	0	0	1	1	0	12.66	1	1.1	0.9;       % 15: 商业
	16	1	60	20	0	0	1	1	0	12.66	1	1.1	0.9;       % 16: 住宅
	17	1	60	20	0	0	1	1	0	12.66	1	1.1	0.9;       % 17: 住宅
	18	1	90	40	0	0	1	1	0	12.66	1	1.1	0.9;       % 18: 工业
	19	1	90	40	0	0	1	1	0	12.66	1	1.1	0.9;       % 19: 住宅
	20	1	90	40	0	0	1	1	0	12.66	1	1.1	0.9;       % 20: 住宅
	21	1	90	40	0	0	1	1	0	12.66	1	1.1	0.9;       % 21: 商业
	22	1	90	40	0	0	1	1	0	12.66	1	1.1	0.9;       % 22: 工业
	23	1	90	50	0	0	1	1	0	12.66	1	1.1	0.9;       % 23: PV节点
	24	1	420	200	0	0	1	1	0	12.66	1	1.1	0.9;     % 24: 混合工业负荷
	25	1	60	25	0	0	1	1	0	12.66	1	1.1	0.9;       % 25: 商业
	26	1	60	25	0	0	1	1	0	12.66	1	1.1	0.9;       % 26: 住宅
	27	1	60	20	0	0	1	1	0	12.66	1	1.1	0.9;       % 27: 住宅
	28	1	60	20	0	0	1	1	0	12.66	1	1.1	0.9;       % 28: 商业
	29	1	120	70	0	0	1	1	0	12.66	1	1.1	0.9;      % 29: 工业
	30	1	200	600	0	0	1	1	0	12.66	1	1.1	0.9;     % 30: ESS节点
	31	1	150	70	0	0	1	1	0	12.66	1	1.1	0.9;      % 31: 混合负荷
	32	1	210	100	0	0	1	1	0	12.66	1	1.1	0.9;     % 32: 风电(WT)节点
	33	1	60	40	0	0	1	1	0	12.66	1	1.1	0.9;       % 33: EV充电站
];

%% Branch data - IEEE 33 Bus System
% 典型的放射状配电网络
%	fbus	tbus	r	x	b	rateA	rateB	rateC	ratio	angle	status	angmin	angmax
branch = [
	1	2	0.1221	0.0997	0	0	0	0	0	0	1	-360	360;   % 1-2
	2	3	0.0715	0.0619	0	0	0	0	0	0	1	-360	360;   % 2-3
	3	4	0.0942	0.1284	0	0	0	0	0	0	1	-360	360;   % 3-4
	4	5	0.0728	0.1147	0	0	0	0	0	0	1	-360	360;   % 4-5
	5	6	0.0646	0.0894	0	0	0	0	0	0	1	-360	360;   % 5-6
	6	7	0.0985	0.0828	0	0	0	0	0	0	1	-360	360;   % 6-7
	7	8	0.1452	0.0619	0	0	0	0	0	0	1	-360	360;   % 7-8
	8	9	0.0615	0.0757	0	0	0	0	0	0	1	-360	360;   % 8-9
	9	10	0.0857	0.0518	0	0	0	0	0	0	1	-360	360;  % 9-10
	10	11	0.0915	0.1372	0	0	0	0	0	0	1	-360	360; % 10-11
	11	12	0.1142	0.0715	0	0	0	0	0	0	1	-360	360; % 11-12
	3	15	0.1626	0.1328	0	0	0	0	0	0	1	-360	360; % 3-15 (分支)
	15	16	0.0513	0.0543	0	0	0	0	0	0	1	-360	360; % 15-16
	16	17	0.0815	0.1554	0	0	0	0	0	0	1	-360	360; % 16-17
	17	18	0.0914	0.1363	0	0	0	0	0	0	1	-360	360; % 17-18
	12	13	0.0545	0.1171	0	0	0	0	0	0	1	-360	360; % 12-13
	13	14	0.1626	0.1328	0	0	0	0	0	0	1	-360	360; % 13-14
	18	19	0.1373	0.0964	0	0	0	0	0	0	1	-360	360; % 18-19
	19	20	0.0939	0.0534	0	0	0	0	0	0	1	-360	360; % 19-20
	20	21	0.1117	0.1694	0	0	0	0	0	0	1	-360	360; % 20-21
	21	22	0.0621	0.1298	0	0	0	0	0	0	1	-360	360; % 21-22
	1	23	0.0612	0.1514	0	0	0	0	0	0	1	-360	360; % 1-23 (PV主干)
	23	24	0.0923	0.0662	0	0	0	0	0	0	1	-360	360; % 23-24
	24	25	0.0832	0.0815	0	0	0	0	0	0	1	-360	360; % 24-25
	25	26	0.1241	0.1173	0	0	0	0	0	0	1	-360	360; % 25-26
	26	27	0.0715	0.0522	0	0	0	0	0	0	1	-360	360; % 26-27
	27	28	0.0628	0.0914	0	0	0	0	0	0	1	-360	360; % 27-28
	28	29	0.0737	0.0671	0	0	0	0	0	0	1	-360	360; % 28-29
	1	30	0.1221	0.0997	0	0	0	0	0	0	1	-360	360; % 1-30 (ESS干线)
	30	31	0.0728	0.0716	0	0	0	0	0	0	1	-360	360; % 30-31
	31	32	0.0947	0.0966	0	0	0	0	0	0	1	-360	360; % 31-32 (WT)
	32	33	0.0719	0.0721	0	0	0	0	0	0	1	-360	360; % 32-33 (EV)
];

%% 虚拟电厂数量和节点分配 (VPP Configuration)
VPP_Number = 5;

% VPP节点和资源分配
VPP_nodes = [7, 23, 30, 32, 33];  % 5个VPP节点
% VPP1: 节点7  - DG分布式发电
% VPP2: 节点23 - PV光伏电站
% VPP3: 节点30 - ESS储能系统
% VPP4: 节点32 - WT风电机组
% VPP5: 节点33 - EV电动汽车充电站

%% 系统基本参数 (System Basic Parameters)
Bus_Number = size(bus, 1);
Branch_Number = size(branch, 1);
T = 24;  % 时间段数

Pij_limit = 900 * ones(Bus_Number, Bus_Number); % 基础容量
% Pij_limit(1,2) = 5000; Pij_limit(2,1) = 5000;    % 主馈线
% Pij_limit(2,3) = 4000; Pij_limit(3,2) = 4000;
% Pij_limit(1,30) = 3000; Pij_limit(30,1) = 3000;  % 储能干线
Qij_limit = 1000 * ones(Bus_Number, Bus_Number);  % Reactive power limit (kVAr)

%% 分支R、X参数计算 (Branch R, X parameter calculation)
branch_r_x = zeros(size(branch, 1), 4);
branch_r_x(:, 1:2) = branch(:, 1:2);
branch_r_x(:, 3) = branch(:, 3);
branch_r_x(:, 4) = branch(:, 4);

Rij_matrix = inf * ones(Bus_Number, Bus_Number);
Xij_matrix = inf * ones(Bus_Number, Bus_Number);

z = 1;  % Scaling factor

% Build R and X matrices
for i = 1:Branch_Number
    Rij_matrix(branch_r_x(i, 1), branch_r_x(i, 2)) = branch_r_x(i, 3) / z;
    Rij_matrix(branch_r_x(i, 2), branch_r_x(i, 1)) = branch_r_x(i, 3) / z;
    Xij_matrix(branch_r_x(i, 1), branch_r_x(i, 2)) = branch_r_x(i, 4) / z;
    Xij_matrix(branch_r_x(i, 2), branch_r_x(i, 1)) = branch_r_x(i, 4) / z;
end

%% 导纳矩阵计算 (Admittance matrix calculation)
%% --- 补全版：四矩阵导纳计算 ---
V_base = 12.66;             % kV
S_base = 1000;              % kW
Z_base = V_base^2 * 1000 / S_base; 

Y_po = zeros(Bus_Number, Bus_Number); % 有功-角度 (Active-Angle)
Y_pv = zeros(Bus_Number, Bus_Number); % 有功-电压 (Active-Voltage)
Y_qo = zeros(Bus_Number, Bus_Number); % 无功-角度 (Reactive-Angle)
Y_qv = zeros(Bus_Number, Bus_Number); % 无功-电压 (Reactive-Voltage)

for k = 1:Branch_Number
    f = branch(k,1); t = branch(k,2);
    r = branch(k,3) / Z_base; 
    x = branch(k,4) / Z_base;
    
    % 计算支路的电导 g 和电纳 b
    denominator = r^2 + x^2;
    g = r / denominator;
    b = x / denominator;
    
    % 填充非对角线元素 (Off-diagonal)
    Y_po(f,t) = -b; Y_po(t,f) = -b;
    Y_pv(f,t) = g;  Y_pv(t,f) = g;   % 注意：此处符号需与你的潮流方程定义一致
    Y_qo(f,t) = -g; Y_qo(t,f) = -g;
    Y_qv(f,t) = -b; Y_qv(t,f) = -b;
end

% 计算对角线元素 (Diagonal)
for i = 1:Bus_Number
    Y_po(i,i) = -sum(Y_po(i,:));
    Y_pv(i,i) = -sum(Y_pv(i,:));
    Y_qo(i,i) = -sum(Y_qo(i,:));
    Y_qv(i,i) = -sum(Y_qv(i,:));
end

Y_po = sparse(Y_po);
Y_pv = sparse(Y_pv);
Y_qo = sparse(Y_qo);
Y_qv = sparse(Y_qv);
%% =====================================================
%% 时间序列数据生成 (Time-series data generation)
%% =====================================================

% 更合理的电价曲线 (Realistic electricity prices) - 单位: ¥/MWh
% 峰谷电价典型曲线：深谷(23-7点)、低谷(7-10点)、平时(10-15点、17-21点)、高峰(15-17点、21-23点)
E_Price_pu_base = [300, 280, 260, 250, 280, 350, 450, 500, 550, 600, ...
    650, 700, 750, 700, 850, 900, 850, 750, 700, 650, ...
    600, 500, 400, 350];  % 单位: ¥/MWh
E_Price_p = E_Price_pu_base / 1000;  % 转换为 ¥/kWh

% 光伏功率输出 (PV power output) - 0-1 per unit
% 典型晴天曲线，峰值在11-13点
P_PV_pu_base = [0.00, 0.00, 0.00, 0.00, 0.00, 0.05, 0.15, 0.35, 0.55, 0.72, ...
    0.85, 0.92, 0.95, 0.92, 0.85, 0.72, 0.55, 0.35, 0.15, 0.05, ...
    0.00, 0.00, 0.00, 0.00];
P_PV_p = P_PV_pu_base;

% 风电功率输出 (Wind power output) - 0-1 per unit
% 典型风电曲线，早晚和夜间风速较大
P_Wind_pu_base = [0.55, 0.50, 0.45, 0.42, 0.40, 0.38, 0.40, 0.42, 0.45, 0.48, ...
    0.50, 0.52, 0.50, 0.48, 0.45, 0.43, 0.45, 0.50, 0.60, 0.65, ...
    0.68, 0.65, 0.60, 0.58];
P_Wind_p = P_Wind_pu_base;

% 用电负荷曲线 (Load profile) - 0-1 per unit
% 典型工商业混合负荷：早晨上升，中午降低，傍晚高峰，夜间低谷
P_Eload_pu_base = [0.55, 0.50, 0.45, 0.42, 0.45, 0.60, 0.80, 0.95, 1.00, 0.95, ...
    0.90, 0.85, 0.75, 0.80, 0.90, 0.98, 1.00, 0.95, 0.90, 0.85, ...
    0.75, 0.70, 0.65, 0.60];
P_Eload_p = P_Eload_pu_base;

% 备用市场价格 (Reserve market prices) - 单位: ¥/MW
RM_Price_pu_base = [50, 45, 40, 38, 42, 55, 70, 85, 95, 105, ...
    115, 125, 120, 115, 130, 140, 135, 125, 115, 105, ...
    95, 85, 70, 60];
RM_Price_p = RM_Price_pu_base / 1000;  % 转换为 ¥/kW

% 电价合成 (Composite electricity price) - 实时电价 + 备用价格
MGprice = E_Price_p*0.8 + 0.1 * RM_Price_p;

%% 新能源功率 (Renewable energy power) - kW
Cap_PV = 1800;
Cap_WP = 1600;
PV = 1800 * P_PV_p;         % PV装机容量
WP = 1600 * P_Wind_p;       % WT装机容量

% EV充电负荷 (EV charging load) - kW
EV_P = [20, 15, 10, 8, 10, 80, 120, 80, 50, 80, ...
    100, 80, 50, 60, 100, 120, 150, 150, 150, 120, ...
    100, 80, 50, 30];

%% 负荷矩阵 (Load matrix) [33 buses × 24 periods]
% 基于各节点基础负荷的时间变化
a_p = P_Eload_p;   % 有功负荷因子
a_q = 0.5 * P_Eload_p;  % 无功负荷因子 (通常是有功的50%)

Bus_load_P_kW = bus(:, 3) .* a_p;  % [33 × 24] 有功负荷
Bus_load_Q_kW = bus(:, 4) .* a_q;  % [33 × 24] 无功负荷

% 总负荷
lp = sum(Bus_load_P_kW, 1);  % 每个时期的总有功负荷 [1 × 24]
lq = sum(Bus_load_Q_kW, 1);  % 每个时期的总无功负荷 [1 × 24]

%% =====================================================
%% 经济性参数 (ECONOMIC PARAMETERS)
%% =====================================================

%% 1. 分布式发电机组(DG)成本函数参数
a_G = 0.001;      % 二次项 ¥/MW²/h
b_G = 40;         % 一次项 ¥/MW/h
c_G = 0;          % 常数项 ¥/h

%% 2. 弃电成本 (Curtailment penalty)
c_curtail_W = 0.30;         % 风电弃电成本 [¥/kWh]
c_curtail_PV = 0.50;        % 光伏弃光成本 [¥/kWh]

%% 3. 储能系统(ESS)成本参数
c_ch_fixed = 20;            % 充电固定成本 [¥/h]
c_ch_var = 0.02;            % 充电变量成本 [¥/kWh]
c_dis_fixed = 20;           % 放电固定成本 [¥/h]
c_dis_var = 0.02;           % 放电变量成本 [¥/kWh]
c_degrade = 0.05;           % 电池衰减成本 [¥/kWh]

% 储能系统状态参数
C_ESS = 3000;               % 容量提升至 3000 kWh
ess_max_ch_power = 1500;    % 提升吞吐边界限制
ess_max_dis_power = 1500;
ess_efficiency_ch = 0.95;   % 充电效率
ess_efficiency_dis = 0.95;  % 放电效率
ess_soc_min = 0.2;          % 最小荷电状态(SOC)
ess_soc_max = 0.9;          % 最大荷电状态(SOC)
ev_node = 33;

%% 4. 电动汽车(EV)参数
c_ev_ch_service = 0.05;     % EV充电服务费 [¥/kWh]
c_ev_dis_incentive = 0.4;   % EV放电激励价格 [¥/kWh]

% EV充电价格矩阵 [24 periods]
EV_ch_price = (MGprice + c_ev_ch_service) * 1.1;
EV_ch_price(1:6) = MGprice(1:6) + c_ev_ch_service * 0.8;
EV_ch_price(23:24) = MGprice(23:24) + c_ev_ch_service * 0.8;

% EV放电价格矩阵 [24 periods]
EV_dis_price = c_ev_dis_incentive * ones(1, 24);
EV_dis_price(15:17) = c_ev_dis_incentive * 1.5;
EV_dis_price(21:23) = c_ev_dis_incentive * 1.3;

% EV系统参数
ev_capacity = 60;           % EV单个电池容量 [kWh]
ev_num = 20;                % EV数量
ev_efficiency_ch = 0.92;    % EV充电效率
ev_efficiency_dis = 0.92;   % EV放电效率
ev_max_ch_power = 30;       % 单车最大充电功率 [kW]
ev_max_dis_power = 30;      % 单车最大放电功率 [kW]
ev_soc_min = 0.2;           % EV最小荷电状态
ev_soc_max = 0.95;          % EV最大荷电状态

%% 5. 上级电网购电限制 (Grid purchase limits)
DN_Buy_P_limit = 5000;      % kW - 上级电网可提供的最大功率
DN_Buy_Q_limit = 2000;      % kVAr

%% 发电机参数 (Generator parameters)
% DG和储能的合理配置
DG_con_SN = [2000, 1000];   % DG额定容量: 2000kW, 1000kW (2台)
Pcon_max = [DG_con_SN(1), DG_con_SN(2)];
Qcon_max = [DG_con_SN(1), DG_con_SN(2)];
Qcon_min = [-DG_con_SN(1), -DG_con_SN(2)];
Pcon_min = [0, 0];  % DG最小出力