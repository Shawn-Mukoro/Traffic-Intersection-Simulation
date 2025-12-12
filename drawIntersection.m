function drawIntersection()

rectangle('Position',[-60,-10,120,20],'FaceColor',[0.8 0.8 0.8],'EdgeColor','none'); 
rectangle('Position',[-10,-60,20,120],'FaceColor',[0.8 0.8 0.8],'EdgeColor','none');

plot([-12 12], [10 10], 'w', 'LineWidth', 2); % north
plot([-12 12], [-10 -10], 'w', 'LineWidth', 2); % south
plot([10 10], [-12 12], 'w', 'LineWidth', 2); % east
plot([-10 -10], [-12 12], 'w', 'LineWidth', 2); % west
end

function drawCars(cars)

for k = 1:length(cars)
    car = cars(k);
    l = car.length; w = car.width;
    x = car.pos(1) - w/2; y = car.pos(2) - l/2;
    if isempty(car.handle) || ~ishandle(car.handle)
        car.handle = rectangle('Position',[x y w l],'Curvature',0.2,'FaceColor',[0 0 0.8]);
        cars(k).handle = car.handle;
    else
        set(car.handle,'Position',[x y w l]);
    end
end
end