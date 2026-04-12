steps = 1900;
x = zeros(1,steps);
y = zeros(1,steps);

xmin = 0;
xmax = 20;
ymin = 0;
ymax = 20;

obs_xmin = 6;
obs_xmax = 14;
obs_ymin = 8;
obs_ymax = 12;

for i = 2:steps
    direction = randi(4);
    
    newx = x(i-1);
    newy = y(i-1);
    
    if direction == 1
        newx = newx + 1;
    elseif direction == 2
        newx = newx - 1;
    elseif direction == 3
        newy = newy + 1;
    else
        newy = newy - 1;
    end
    
    if newx < xmin || newx > xmax || newy < ymin || newy > ymax
        x(i) = x(i-1);
        y(i) = y(i-1);
    elseif newx >= obs_xmin && newx <= obs_xmax && newy >= obs_ymin && newy <= obs_ymax
        x(i) = x(i-1);
        y(i) = y(i-1);
    else
        x(i) = newx;
        y(i) = newy;
    end
end

plot(x,y,'-o')
xlabel('X Position')
ylabel('Y Position')
title('2D Random Walk with Obstacle')
grid on
axis([xmin xmax ymin ymax])

rectangle('Position',[obs_xmin obs_ymin obs_xmax-obs_xmin obs_ymax-obs_ymin])

text((obs_xmin+obs_xmax)/2, (obs_ymin+obs_ymax)/2, 'CS MAJOR', ...
    'HorizontalAlignment','center','FontSize',12,'FontWeight','bold')