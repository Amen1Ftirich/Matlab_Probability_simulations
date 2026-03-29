points = 10000;
inside = 0;

for i = 1:points
    x = rand;
    y = rand;
    
    if x^2 + y^2 <= 1
        inside = inside + 1;
    end
end

pi_estimate = 4 * inside / points;

fprintf('Estimated value of pi = %.4f\n', pi_estimate);