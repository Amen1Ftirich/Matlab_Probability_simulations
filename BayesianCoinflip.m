coin = rand(100,1) < 0.6;

headsCount = sum(coin == 1);
tailsCount = sum(coin == 0);

alpha = 1;
beta = 1;

alpha_post = alpha + headsCount;
beta_post = beta + tailsCount;

bias_estimate = alpha_post / (alpha_post + beta_post);

if bias_estimate > 0.6 || bias_estimate < 0.4
    decision = 'Biased coin detected';
else
    decision = 'Not enough evidence';
end

bar([headsCount, tailsCount]);
xlabel('Outcome');
ylabel('Count');
title('Coin Toss Results');
set(gca, 'XTickLabel', {'Heads', 'Tails'});

fprintf('Estimated bias (P(heads)) = %.3f\n', bias_estimate);
fprintf('%s\n', decision);