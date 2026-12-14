%% ===== Fix Karachi Time Column =====

% Fix time column
BC22.Time = datetime(erase(string(BC22.Time), "'"), 'InputFormat', 'dd-MMM-yyyy HH:mm:ss');
BC23.Time = datetime(erase(string(BC23.Time), "'"), 'InputFormat', 'dd-MMM-yyyy HH:mm:ss');

% Fix to proper 24 hour format
BC22.Time = datetime(2022,1,1,0,0,0) + hours(0:height(BC22)-1)';
BC23.Time = datetime(2023,1,1,0,0,0) + hours(0:height(BC23)-1)';

% Verify
disp(BC22.Time(1:3))
disp(height(BC22))
disp(height(BC23))

%% ===== Karachi Aggregates =====

% Get districts (columns 2 to 18, excluding last average column)
districts = BC22.Properties.VariableNames(2:18);
n = length(districts);

% Extract time components
BC22_hour = hour(BC22.Time);
BC23_hour = hour(BC23.Time);
BC22_day = day(BC22.Time, 'dayofyear');
BC23_day = day(BC23.Time, 'dayofyear');
BC22_month = month(BC22.Time);
BC23_month = month(BC23.Time);

disp('Districts:')
disp(districts)
disp(['Number of districts: ', num2str(n)])

%% ===== Hourly Aggregates (NaN fix) =====

Hourly22 = zeros(24, n);
Hourly23 = zeros(24, n)       ;

for h = 0:23
    rows22 = BC22_hour == h;
    rows23 = BC23_hour == h;

    for d = 1:n
        Hourly22(h+1, d) = mean(BC22{rows22, d+1}, 'omitnan');
        Hourly23(h+1, d) = mean(BC23{rows23, d+1}, 'omitnan');
    end
end

% Convert to table
Hourly22_table = array2table(Hourly22, 'VariableNames', districts);
Hourly23_table = array2table(Hourly23, 'VariableNames', districts);
Hourly22_table.Hour = (0:23)';
Hourly23_table.Hour = (0:23)';

disp('Hourly Aggregates 2022:')
disp(Hourly22_table)
disp('Hourly Aggregates 2023:')
disp(Hourly23_table)

x_hourly = 0:23;
x_daily = 1:365;
x_monthly = 1:12;
x_seasonal = 1:4;
months = {'Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'};
seasons = {'Winter','Spring','Summer','Autumn'};

% Hourly Graph
figure
plot(x_hourly, Hourly22(:, 1:n))
title('Hourly BC Concentration 2022 - Karachi')
xlabel('Hour of Day')
ylabel('BC Concentration (µg/m³)')
legend(districts, 'Location', 'bestoutside', 'FontSize', 6)
grid on

figure
plot(x_hourly, Hourly23(:, 1:n))
title('Hourly BC Concentration 2023 - Karachi')
xlabel('Hour of Day')
ylabel('BC Concentration (µg/m³)')
legend(districts, 'Location', 'bestoutside', 'FontSize', 6)
grid on

%% ===== Daily Aggregates =====

Daily22 = zeros(365, n);
Daily23 = zeros(365, n);

for d = 1:365
    rows22 = BC22_day == d;
    rows23 = BC23_day == d;

    for i = 1:n
        Daily22(d, i) = mean(BC22{rows22, i+1}, 'omitnan');
        Daily23(d, i) = mean(BC23{rows23, i+1}, 'omitnan');
    end
end

Daily22_table = array2table(Daily22, 'VariableNames', districts);
Daily23_table = array2table(Daily23, 'VariableNames', districts);


% Daily Graph
figure
plot(x_daily, Daily22)
title('Daily BC Concentration 2022 - Karachi')
xlabel('Day of Year')
ylabel('BC Concentration (µg/m³)')
legend(districts, 'Location', 'bestoutside', 'FontSize', 6)
grid on

figure
plot(x_daily, Daily23)
title('Daily BC Concentration 2023 - Karachi')
xlabel('Day of Year')
ylabel('BC Concentration (µg/m³)')
legend(districts, 'Location', 'bestoutside', 'FontSize', 6)
grid on


%% ===== Monthly Aggregates =====

