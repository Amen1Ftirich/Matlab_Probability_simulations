function probs = birthday_paradox_sim()
    group_sizes = [7, 10, 20, 100];
    trials = 5;
    probs = zeros(size(group_sizes));
    
    for i = 1:length(group_sizes)
        n = group_sizes(i);
        shared_count = 0;
        
        for t = 1:trials
            birthdays = randi(365, 1, n);
            
            if length(unique(birthdays)) < n
                shared_count = shared_count + 1;
            end
        end
        
        probs(i) = shared_count / trials;
        fprintf('Group size %d -> Estimated probability = %.2f\n', n, probs(i));
    end
end