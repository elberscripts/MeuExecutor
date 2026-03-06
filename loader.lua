-- SEU EXECUTOR PRIVADO (100% FUNCIONANDO - 2025)

local executor = Instance.new("ScreenGui")
executor.Name = "ExecutorPrivado"
executor.ResetOnSpawn = false
executor.Parent = game:GetService("CoreGui")

-- Fundo escuro
local bg = Instance.new("Frame")
bg.Size = UDim2.new(1,0,1,0)
bg.BackgroundColor3 = Color3.fromRGB(0,0,0)
bg.BackgroundTransparency = 0.3
bg.BorderSizePixel = 0
bg.Visible = false
bg.Parent = executor

-- Janela principal
local main = Instance.new("Frame")
main.Size = UDim2.new(0,400,0,500)
main.Position = UDim2.new(0.5,-200,0.5,-250)
main.BackgroundColor3 = Color3.fromRGB(20,20,30)
main.BorderSizePixel = 0
main.Visible = false
main.Parent = executor

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0,15)
corner.Parent = main

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(100,100,255)
stroke.Thickness = 2
stroke.Parent = main

-- Título
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,50)
title.BackgroundTransparency = 1
title.Text = "⚡ MEU EXECUTOR PRIVADO"
title.TextColor3 = Color3.fromRGB(100,200,255)
title.TextSize = 20
title.Font = Enum.Font.GothamBold
title.Parent = main

-- Botão fechar
local close = Instance.new("TextButton")
close.Size = UDim2.new(0,40,0,40)
close.Position = UDim2.new(1,-50,0,5)
close.BackgroundTransparency = 1
close.Text = "×"
close.TextColor3 = Color3.fromRGB(255,100,100)
close.TextSize = 35
close.Parent = main

-- Caixa de texto (editor)
local box = Instance.new("TextBox")
box.Size = UDim2.new(1,-30,1,-130)
box.Position = UDim2.new(0,15,0,60)
box.BackgroundColor3 = Color3.fromRGB(15,15,25)
box.TextColor3 = Color3.fromRGB(0,255,150)
box.PlaceholderText = "-- Cole seu script aqui (SEM KEY!)"
box.Text = ""
box.MultiLine = true
box.TextWrapped = true
box.Font = Enum.Font.Code
box.TextSize = 14
box.ClearTextOnFocus = false
box.TextXAlignment = Enum.TextXAlignment.Left
box.TextYAlignment = Enum.TextYAlignment.Top
box.Parent = main

local boxcorner = Instance.new("UICorner")
boxcorner.CornerRadius = UDim.new(0,10)
boxcorner.Parent = box

-- Botão Executar
local exec = Instance.new("TextButton")
exec.Size = UDim2.new(0,180,0,55)
exec.Position = UDim2.new(0,15,1,-70)
exec.BackgroundColor3 = Color3.fromRGB(0,200,0)
exec.Text = "EXECUTAR"
exec.TextColor3 = Color3.new(1,1,1)
exec.TextSize = 16
exec.Font = Enum.Font.GothamBold
exec.Parent = main

local execcorner = Instance.new("UICorner")
execcorner.CornerRadius = UDim.new(0,10)
execcorner.Parent = exec

-- Botão Limpar
local clear = Instance.new("TextButton")
clear.Size = UDim2.new(0,180,0,55)
clear.Position = UDim2.new(1,-195,1,-70)
clear.BackgroundColor3 = Color3.fromRGB(200,100,0)
clear.Text = "LIMPAR"
clear.TextColor3 = Color3.new(1,1,1)
clear.TextSize = 16
clear.Font = Enum.Font.GothamBold
clear.Parent = main

local clearcorner = Instance.new("UICorner")
clearcorner.CornerRadius = UDim.new(0,10)
clearcorner.Parent = clear

-- Botão flutuante (para abrir)
local float = Instance.new("TextButton")
float.Size = UDim2.new(0,70,0,70)
float.Position = UDim2.new(0,20,0.5,-35)
float.BackgroundColor3 = Color3.fromRGB(100,100,255)
float.Text = "⚡"
float.TextSize = 40
float.Parent = executor

local floatcorner = Instance.new("UICorner")
floatcorner.CornerRadius = UDim.new(1,0)
floatcorner.Parent = float

-- Funções
float.MouseButton1Click:Connect(function()
    bg.Visible = not bg.Visible
    main.Visible = not main.Visible
end)

close.MouseButton1Click:Connect(function()
    bg.Visible = false
    main.Visible = false
end)

exec.MouseButton1Click:Connect(function()
    if box.Text ~= "" then
        local success, err = pcall(function()
            loadstring(box.Text)()
        end)
        
        if success then
            game.StarterGui:SetCore("SendNotification",{
                Title = "✅ Executado!";
                Text = "Script rodou com sucesso!";
                Duration = 3
            })
        else
            game.StarterGui:SetCore("SendNotification",{
                Title = "❌ Erro";
                Text = "Falha: " .. tostring(err);
                Duration = 5
            })
        end
    end
end)

clear.MouseButton1Click:Connect(function()
    box.Text = ""
    game.StarterGui:SetCore("SendNotification",{
        Title = "🗑 Limpo!";
        Text = "Editor foi limpo";
        Duration = 2
    })
end)

-- Arrastar janela
local dragging = false
local dragStart, startPos

title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
    end
end)

title.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

title.InputEnded:Connect(function()
    dragging = false
end)

-- Notificação inicial
game.StarterGui:SetCore("SendNotification",{
    Title = "⚡ EXECUTOR CARREGADO!";
    Text = "Toque no botão azul para abrir! (SEM KEY PRA SEMPRE)";
    Duration = 10
})