Monthly22 = zeros(12, n);
Monthly23 = zeros(12, n);

for m = 1:12
    rows22 = BC22_month == m;
    rows23 = BC23_month == m;

    for i = 1:n
        Monthly22(m, i) = mean(BC22{rows22, i+1}, 'omitnan');
        Monthly23(m, i) = mean(BC23{rows23, i+1}, 'omitnan');
    end
end

Monthly22_table = array2table(Monthly22, 'VariableNames', districts);
Monthly23_table = array2table(Monthly23, 'VariableNames', districts);
Monthly22_table.Month = {'Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'}';
Monthly23_table.Month = {'Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'}';


% Monthly Graph
figure
plot(x_monthly, Monthly22)
title('Monthly BC Concentration 2022 - Karachi')
xlabel('Month')
ylabel('BC Concentration (µg/m³)')
xticks(1:12)
xticklabels(months)
legend(districts, 'Location', 'bestoutside', 'FontSize', 6)
grid on

figure
plot(x_monthly, Monthly23)
title('Monthly BC Concentration 2023 - Karachi')
xlabel('Month')
ylabel('BC Concentration (µg/m³)')
xticks(1:12)
xticklabels(months)
legend(districts, 'Location', 'bestoutside', 'FontSize', 6)
grid on

%% ===== Seasonal Aggregates =====

Seasonal22 = zeros(4, n);
Seasonal23 = zeros(4, n);

for i = 1:n
    Seasonal22(1, i) = mean(BC22{BC22_month==12 | BC22_month==1 | BC22_month==2, i+1}, 'omitnan');
    Seasonal23(1, i) = mean(BC23{BC23_month==12 | BC23_month==1 | BC23_month==2, i+1}, 'omitnan');
    Seasonal22(2, i) = mean(BC22{BC22_month==3 | BC22_month==4 | BC22_month==5, i+1}, 'omitnan');
    Seasonal23(2, i) = mean(BC23{BC23_month==3 | BC23_month==4 | BC23_month==5, i+1}, 'omitnan');
    Seasonal22(3, i) = mean(BC22{BC22_month==6 | BC22_month==7 | BC22_month==8, i+1}, 'omitnan');
    Seasonal23(3, i) = mean(BC23{BC23_month==6 | BC23_month==7 | BC23_month==8, i+1}, 'omitnan');
    Seasonal22(4, i) = mean(BC22{BC22_month==9 | BC22_month==10 | BC22_month==11, i+1}, 'omitnan');
    Seasonal23(4, i) = mean(BC23{BC23_month==9 | BC23_month==10 | BC23_month==11, i+1}, 'omitnan');
end

Seasonal22_table = array2table(Seasonal22, 'VariableNames', districts);
Seasonal23_table = array2table(Seasonal23, 'VariableNames', districts);
Seasonal22_table.Season = {'Winter','Spring','Summer','Autumn'}';
Seasonal23_table.Season = {'Winter','Spring','Summer','Autumn'}';


% Seasonal Graph
figure
plot(x_seasonal, Seasonal22)
title('Seasonal BC Concentration 2022 - Karachi')
xlabel('Season')
ylabel('BC Concentration (µg/m³)')
xticks(1:4)
xticklabels(seasons)
legend(districts, 'Location', 'bestoutside', 'FontSize', 6)
grid on

figure
plot(x_seasonal, Seasonal23)
title('Seasonal BC Concentration 2023 - Karachi')
xlabel('Season')
ylabel('BC Concentration (µg/m³)')
xticks(1:4)
xticklabels(seasons)
legend(districts, 'Location', 'bestoutside', 'FontSize', 6)
grid on

%% ===== Annual Aggregates =====

Annual22 = zeros(1, n);
Annual23 = zeros(1, n);

for i = 1:n
    Annual22(1, i) = mean(BC22{:, i+1}, 'omitnan');
    Annual23(1, i) = mean(BC23{:, i+1}, 'omitnan');
end

Annual22_table = array2table(Annual22, 'VariableNames', districts);
Annual23_table = array2table(Annual23, 'VariableNames', districts);
Annual22_table.Year = 2022;
Annual23_table.Year = 2023;

