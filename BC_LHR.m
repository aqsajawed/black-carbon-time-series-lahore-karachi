% BC_LHR.m - Black carbon time series analysis, Lahore, 2022-2023
%
% NOTE: Reconstructed from the published MATLAB report BC_LHR.pdf, because
% the original script file was not available. The code is transcribed as
% shown in that report; it has not been re-run.
%
% Requires BC22 and BC23 (hourly data tables: first column Time, then 20
% Lahore locations) to already be in the workspace. The data import step is
% not part of the published code.

%% ===== Fix Time Column =====

% Remove the trailing apostrophe and convert to datetime
BC22.Time = datetime(erase(string(BC22.Time), "'"), 'InputFormat', 'dd-MMM-yyyy HH:mm:ss');
BC23.Time = datetime(erase(string(BC23.Time), "'"), 'InputFormat', 'dd-MMM-yyyy HH:mm:ss');

% Verify
disp(class(BC22.Time))
disp(BC22.Time(1:3))

%% ===== Fix Time to Proper 24-Hour Format =====

% Generate correct hourly timestamps for full year
StartTime22 = datetime(2022, 1, 1, 0, 0, 0);
StartTime23 = datetime(2023, 1, 1, 0, 0, 0);

BC22.Time = StartTime22 + hours(0 : height(BC22)-1)';
BC23.Time = StartTime23 + hours(0 : height(BC23)-1)';

% Verify
disp(BC22.Time(1:5))
disp(BC23.Time(1:5))

%% ===== Hourly Aggregates =====

% Step 1: Extract hour from time
BC22_hour = hour(BC22.Time);
BC23_hour = hour(BC23.Time);

% Step 2: Get districts and number
districts = BC22.Properties.VariableNames(2:end);
n = length(districts);

% Step 3: Calculate mean for each hour
Hourly22 = zeros(24, n);
Hourly23 = zeros(24, n);

for h = 0:23
    rows22 = BC22_hour == h;
    rows23 = BC23_hour == h;

    for d = 1:n
        Hourly22(h+1, d) = mean(BC22{rows22, d+1});
        Hourly23(h+1, d) = mean(BC23{rows23, d+1});
    end
end

% Step 4: Convert to table with district names
Hourly22_table = array2table(Hourly22, 'VariableNames', districts);
Hourly23_table = array2table(Hourly23, 'VariableNames', districts);

Hourly22_table.Hour = (0:23)';
Hourly23_table.Hour = (0:23)';

disp('Hourly Aggregates 2022:')
disp(Hourly22_table)
disp('Hourly Aggregates 2023:')
disp(Hourly23_table)

%% ===== Hoursly Graph =====

% Remove Hour from districts
districts = districts(1:20);

% Now plot again
x = 0:23;

% Plot 2022
figure
plot(x, Hourly22(:, 1:20))
title('Hourly BC Concentration 2022')
xlabel('Hour of Day')
ylabel('BC Concentration (µg/m³)')
legend(districts, 'Location', 'bestoutside', 'FontSize', 6)
grid on

% Plot 2023
figure
plot(x, Hourly23(:, 1:20))
title('Hourly BC Concentration 2023')
xlabel('Hour of Day')
ylabel('BC Concentration (µg/m³)')
legend(districts, 'Location', 'bestoutside', 'FontSize', 6)
grid on

%% ===== Daily Aggregates =====

% Step 1: Extract day number from time (1 to 365)
BC22_day = day(BC22.Time, 'dayofyear');
BC23_day = day(BC23.Time, 'dayofyear');

% Step 2: Calculate mean for each day
Daily22 = zeros(365, 20);
Daily23 = zeros(365, 20);

for d = 1:365
    rows22 = BC22_day == d;
    rows23 = BC23_day == d;

    for i = 1:20
        Daily22(d, i) = mean(BC22{rows22, i+1});
        Daily23(d, i) = mean(BC23{rows23, i+1});
    end
end

% Step 3: Display as table
Daily22_table = array2table(Daily22, 'VariableNames', districts);
Daily23_table = array2table(Daily23, 'VariableNames', districts);

