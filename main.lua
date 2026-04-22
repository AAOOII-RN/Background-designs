-- 🎮 LÖVE2D Tools Bridge (for development tools) 🛠️
if os.getenv("LOVE2D_TOOLS") then pcall(require, "_love2d_tools_bridge") end

-- 🚀 Load function: Sets up the game when it starts! 🎨
-- - Gets window dimensions
-- - Creates and sets up a canvas for drawing
-- - Loads the crosslines background pattern module
-- - Initializes success status
function love.load()
    ww, wh = love.graphics.getWidth()*1, love.graphics.getHeight()*1
    canvas = love.graphics.newCanvas(ww, wh)
    love.graphics.setCanvas(canvas)
    love.graphics.clear()
    love.graphics.setBlendMode("alpha")
    name = require("modules.crosslines")
    love.graphics.setCanvas()
    success = ""
end

-- 🖱️ Mouse pressed function: Saves a screenshot when clicked! 📸
-- - Encodes the canvas to a PNG image
-- - Saves it with a timestamped filename
function love.mousepressed(x, y, button) 
    success = canvas:newImageData():encode("png", name.."_"..tostring(os.time())..".png")
end

-- 🎨 Draw function: Renders everything on screen! 🌟
-- - Draws the background pattern canvas
-- - Shows a colored circle near the mouse to indicate save status (green=success, red=fail)
function love.draw()
    love.graphics.draw(canvas)
    love.graphics.setColor(tostring(success) ~= "" and {0,1,0} or {1,0,0})
    love.graphics.circle("fill", love.mouse.getX()+30, love.mouse.getY()-30, 25)
    love.graphics.setColor(1,1,1)
end
