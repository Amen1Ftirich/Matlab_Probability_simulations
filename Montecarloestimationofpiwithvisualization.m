points = 100000;
inside = 0;

parfor i = 1:points
    x = rand;
    y = rand;
    
    if x^2 + y^2 <= 1
        inside = inside + 1;
    end
end

pi_parallel = 4 * inside / points;
fprintf('Parallel Monte Carlo estimate of pi = %.4f\n', pi_parallel);

steps = 100000;
inside_mcmc = 0;

x = rand;
y = rand;
delta = 0.1;

for i = 1:steps
    newx = x + delta * (2*rand - 1);
    newy = y + delta * (2*rand - 1);
    
    if newx >= 0 && newx <= 1 && newy >= 0 && newy <= 1
        x = newx;
        y = newy;
    end
    
    if x^2 + y^2 <= 1
        inside_mcmc = inside_mcmc + 1;
    end
end

pi_mcmc = 4 * inside_mcmc / steps;
fprintf('MCMC estimate of pi = %.4f\n', pi_mcmc);