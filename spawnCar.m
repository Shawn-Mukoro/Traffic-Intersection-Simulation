function car = spawnCar(dir)

car.length = 6; car.width = 3;
car.speed = 15; 
car.stopped = false;
car.dir = dir;
switch dir
    case 'N'
        car.pos = [0, 60];
        car.v = [0, -1];
    case 'S'
        car.pos = [0, -60];
        car.v = [0, 1];
    case 'E'
        car.pos = [60, 0];
        car.v = [-1, 0];
    case 'W'
        car.pos = [-60, 0];
        car.v = [1, 0];
end
car.handle = [];
end