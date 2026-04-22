local size = 10
love.graphics.setColor(1,1,1)
for x = 0, ww/size, 2 do
    for y = 0, wh/size do
        love.graphics.rectangle("fill", x*size+math.fmod(y,2)*size, y*size,size, size)
    end
end

return "checkered"