-- EXECUTOR PRIVADO ETERNO (NUNCA MAIS SOME)

-- Salva que o executor já foi carregado
if not getgenv().ExecutorEterno then
    getgenv().ExecutorEterno = true
    
    -- Cria o botão flutuante
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0,80,0,80)
    btn.Position = UDim2.new(0,20,0.5,-40)
    btn.BackgroundColor3 = Color3.fromRGB(100,0,255)
    btn.Text = "⚡"
    btn.TextSize = 50
    btn.Name = "ExecutorEternoBtn"
    btn.Parent = game:GetService("CoreGui")
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(1,0)
    corner.Parent = btn
    
    -- Função do botão
    btn.MouseButton1Click:Connect(function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/elberscripts/MeuExecutor/main/loader.lua"))()
    end)
    
    -- Notificação
    game.StarterGui:SetCore("SendNotification",{
        Title = "EXECUTOR ETERNO!";
        Text = "Seu executor privado está salvo pra sempre!";
        Duration = 8
    })
end

-- Se já existe, só abre
game.StarterGui:SetCore("SendNotification",{
    Title = "EXECUTOR PRONTO";
    Text = "Toque no botão roxo!";
    Duration = 4
})
