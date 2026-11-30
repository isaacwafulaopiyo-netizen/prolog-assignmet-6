% AGRIPREDICT
% Weather-Based Maize Planting Decision Support System

% Supported locations
location(busia).
location(busia_town).
location(bumala).
location(funyula).
location(port_victoria).
location(teso).
location(matayos).
location(nambale).

% Sample weather forecasts
forecast(busia, day1, 8, 19, 29).
forecast(busia, day2, 6, 19, 30).
forecast(busia, day3, 0, 20, 32).
forecast(busia, day4, 4, 19, 30).
forecast(busia, day5, 7, 18, 29).
forecast(busia, day6, 3, 19, 31).
forecast(busia, day7, 5, 20, 30).

% Historical rainfall data (sample values)
historical_rainfall(busia, march, 120).
historical_rainfall(busia, april, 180).
historical_rainfall(busia, may, 160).
historical_rainfall(busia, june, 90).
historical_rainfall(busia, october, 140).
historical_rainfall(busia, november, 170).

% Weather classification
wet_day(Rainfall) :-
    Rainfall >= 5.

dry_day(Rainfall) :-
    Rainfall < 1.

% Extract weather data
rainfall_values(Location, RainfallList) :-
    findall(Rain,
            forecast(Location, _, Rain, _, _),
            RainfallList).

minimum_temperatures(Location, TemperatureList) :-
    findall(MinTemp,
            forecast(Location, _, _, MinTemp, _),
            TemperatureList).

maximum_temperatures(Location, TemperatureList) :-
    findall(MaxTemp,
            forecast(Location, _, _, _, MaxTemp),
            TemperatureList).

% Calculate rainfall statistics
total_rainfall(Location, Total) :-
    rainfall_values(Location, RainfallList),
    sum_list(RainfallList, Total).

wet_days_count(Location, Count) :-
    rainfall_values(Location, RainfallList),
    include(wet_day, RainfallList, WetDays),
    length(WetDays, Count).

dry_days_count(Location, Count) :-
    rainfall_values(Location, RainfallList),
    include(dry_day, RainfallList, DryDays),
    length(DryDays, Count).

% Calculate average temperatures
average_minimum_temperature(Location, Average) :-
    minimum_temperatures(Location, Temperatures),
    sum_list(Temperatures, Total),
    length(Temperatures, Count),
    Average is Total / Count.

average_maximum_temperature(Location, Average) :-
    maximum_temperatures(Location, Temperatures),
    sum_list(Temperatures, Total),
    length(Temperatures, Count),
    Average is Total / Count.

% Calculate the longest consecutive dry spell
dry_prefix([], 0).

dry_prefix([Rain|Rest], Count) :-
    Rain < 1,
    dry_prefix(Rest, Remaining),
    Count is Remaining + 1.

dry_prefix([Rain|_], 0) :-
    Rain >= 1.

longest_dry_spell([], 0).

longest_dry_spell([Rain|Rest], Longest) :-
    longest_dry_spell(Rest, RemainingLongest),
    ( Rain < 1 ->
        dry_prefix([Rain|Rest], Current)
    ;
        Current = 0
    ),
    ( Current > RemainingLongest ->
        Longest = Current
    ;
        Longest = RemainingLongest
    ).

location_dry_spell(Location, Longest) :-
    rainfall_values(Location, RainfallList),
    longest_dry_spell(RainfallList, Longest).

% Analyze weather conditions
weather_summary(Location, TotalRain, WetDays, DrySpell, AvgMaxTemp) :-
    total_rainfall(Location, TotalRain),
    wet_days_count(Location, WetDays),
    location_dry_spell(Location, DrySpell),
    average_maximum_temperature(Location, AvgMaxTemp).

% Planting recommendations
planting_recommendation(Location, Recommendation) :-
    weather_summary(Location, Rain, WetDays, DrySpell, AvgMaxTemp),
    ( Rain >= 25,
      WetDays >= 4,
      DrySpell =< 2,
      AvgMaxTemp =< 33 ->
        Recommendation = favourable
    ;
      Rain >= 10,
      WetDays >= 2,
      DrySpell =< 4,
      AvgMaxTemp =< 35 ->
        Recommendation = caution
    ;
        Recommendation = unfavourable
    ).

% Recommendation messages
recommendation_message(favourable,
    'Conditions appear suitable for planting. Monitor forecasts regularly.').

recommendation_message(caution,
    'Conditions are uncertain. Monitor rainfall before planting.').

recommendation_message(unfavourable,
    'Conditions are unfavourable. Consider delaying planting.').

% Historical rainfall information
historical_rainfall_information(Location, Month, Rainfall) :-
    historical_rainfall(Location, Month, Rainfall).

% Generate AGRIPREDICT report
agripredict_report(Location) :-
    weather_summary(Location, Rain, WetDays, DrySpell, AvgMaxTemp),
    average_minimum_temperature(Location, AvgMinTemp),
    dry_days_count(Location, DryDays),
    planting_recommendation(Location, Recommendation),
    recommendation_message(Recommendation, Message),

    format('~n===== AGRIPREDICT REPORT =====~n'),
    format('Location: ~w~n', [Location]),
    format('Total rainfall: ~w mm~n', [Rain]),
    format('Wet days: ~w~n', [WetDays]),
    format('Dry days: ~w~n', [DryDays]),
    format('Longest dry spell: ~w days~n', [DrySpell]),
    format('Average minimum temperature: ~2f C~n', [AvgMinTemp]),
    format('Average maximum temperature: ~2f C~n', [AvgMaxTemp]),
    format('Recommendation: ~w~n', [Recommendation]),
    format('Advice: ~w~n', [Message]),
    format('=============================~n').

% Display weather summary
weather_summary(Location) :-
    agripredict_report(Location).