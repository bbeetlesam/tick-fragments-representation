local Canvas = require("src.Canvas")
local sounds = require("src.sounds")
local fonts = require("src.fonts")

---@class Spawn : Act
local act = {}

function act:load(width, height)
    self.width = width
    self.height = height
    self.timer = 0
    self.globalTime = 0
    self.secondsPassed = 0

    self.text = love.graphics.newText(fonts.subtitle, nil)
    self.text:setf("You have spawned.", self.width, "center")
    self.textPosY = self.height * 15 / 16

    -- click hit mechanism
    self.clickCount = 0
    self.tolerance = 0.2 -- tolerance window (seconds)
    self.hitThisBeat = false
    self.lastBeatTime = nil
    self.lastHitBeat = -1

    self.countText = love.graphics.newText(fonts.subtitle, nil)
    self.bgColor = {1, 1, 1, 1}
    self.textColor = {0, 0, 0, 1}
end

function act:update(dt, globalTime)
    self.timer = self.timer + dt
    self.globalTime = globalTime

    self.countText:setf("Count: " .. self.clickCount, self.width, "center")
end

function act:executeEachSeconds(secondsPassed)
    love.audio.play(sounds.clockTick)
    self.secondsPassed = self.secondsPassed + 1
    self.lastBeatTime = self.globalTime
    self.hitThisBeat = false
end

function act:draw()
    love.graphics.clear(self.bgColor)

    love.graphics.setColor(self.textColor)
    love.graphics.draw(self.countText, 0, self.height / 2 - fonts.subtitle:getHeight() / 2)

    -- Draw the main message
    love.graphics.setColor(self.textColor)
    love.graphics.draw(self.text, 0, self.textPosY - fonts.subtitle:getHeight() / 2)

    love.graphics.setColor(1, 1, 1)
end

function act:keypressed(key, isrepeat)
    if key == 'return' and not isrepeat and self.lastBeatTime then
        local diff = math.abs(self.globalTime - self.lastBeatTime)
        if diff <= self.tolerance then
            -- anti-spam: hanya 1x per beat (detik)
            if self.lastHitBeat ~= self.secondsPassed then
                self.clickCount = self.clickCount + 1
                self.hitThisBeat = true
                self.lastHitBeat = self.secondsPassed
            end
        end
    end
end

function act:mousepressed(x, y, button, _, presses)
end

function act:resize(w, h)
end

return act