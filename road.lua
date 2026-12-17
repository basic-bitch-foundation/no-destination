local road = {}
local points 

local lines = {}

local colour = {88/255,122/255,24/255}




function road.update(cam_x)
    if love.mouse.isDown(1) then 
        if not points then
            points = {}
            table.insert(lines,points)
        end




        local x,y = love.mouse.getPosition()
        table.insert(points,x+cam_x)
        table.insert(points,y)

    else
        points = nil
    end


    

       

end


function road.draw()
    love.graphics.setColor(colour)
    love.graphics.setLineWidth(6)
    





    for i, line in ipairs(lines) do
        if #line >= 4 then
            love.graphics.line(line)
        end
    end





    love.graphics.setColor(1,1,1)
    love.graphics.setLineWidth(1)








end









return road


        