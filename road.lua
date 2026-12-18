local road = {}
local points 

local lines = {}

local colour = {88/255,122/255,24/255}
local step = 4




function road.update(world,cam_x)
    if love.mouse.isDown(1) then 
        if not points then
            points = {}
            table.insert(lines,points)
        end




        local x ,y = love.mouse.getPosition()
        x = x + cam_x

        local n = #points
        if n == 0 or (x-points[n-1])^ 2 + (y-points[n])^2 >= step^2 then

            if n>= 2 then 
                local body = love.physics.newBody(world, 0,0,"static")
                local shape = love.physics.newEdgeShape(points[n-1],points[n],x ,  y)
                love.physics.newFixture(body,shape)
            end
            table.insert(points,x)
            table.insert(points,y)
        end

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


        