disp('Daily, Monthly, Seasonal and Annual Aggregates Done!')

% Annual Graph
figure
bar(1:n, [Annual22; Annual23]')
title('Annual BC Concentration 2022 vs 2023 - Karachi')
xlabel('Districts')
ylabel('BC Concentration (µg/m³)')
xticks(1:n)
xticklabels(districts)
xtickangle(45)
legend('2022', '2023', 'Location', 'bestoutside')
grid on

%% ===== Monthly Comparison All Districts 2022 vs 2023 - Karachi =====

x = 1:12;
months = {'Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'};

figure
for i = 1:n
    plot(x, Monthly22(:, i), 'b--', 'LineWidth', 1)
    hold on
    plot(x, Monthly23(:, i), 'r-', 'LineWidth', 1)
end
hold off
title('Monthly BC Concentration All Districts 2022 vs 2023 - Karachi')
xlabel('Month')
ylabel('BC Concentration (µg/m³)')
xticks(1:12)
xticklabels(months)
legend({'2022','2023'}, 'Location', 'bestoutside')
grid on

%% ===== Seasonal Comparison All Districts 2022 vs 2023 - Karachi =====

x = 1:4;
seasons = {'Winter','Spring','Summer','Autumn'};

figure
for i = 1:n
    plot(x, Seasonal22(:, i), 'b--', 'LineWidth', 1)
    hold on
    plot(x, Seasonal23(:, i), 'r-', 'LineWidth', 1)
end
hold off
title('Seasonal BC Concentration All Districts 2022 vs 2023 - Karachi')
xlabel('Season')
ylabel('BC Concentration (µg/m³)')
xticks(1:4)
xticklabels(seasons)
legend({'2022','2023'}, 'Location', 'bestoutside')
grid on

%% ===== Save Karachi Tables to Excel =====

Hourly22_table = array2table(Hourly22, 'VariableNames', districts);
Hourly23_table = array2table(Hourly23, 'VariableNames', districts);

Daily22_table = array2table(Daily22, 'VariableNames', districts);
Daily23_table = array2table(Daily23, 'VariableNames', districts);

Monthly22_table = array2table(Monthly22, 'VariableNames', districts);
Monthly23_table = array2table(Monthly23, 'VariableNames', districts);
Monthly22_table.Month = {'Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'}';
Monthly23_table.Month = {'Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'}';

Seasonal22_table = array2table(Seasonal22, 'VariableNames', districts);
Seasonal23_table = array2table(Seasonal23, 'VariableNames', districts);
Seasonal22_table.Season = {'Winter','Spring','Summer','Autumn'}';
Seasonal23_table.Season = {'Winter','Spring','Summer','Autumn'}';

Annual22_table = array2table(Annual22, 'VariableNames', districts);
Annual23_table = array2table(Annual23, 'VariableNames', districts);

% Save to Excel
writetable(Hourly22_table,   'BC_KHI_Analysis.xlsx', 'Sheet', 'Hourly_2022')
writetable(Hourly23_table,   'BC_KHI_Analysis.xlsx', 'Sheet', 'Hourly_2023')
writetable(Daily22_table,    'BC_KHI_Analysis.xlsx', 'Sheet', 'Daily_2022')
writetable(Daily23_table,    'BC_KHI_Analysis.xlsx', 'Sheet', 'Daily_2023')
writetable(Monthly22_table,  'BC_KHI_Analysis.xlsx', 'Sheet', 'Monthly_2022')
writetable(Monthly23_table,  'BC_KHI_Analysis.xlsx', 'Sheet', 'Monthly_2023')
writetable(Seasonal22_table, 'BC_KHI_Analysis.xlsx', 'Sheet', 'Seasonal_2022')
writetable(Seasonal23_table, 'BC_KHI_Analysis.xlsx', 'Sheet', 'Seasonal_2023')
writetable(Annual22_table,   'BC_KHI_Analysis.xlsx', 'Sheet', 'Annual_2022')
writetable(Annual23_table,   'BC_KHI_Analysis.xlsx', 'Sheet', 'Annual_2023')

disp('All Karachi tables saved to BC_KHI_Analysis.xlsx!')
