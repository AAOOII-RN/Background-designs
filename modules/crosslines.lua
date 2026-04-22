local size = 6
love.graphics.setColor(1,1,1, 0.75)
for x = 0, ww/size, 2 do
    love.graphics.rectangle("fill", x*size, 0, size, wh)
end
love.graphics.setColor(1,1,1, 0.75)
for y = 0, wh/size, 2 do
    love.graphics.rectangle("fill", 0, y*size, ww, size)
end

return "crosslines"