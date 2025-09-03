local mainCanvas = require("src.main-canvas")

function love.load()
    mainCanvas:load()
end

function love.update(dt)
    mainCanvas:update(dt)
end

function love.draw()
    mainCanvas:draw()
end

function love.keypressed(key, _, isrepeat)
    mainCanvas:keypressed(key, isrepeat)

    if key == "escape" then
        love.event.quit()
    elseif key == "f11" then
        love.window.setFullscreen(not love.window.getFullscreen())
    end
end

function love.mousepressed(x, y, button, istouch, presses)
    mainCanvas:mousepressed(x, y, button, istouch, presses)
end

function love.resize(w, h)
    mainCanvas:resize(w, h)
end