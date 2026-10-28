Slider = {}
Slider.__index = Slider

function Slider:new(target, property, min, max, x, y)
    local slider = setmetatable({}, Slider)

    slider.knobW = 15
    slider.knobH = 15
    slider.sliderX = x
    slider.sliderY = y
    slider.sliderW = 150
    slider.sliderH = 5

    slider.target = target
    slider.property = property
    slider.min = min
    slider.max = max

    slider.isDragging = false
    slider.sliderValue = (target[property] - min) / (max - min)

    return slider
end

function Slider:update(dt)

    self:test()
    if self.isDragging then
        self.target[self.property] = self.min + self.sliderValue * (self.max - self.min)
    end
    

end

function Slider:clicked()
    if self:mouseIsInBounds() then 
        return love.mouse.isDown(1)
    end
end


function Slider:mouseIsInBounds()
    local knobX = self.sliderX + (self.sliderValue * self.sliderW)
    local knobY = self.sliderY

    local mx, my = love.mouse.getPosition()

    return (
        mx >= knobX - self.knobW / 2
        and
        mx <= knobX + self.knobW / 2
        and
        my >= knobY - self.knobH / 2
        and
        my <= knobY + self.knobH / 2
    )
end

function Slider:draw()
    -- slider track
    love.graphics.setColor(
        0.3,
        0.3,
        0.3
    )
    love.graphics.rectangle(
        "fill", 
        self.sliderX, 
        self.sliderY - self.sliderH / 2, 
        self.sliderW, self.sliderH, 4
    )

    -- progress bar
    love.graphics.setColor(
        0.2,
        0.6, 
        1.0
    ) --blue
    love.graphics.rectangle(
        "fill",
        self.sliderX, 
        self.sliderY - self.sliderH / 2, 
        self.sliderValue * self.sliderW, 
        self.sliderH, 
        4
    )


    -- 3. Draw Handle / Knob
    local knobX = self.sliderX + (self.sliderValue * self.sliderW)

    if self:clicked() then
        love.graphics.setColor(0.8, 0.9, 1.0) 
    else
        love.graphics.setColor(1, 1, 1) -- white
    end

    love.graphics.rectangle("fill", knobX - self.knobW / 2, self.sliderY - self.knobH / 2, self.knobW,self.knobH)

    love.graphics.setColor(1, 1, 1)
    love.graphics.print(string.format("" .. self.property .. ": %.2f", self.sliderValue), self.sliderX, self.sliderY - 40)
end


function Slider:test()
    local mx, my = love.mouse.getPosition()

    if love.mouse.isDown(1) then
        if self:mouseIsInBounds() then
            self.isDragging = true
        end
        if self.isDragging then
            local relativeX = math.max(0, math.min(mx - self.sliderX, self.sliderW))
            self.sliderValue = relativeX / self.sliderW
        end

    else
        self.isDragging = false
    end
end
    -- love.graphics.setColor(0,1,0,0.8)

    -- love.graphics.rectangle(self.working, self.origX, self.origY, self.knobW, self.knobH)

    -- love.graphics.setColor(1,1,1)

    -- love.graphics.print(self.working)
    -- love.graphics.print(tostring(self:mouseIsInBounds()))
    -- love.graphics.print("mx: " .. tostring(love.mouse.getPosition(mouseX)))
    -- love.graphics.print("mx: " .. tostring(love.mouse.getPosition(mouseY)))
