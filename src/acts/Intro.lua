local sounds = require("src.sounds")
local fonts = require("src.fonts")

---@class Intro : Act
local act = {}

local sequence = {
    "T                        ",
    "T       I                ",
    "T       I       M        ",
    "T       I       M       E"
}

function act:load(width, height)
    self.width = width
    self.height = height
    self.timer = 0
    self.secondsPassed = 0

    self.title = love.graphics.newText(fonts.introTitle, nil)
    self.bgColor = {0, 0, 0, 1}
    self.titleColor = {1, 1, 1, 1}
end

function act:update(dt)
    self.timer = self.timer + dt

    if self.secondsPassed == 5 then
        self.bgColor = {1, 1, 1, 1}
        self.titleColor = {0, 0, 0, 1}
    elseif self.secondsPassed >= 6 and self.secondsPassed < 8 then
        local fadeProgress = (self.timer - 6) / 2 -- (currentTime - startTime) / duration
        self.titleColor[4] = 1 - fadeProgress
    elseif self.secondsPassed == 8 then
        self.titleColor[4] = 0

        -- move to the next 2nd act
        require("src.Act"):load("Spawn", self.width, self.height)
    end
end

function act:executeEachSeconds(secondsPassed)
    love.audio.play(sounds.clockTick)
    self.secondsPassed = secondsPassed

    if self.secondsPassed <= #sequence then
        self.title:setf(sequence[self.secondsPassed], self.width, "center")
    end
end

function act:draw()
    love.graphics.clear(self.bgColor)

    love.graphics.setColor(self.titleColor)
    love.graphics.draw(self.title, 0, self.height / 2 - fonts.introTitle:getHeight() / 2)

    love.graphics.setColor(1, 1, 1)
end

function act:resize(w, h)
end

return act