disp('Daily Aggregates 2022:')
disp(Daily22_table)
disp('Daily Aggregates 2023:')
disp(Daily23_table)

%% ===== Daily Graph =====

x = 1:365;

% Plot 2022
figure
plot(x, Daily22)
title('Daily BC Concentration 2022')
xlabel('Day of Year')
ylabel('BC Concentration (µg/m³)')
legend(districts, 'Location', 'bestoutside', 'FontSize', 6)
grid on

% Plot 2023
figure
plot(x, Daily23)
title('Daily BC Concentration 2023')
xlabel('Day of Year')
ylabel('BC Concentration (µg/m³)')
legend(districts, 'Location', 'bestoutside', 'FontSize', 6)
grid on

%% ===== Monthly Aggregates =====

% Step 1: Extract month from time (1 to 12)
BC22_month = month(BC22.Time);
BC23_month = month(BC23.Time);

% Step 2: Calculate mean for each month
Monthly22 = zeros(12, 20);
Monthly23 = zeros(12, 20);

for m = 1:12
    rows22 = BC22_month == m;
    rows23 = BC23_month == m;

    for i = 1:20
        Monthly22(m, i) = mean(BC22{rows22, i+1});
        Monthly23(m, i) = mean(BC23{rows23, i+1});
    end
end

% Step 3: Display as table
Monthly22_table = array2table(Monthly22, 'VariableNames', districts);
Monthly23_table = array2table(Monthly23, 'VariableNames', districts);

% Add month names
Monthly22_table.Month = {'Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'}';
Monthly23_table.Month = {'Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'}';

disp('Monthly Aggregates 2022:')
disp(Monthly22_table)
disp('Monthly Aggregates 2023:')
disp(Monthly23_table)

%% ===== Monthly Graph =====

x = 1:12;
months = {'Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'};

% Plot 2022
figure
plot(x, Monthly22)
title('Monthly BC Concentration 2022')
xlabel('Month')
ylabel('BC Concentration (µg/m³)')
xticks(1:12)
xticklabels(months)
legend(districts, 'Location', 'bestoutside', 'FontSize', 6)
grid on

% Plot 2023
figure
plot(x, Monthly23)
title('Monthly BC Concentration 2023')
xlabel('Month')
ylabel('BC Concentration (µg/m³)')
xticks(1:12)
xticklabels(months)
legend(districts, 'Location', 'bestoutside', 'FontSize', 6)
grid on

%% ===== Seasonal Aggregates =====

% Step 1: Extract month from time
BC22_month = month(BC22.Time);
BC23_month = month(BC23.Time);

% Step 2: Define seasons
% Winter = Dec, Jan, Feb   (12, 1, 2)
% Spring = Mar, Apr, May   (3, 4, 5)
% Summer = Jun, Jul, Aug   (6, 7, 8)
% Autumn = Sep, Oct, Nov   (9, 10, 11)

% Step 3: Calculate mean for each season
Seasonal22 = zeros(4, 20);
Seasonal23 = zeros(4, 20);

for i = 1:20
    % Winter
    Seasonal22(1, i) = mean(BC22{BC22_month==12 | BC22_month==1 | BC22_month==2, i+1});
    Seasonal23(1, i) = mean(BC23{BC23_month==12 | BC23_month==1 | BC23_month==2, i+1});

    % Spring
    Seasonal22(2, i) = mean(BC22{BC22_month==3 | BC22_month==4 | BC22_month==5, i+1});
    Seasonal23(2, i) = mean(BC23{BC23_month==3 | BC23_month==4 | BC23_month==5, i+1});

    % Summer
    Seasonal22(3, i) = mean(BC22{BC22_month==6 | BC22_month==7 | BC22_month==8, i+1});
    Seasonal23(3, i) = mean(BC23{BC23_month==6 | BC23_month==7 | BC23_month==8, i+1});

    % Autumn
    Seasonal22(4, i) = mean(BC22{BC22_month==9 | BC22_month==10 | BC22_month==11, i+1});
    Seasonal23(4, i) = mean(BC23{BC23_month==9 | BC23_month==10 | BC23_month==11, i+1});
end

