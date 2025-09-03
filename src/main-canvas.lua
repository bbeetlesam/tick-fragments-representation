local Canvas = require("src.Canvas")
local Act = require("src.Act")

local mainCanvas = {
    -- main game's resolution
    width = 1600,
    height = 720
}

function mainCanvas:fitToScreen()
    local canvasW, canvasH = self.canvas:getSize("main")
    local windowW, windowH = love.graphics.getDimensions()

    self.scale = math.min(windowW / canvasW, windowH / canvasH)

    self.offsetX = (windowW / self.scale - canvasW) / 2
    self.offsetY = (windowH / self.scale - canvasH) / 2

    self.canvas:scale("main", self.scale, self.scale)
    self.canvas:translate("main", self.offsetX, self.offsetY)
end

function mainCanvas:load()
    self.canvas = Canvas:new()
    self.canvas:addNew("main", self.width, self.height, {})

    self:fitToScreen()
    Act:load("Intro", self.width, self.height)

    self.globalTimer = 0
    self.secondsPassed = 0
end

function mainCanvas:update(dt)
    self.globalTimer = self.globalTimer + dt
    local newSecond = math.floor(self.globalTimer)
    if newSecond > self.secondsPassed then
        self.secondsPassed = newSecond
        Act:executeEachSeconds(self.secondsPassed)
    end

    Act:update(dt, self.globalTimer)

    -- print(self.globalTimer, self.secondsPassed)
end

function mainCanvas:draw()
    love.graphics.clear(0, 0, 0)
    self.canvas:drawTo("main", function ()
        Act:draw()

        -- love.graphics.setFont(love.graphics.newFont(40))
        -- love.graphics.setColor(1, 0, 0)
        -- love.graphics.print(self.secondsPassed, 0, 0)
    end)

    self.canvas:drawAll({"main"})
end

function mainCanvas:resize(w, h)
    self:fitToScreen()
    Act:resize(w, h)
end

function mainCanvas:mousepressed(x, y, button, _, presses)
    local scaledX, scaledY = self:getMousePos(x, y)
    Act:mousepressed(scaledX, scaledY, button, _, presses)
end

function mainCanvas:keypressed(key, isrepeat)
    Act:keypressed(key, isrepeat)
end

-- for external uses
function mainCanvas:getMainCanvas()
    return self.canvas
end

function mainCanvas:getMousePos(x, y)
    local mx, my = x or love.mouse.getX(), y or love.mouse.getY()
    local scaledX = (mx / self.scale) - self.offsetX
    local scaledY = (my / self.scale) - self.offsetY
    return scaledX, scaledY
end

return mainCanvas