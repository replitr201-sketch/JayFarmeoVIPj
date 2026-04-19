-- Jay | Farmeo VIP
-- Versión optimizada para Teléfono / Móvil
-- Key: 2083

local keyCorrecta = "2083"

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "JayFarmeoVIP_Mobile"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0.75, 0, 0.45, 0)        -- Tamaño relativo (75% ancho, 45% alto)
Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
Frame.AnchorPoint = Vector2.new(0.5, 0.5)
Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Frame.BorderSizePixel = 0
Frame.Parent = ScreenGui

-- Esquina redondeada (opcional pero se ve mejor en móvil)
local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 12)
UICorner.Parent = Frame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0.25, 0)
Title.BackgroundTransparency = 1
Title.Text = "Jay | Farmeo VIP"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextScaled = true
Title.Font = Enum.Font.GothamBold
Title.Parent = Frame

local TextBox = Instance.new("TextBox")
TextBox.Size = UDim2.new(0.9, 0, 0.25, 0)
TextBox.Position = UDim2.new(0.05, 0, 0.35, 0)
TextBox.PlaceholderText = "Ingresa la key"
TextBox.Text = ""
TextBox.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
TextBox.TextScaled = true
TextBox.Font = Enum.Font.Gotham
TextBox.ClearTextOnFocus = false
TextBox.Parent = Frame

local TextBoxCorner = Instance.new("UICorner")
TextBoxCorner.CornerRadius = UDim.new(0, 8)
TextBoxCorner.Parent = TextBox

local EnterButton = Instance.new("TextButton")
EnterButton.Size = UDim2.new(0.9, 0, 0.25, 0)
EnterButton.Position = UDim2.new(0.05, 0, 0.68, 0)
EnterButton.BackgroundColor3 = Color3.fromRGB(0, 100, 255)
EnterButton.Text = "ENTRAR"
EnterButton.TextColor3 = Color3.fromRGB(255, 255, 255)
EnterButton.TextScaled = true
EnterButton.Font = Enum.Font.GothamBold
EnterButton.Parent = Frame

local ButtonCorner = Instance.new("UICorner")
ButtonCorner.CornerRadius = UDim.new(0, 8)
ButtonCorner.Parent = EnterButton

-- Verificar Key
EnterButton.MouseButton1Click:Connect(function()
    if TextBox.Text == keyCorrecta then
        ScreenGui:Destroy()
        
        print("Jay | Farmeo VIP - Login correcto. Iniciando farmeo VIP en móvil...")
        
        game.StarterGui:SetCore("SendNotification", {
            Title = "Jay | Farmeo VIP";
            Text = "Farmeo VIP activado correctamente (Móvil)";
            Duration = 6;
        })
        
        -- ========================
        -- AUTO FARMEO VIP (aquí puedes agregar tu farm)
        -- ========================
        
        local player = game.Players.LocalPlayer
        
        spawn(function()
            while true do
                task.wait(0.5)
                -- Ejemplo básico de auto collect (adáptalo al juego)
                for _, v in pairs(workspace:GetDescendants()) do
                    if v:IsA("BasePart") or v:IsA("MeshPart") then
                        local nameLower = v.Name:lower()
                        if nameLower:find("coin") or nameLower:find("moneda") or nameLower:find("orb") or nameLower:find("gem") then
                            local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
                            if root and (v.Position - root.Position).Magnitude < 70 then
                                v.CFrame = root.CFrame
                            end
                        end
                    end
                end
            end
        end)
        
    else
        TextBox.Text = ""
        TextBox.PlaceholderText = "Key incorrecta. Inténtalo otra vez"
        task.wait(2)
        TextBox.PlaceholderText = "Ingresa la key"
    end
end)

-- Cerrar con toque prolongado o ESC (funciona en móvil también)
game:GetService("UserInputService").InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.Escape and ScreenGui.Parent then
        ScreenGui:Destroy()
    end
end)