% Step 4: Display as table
Seasonal22_table = array2table(Seasonal22, 'VariableNames', districts);
Seasonal23_table = array2table(Seasonal23, 'VariableNames', districts);

% Add season names
Seasonal22_table.Season = {'Winter','Spring','Summer','Autumn'}';
Seasonal23_table.Season = {'Winter','Spring','Summer','Autumn'}';

disp('Seasonal Aggregates 2022:')
disp(Seasonal22_table)
disp('Seasonal Aggregates 2023:')
disp(Seasonal23_table)

%% ===== Seasonal Graph =====

x = 1:4;
seasons = {'Winter','Spring','Summer','Autumn'};

% Plot 2022
figure
plot(x, Seasonal22)
title('Seasonal BC Concentration 2022')
xlabel('Season')
ylabel('BC Concentration (µg/m³)')
xticks(1:4)
xticklabels(seasons)
legend(districts, 'Location', 'bestoutside', 'FontSize', 6)
grid on

% Plot 2023
figure
plot(x, Seasonal23)
title('Seasonal BC Concentration 2023')
xlabel('Season')
ylabel('BC Concentration (µg/m³)')
xticks(1:4)
xticklabels(seasons)
legend(districts, 'Location', 'bestoutside', 'FontSize', 6)
grid on

%% ===== Annual Aggregates =====

% Step 1: Calculate mean of entire year for each district
Annual22 = zeros(1, 20);
Annual23 = zeros(1, 20);

for i = 1:20
    Annual22(1, i) = mean(BC22{:, i+1});
    Annual23(1, i) = mean(BC23{:, i+1});
end

% Step 2: Display as table
Annual22_table = array2table(Annual22, 'VariableNames', districts);
Annual23_table = array2table(Annual23, 'VariableNames', districts);

% Add year column
Annual22_table.Year = 2022;
Annual23_table.Year = 2023;

disp('Annual Aggregates 2022:')
disp(Annual22_table)
disp('Annual Aggregates 2023:')
disp(Annual23_table)

%% ===== Annual Graph =====

x = 1:20;

% Plot both years together for comparison
figure
bar(x, [Annual22; Annual23]')
title('Annual BC Concentration 2022 vs 2023')
xlabel('Districts')
ylabel('BC Concentration (µg/m³)')
xticks(1:20)
xticklabels(districts)
xtickangle(45)
legend('2022', '2023', 'Location', 'bestoutside')
grid on

%% ===== Combined Monthly Time Series 2022 & 2023 =====

% Combine both years monthly data into one continuous series
Monthly_combined = [Monthly22; Monthly23];

% Create continuous x axis (1 to 24 months)
x = 1:24;

figure
plot(x, Monthly_combined)
title('Monthly BC Concentration 2022-2023')
xlabel('Month')
ylabel('BC Concentration (µg/m³)')
legend(districts, 'Location', 'bestoutside', 'FontSize', 6)
grid on

% Add month labels on x axis
xticks(1:24)
xticklabels({'Jan 22','Feb 22','Mar 22','Apr 22','May 22','Jun 22','Jul 22','Aug 22','Sep 22','Oct 22','Nov 22','Dec 22',...
    'Jan 23','Feb 23','Mar 23','Apr 23','May 23','Jun 23','Jul 23','Aug 23','Sep 23','Oct 23','Nov 23','Dec 23'})
xtickangle(45)
grid on

%% ===== Combined Seasonal Time Series 2022 & 2023 =====

% Combine both years seasonal data into one continuous series
Seasonal_combined = [Seasonal22; Seasonal23];

% Create continuous x axis (1 to 8 seasons)
x = 1:8;

figure
plot(x, Seasonal_combined)
title('Seasonal BC Concentration 2022-2023')
xlabel('Season')
ylabel('BC Concentration (µg/m³)')
legend(districts, 'Location', 'bestoutside', 'FontSize', 6)
grid on

% Add season labels on x axis
xticks(1:8)
xticklabels({'Winter 22','Spring 22','Summer 22','Autumn 22',...
    'Winter 23','Spring 23','Summer 23','Autumn 23'})
xtickangle(45)
grid on
