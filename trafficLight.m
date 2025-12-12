function tl = trafficLight(greenTime, yellowTime)

tl.state = 1; 
tl.tleft = greenTime;
tl.greenTime = greenTime; tl.yellowTime = yellowTime;
tl.update = @(dt) updateLight(tl, dt);

    function obj = updateLight(obj, dt)
        obj.tleft = obj.tleft - dt;
        if obj.tleft <= 0
            switch obj.state
                case 1 
                    obj.state = 2; obj.tleft = obj.yellowTime;
                case 2 
                    obj.state = 3; obj.tleft = obj.greenTime;
                case 3
                    obj.state = 4; obj.tleft = obj.yellowTime;
                case 4 
                    obj.state = 1; obj.tleft = obj.greenTime;
            end
        end
    end
end