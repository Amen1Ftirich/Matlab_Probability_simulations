function probs = BirthdayParadoxSimulation()
    group_sizes = [7, 10, 20, 100];
    trials = 5;
    probs = zeros(size(group_sizes));

    monthCounts = zeros(1,12);
    weekdayCounts = zeros(1,7);
    monthWeekdayCounts = zeros(12,7);

    for i = 1:length(group_sizes)
        n = group_sizes(i);
        shared_count = 0;

        for t = 1:trials
            monthDay = zeros(n,2);

            for j = 1:n
                year = randi([2000,2024]);
                month = randi(12);

                if month == 2
                    if mod(year,4) == 0 && (mod(year,100) ~= 0 || mod(year,400) == 0)
                        day = randi(29);
                    else
                        day = randi(28);
                    end
                elseif any(month == [4 6 9 11])
                    day = randi(30);
                else
                    day = randi(31);
                end

                d = datetime(year,month,day);
                w = weekday(d);

                monthDay(j,:) = [month day];

                monthCounts(month) = monthCounts(month) + 1;
                weekdayCounts(w) = weekdayCounts(w) + 1;
                monthWeekdayCounts(month,w) = monthWeekdayCounts(month,w) + 1;
            end

            if size(unique(monthDay,'rows'),1) < n
                shared_count = shared_count + 1;
            end
        end

        probs(i) = shared_count / trials;
        fprintf('Group size %d -> Estimated probability = %.3f\n', n, probs(i));
    end

    monthProb = monthCounts / sum(monthCounts);
    weekdayProb = weekdayCounts / sum(weekdayCounts);
    weekdayGivenMonth = monthWeekdayCounts ./ sum(monthWeekdayCounts,2);

    disp('Probability of each birth month:')
    disp(monthProb)

    disp('Probability of each weekday:')
    disp(weekdayProb)

    disp('Conditional probability of weekday given month:')
    disp(weekdayGivenMonth)
end