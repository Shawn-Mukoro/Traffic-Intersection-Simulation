function [cars, passed] = updateCars(cars, tl, dt)
passed = 0;
n = length(cars);
for i = n:-1:1
    car = cars(i);
   
    switch car.dir
        case {'N','S'}
            stopLine = 8; 
        otherwise
            stopLine = 8;
    end
   
    leaderIdx = findLeader(cars, i);
    leaderDist = inf;
    if ~isempty(leaderIdx)
        leader = cars(leaderIdx);
        leaderDist = norm(leader.pos - car.pos) - leader.length;
    end

    mustStop = false;
   
    if isRedFor(car.dir, tl.state)
     
        if approachingStopLine(car)
            mustStop = true;
        end
    end
    if leaderDist < 10 
        mustStop = true;
    end

    if mustStop
        car.stopped = true;
    else
        car.stopped = false;
        car.pos = car.pos + car.v * car.speed * dt;
    end


    if max(abs(car.pos)) > 70
        cars(i) = []; passed = passed + 1;
    else
        cars(i) = car;
    end
end
end

function idx = findLeader(cars, curIdx)
idx = [];
cur = cars(curIdx);
bestDist = inf;
for j = 1:length(cars)
    if j==curIdx, continue; end
    c = cars(j);
    if c.dir ~= cur.dir, continue; end
 
    rel = c.pos - cur.pos;
    if dot(rel, cur.v) > 0 
        d = norm(rel);
        if d < bestDist
            bestDist = d; idx = j;
        end
    end
end
end

function r = isRedFor(dir, state)

if ismember(dir, {'N','S'})
    r = (state == 3); 
else
    r = (state == 1);
end
end

function r = approachingStopLine(car)

if ismember(car.dir, {'N'})
    r = (car.pos(2) - 0) < 15;
elseif ismember(car.dir, {'S'})
    r = (0 - car.pos(2)) < 15;
elseif ismember(car.dir, {'E'})
    r = (car.pos(1) - 0) < 15;
else
    r = (0 - car.pos(1)) < 15;
end
end