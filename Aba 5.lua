-- ABA FARM - Godzilla Hub
return function(ContentContainer)
    
    local function createSpacer(height, parent)
        local spacer = Instance.new("Frame")
        spacer.Size = UDim2.new(1, 0, 0, height)
        spacer.BackgroundTransparency = 1
        spacer.Parent = parent
        return spacer
    end
    
    local function createBigButton(text, callback, parent)
        local button = Instance.new("TextButton")
        button.Size = UDim2.new(1, -20, 0, 50)
        button.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
        button.BorderSizePixel = 0
        button.Parent = parent
        
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, 8)
        corner.Parent = button
        
        local label = Instance.new("TextLabel")
        label.Size = UDim2.new(0.9, 0, 1, 0)
        label.Position = UDim2.new(0, 15, 0, 0)
        label.BackgroundTransparency = 1
        label.Text = text
        label.TextColor3 = Color3.fromRGB(255, 255, 255)
        label.Font = Enum.Font.GothamBold
        label.TextSize = 18
        label.TextXAlignment = Enum.TextXAlignment.Left
        label.Parent = button
        
        local arrow = Instance.new("TextLabel")
        arrow.Size = UDim2.new(0.1, -15, 1, 0)
        arrow.Position = UDim2.new(0.9, 0, 0, 0)
        arrow.BackgroundTransparency = 1
        arrow.Text = "➜"
        arrow.TextColor3 = Color3.fromRGB(255, 255, 255)
        arrow.Font = Enum.Font.GothamBold
        arrow.TextSize = 24
        arrow.TextXAlignment = Enum.TextXAlignment.Right
        arrow.Parent = button
        
        local clickButton = Instance.new("TextButton")
        clickButton.Size = UDim2.new(1, 0, 1, 0)
        clickButton.BackgroundTransparency = 1
        clickButton.Text = ""
        clickButton.Parent = button
        
        clickButton.MouseButton1Click:Connect(callback)
        
        clickButton.MouseEnter:Connect(function()
            button.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
        end)
        
        clickButton.MouseLeave:Connect(function()
            button.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
        end)
        
        return button
    end
    
    -- Auto Farm de Báu
    createBigButton("Auto Farm de báu", function()
        local success, err = pcall(function()
            loadstring(game:HttpGet("https://raw.githubusercontent.com/bielbiasoli41-gif/Chest/refs/heads/main/Chest.lua"))()
        end)
        
        if success then
            game.StarterGui:SetCore("SendNotification", {
                Title = "Godzilla Hub",
                Text = "Auto Farm de Báu iniciado!",
                Duration = 3
            })
        else
            game.StarterGui:SetCore("SendNotification", {
                Title = "Godzilla Hub",
                Text = "Erro ao carregar Auto Farm de Báu!",
                Duration = 3
            })
        end
    end, ContentContainer)
    
    createSpacer(15, ContentContainer)
    
    -- Auto Farm de Banco
    createBigButton("Auto Farm de Banco", function()
        local success, err = pcall(function()
            loadstring(game:HttpGet("https://raw.githubusercontent.com/bielbiasoli41-gif/Banco/refs/heads/main/Banco.lua"))()
        end)
        
        if success then
            game.StarterGui:SetCore("SendNotification", {
                Title = "Godzilla Hub",
                Text = "Auto Farm de Banco iniciado!",
                Duration = 3
            })
        else
            game.StarterGui:SetCore("SendNotification", {
                Title = "Godzilla Hub",
                Text = "Erro ao carregar Auto Farm de Banco!",
                Duration = 3
            })
        end
    end, ContentContainer)
    
    print("Aba Farm carregada!")
end
