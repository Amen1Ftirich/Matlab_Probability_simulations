steps = 2000;
position = zeros(1, steps);

for i = 2:steps
    step = randi([0,1]);
    
    if step == 0
        position(i) = position(i-1) - 1;
    else
        position(i) = position(i-1) + 1;
    end
end

plot(position)
xlabel('Step Number')
ylabel('Position')
title('Random Walk')
grid on