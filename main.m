function main(simTime, spawnRate, greenTime)
if nargin < 1, simTime = 60; end        
if nargin < 2, spawnRate = 0.5; end     
if nargin < 3, greenTime = 8; end       
yellowTime = 2;                         
dtMax = 0.05;                           
plotMetrics = true;


cars = [];
t = 0;
rng('shuffle');


fig = figure('Name','Traffic Intersection','NumberTitle','off');
axis equal; axis([-60 60 -60 60]); hold on; axis off;
drawIntersection();

tl = trafficLight(greenTime, yellowTime);


queueHistory = [];
throughput = 0;
tic;
lastSpawnCheck = 0;

while t < simTime && ishandle(fig)
    loopStart = tic;
 
    dt = min(dtMax, toc); 
    if dt == 0, dt = dtMax; end
   
    p = spawnRate * dt;
    if rand < p, cars(end+1) = spawnCar('N'); end
    if rand < p, cars(end+1) = spawnCar('S'); end
    if rand < p, cars(end+1) = spawnCar('E'); end
    if rand < p, cars(end+1) = spawnCar('W'); end

    
    tl = tl.update(dt);


    [cars, passed] = updateCars(cars, tl, dt);
    throughput = throughput + passed;


    drawCars(cars);


    queueHistory(end+1) = sum([cars.stopped]);


    t = t + dt;
    pause(0.01);

    dt = toc(loopStart);
end

fprintf('Simulation finished. Throughput: %d vehicles.\n', throughput);
if plotMetrics
    figure; plot(linspace(0, t, length(queueHistory)), queueHistory);
    xlabel('Time (s)'); ylabel('Number of stopped cars'); title('Queue vs Time');
end
end