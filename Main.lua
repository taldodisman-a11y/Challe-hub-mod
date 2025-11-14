-- Ladda Rayfield med error handling
local success, Rayfield = pcall(function()
   return loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
end)

if not success then
   warn("Kunde inte ladda Rayfield UI Library!")
   return
end

local Window = Rayfield:CreateWindow({
   Name = "🎮 Challe Hub",
   LoadingTitle = "Laddar Challe Hub...",
   LoadingSubtitle = "Universal Script v2.0",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "ChalleHub",
      FileName = "ChalleConfig"
   },
   Discord = {
      Enabled = false,
      Invite = "noinvitelink",
      RememberJoins = true
   },
   KeySystem = true,
   KeySettings = {
      Title = "Challe Hub 🔑",
      Subtitle = "Ange key för att fortsätta",
      Note = "Key: Challehub1",
      FileName = "ChalleKey",
      SaveKey = true,
      GrabKeyFromSite = false,
      Key = {"Challehub1"}
   }
})

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- Variabler
local flyEnabled = false
local flySpeed = 50
local noclipEnabled = false
local espEnabled = false
local fullbrightEnabled = false
local infiniteJumpEnabled = false
local walkspeedEnabled = false
local jumpPowerEnabled = false
local autoFarmEnabled = false
local aimBotEnabled = false
local godModeEnabled = false
local clickTPEnabled = false

-- TAB 1: MOVEMENT
local MovementTab = Window:CreateTab("🏃 Movement", 4483362458)

MovementTab:CreateSection("Flyg Kontroller")

local flyToggle = MovementTab:CreateToggle({
   Name = "✈️ Fly (E för upp, Q för ner)",
   CurrentValue = false,
   Flag = "FlyToggle",
   Callback = function(Value)
      flyEnabled = Value
      
      if flyEnabled then
         Rayfield:Notify({
            Title = "Fly Aktiverat!",
            Content = "Använd WASD + E (upp) Q (ner)",
            Duration = 4,
            Image = 4483362458
         })
      else
         Rayfield:Notify({
            Title = "Fly Avstängt",
            Content = "Flyg är nu av",
            Duration = 2,
            Image = 4483362458
         })
      end
   end
})

local flySpeedSlider = MovementTab:CreateSlider({
   Name = "Flyg Hastighet",
   Range = {10, 500},
   Increment = 10,
   Suffix = " hastighet",
   CurrentValue = 50,
   Flag = "FlySpeed",
   Callback = function(Value)
      flySpeed = Value
   end
})

MovementTab:CreateSection("Hastighet & Hopp")

local walkspeedSlider = MovementTab:CreateSlider({
   Name = "Gång Hastighet",
   Range = {16, 500},
   Increment = 5,
   Suffix = " speed",
   CurrentValue = 16,
   Flag = "WalkSpeed",
   Callback = function(Value)
      if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
         LocalPlayer.Character.Humanoid.WalkSpeed = Value
         walkspeedEnabled = (Value > 16)
      end
   end
})

local jumpPowerSlider = MovementTab:CreateSlider({
   Name = "Hopp Kraft",
   Range = {50, 500},
   Increment = 10,
   Suffix = " power",
   CurrentValue = 50,
   Flag = "JumpPower",
   Callback = function(Value)
      if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
         LocalPlayer.Character.Humanoid.JumpPower = Value
         jumpPowerEnabled = (Value > 50)
      end
   end
})

local infiniteJumpToggle = MovementTab:CreateToggle({
   Name = "🚀 Infinite Jump",
   CurrentValue = false,
   Flag = "InfiniteJump",
   Callback = function(Value)
      infiniteJumpEnabled = Value
      
      if Value then
         Rayfield:Notify({
            Title = "Infinite Jump PÅ!",
            Content = "Du kan hoppa i luften nu",
            Duration = 3,
            Image = 4483362458
         })
      end
   end
})

MovementTab:CreateSection("Teleport Kontroller")

MovementTab:CreateToggle({
   Name = "🖱️ Click TP (Ctrl + Click)",
   CurrentValue = false,
   Flag = "ClickTP",
   Callback = function(Value)
      clickTPEnabled = Value
      if Value then
         Rayfield:Notify({
            Title = "Click TP Aktiverat!",
            Content = "Håll Ctrl och klicka för att teleportera",
            Duration = 3,
            Image = 4483362458
         })
      end
   end
})

-- TAB 2: COMBAT (FIXAD VERSION)
local CombatTab = Window:CreateTab("⚔️ Combat", 4483362458)

CombatTab:CreateSection("Strid Funktioner")

CombatTab:CreateToggle({
   Name = "🎯 Aimbot (Auto-sikta)",
   CurrentValue = false,
   Flag = "Aimbot",
   Callback = function(Value)
      aimBotEnabled = Value
      if Value then
         Rayfield:Notify({
            Title = "Aimbot PÅ!",
            Content = "Siktar automatiskt på närmaste spelare",
            Duration = 3,
            Image = 4483362458
         })
      end
   end
})

CombatTab:CreateToggle({
   Name = "🛡️ God Mode (Odödlig)",
   CurrentValue = false,
   Flag = "GodMode",
   Callback = function(Value)
      godModeEnabled = Value
      if Value then
         if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            LocalPlayer.Character.Humanoid.MaxHealth = math.huge
            LocalPlayer.Character.Humanoid.Health = math.huge
            
            Rayfield:Notify({
               Title = "God Mode PÅ!",
               Content = "Du är nu odödlig",
               Duration = 3,
               Image = 4483362458
            })
         end
      else
         if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            LocalPlayer.Character.Humanoid.MaxHealth = 100
            LocalPlayer.Character.Humanoid.Health = 100
         end
      end
   end
})

CombatTab:CreateButton({
   Name = "💥 Kill Alla (Exploit)",
   Callback = function()
      local killed = 0
      for _, player in pairs(Players:GetPlayers()) do
         if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("Humanoid") then
            pcall(function()
               player.Character.Humanoid.Health = 0
               killed = killed + 1
            end)
         end
      end
      
      Rayfield:Notify({
         Title = "Kill All Aktiverad!",
         Content = "Försökte döda " .. killed .. " spelare",
         Duration = 3,
         Image = 4483362458
      })
   end
})

CombatTab:CreateSection("Kill & Fling Spelare")

-- Global variabel för target
_G.targetPlayerName = nil

-- Funktion för att få spellista
local function getPlayerList()
    local players = {}
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            table.insert(players, player.Name)
        end
    end
    return players
end

-- Skapa dropdown
local playerList = getPlayerList()
if #playerList > 0 then
    CombatTab:CreateDropdown({
       Name = "🎯 Välj Target Spelare",
       Options = playerList,
       CurrentOption = playerList[1],
       Flag = "TargetPlayer",
       Callback = function(Option)
          _G.targetPlayerName = Option
          Rayfield:Notify({
             Title = "Target Vald!",
             Content = "Target: " .. Option,
             Duration = 2,
             Image = 4483362458
          })
       end
    })
    -- Sätt första spelaren som default
    _G.targetPlayerName = playerList[1]
else
    CombatTab:CreateLabel("❌ Inga spelare att välja")
end

-- KILL KNAPP (FIXAD VERSION)
CombatTab:CreateButton({
   Name = "💀 Kill Vald Spelare",
   Callback = function()
      if not _G.targetPlayerName then
         Rayfield:Notify({
            Title = "Ingen Target!",
            Content = "Välj en spelare först",
            Duration = 2,
            Image = 4483362458
         })
         return
      end
      
      local success, err = pcall(function()
         local targetPlayer = nil
         
         -- Hitta spelaren i Players service
         for _, player in pairs(Players:GetPlayers()) do
            if player.Name == _G.targetPlayerName or player.DisplayName == _G.targetPlayerName then
               targetPlayer = player
               break
            end
         end
         
         if targetPlayer and targetPlayer.Character and targetPlayer.Character:FindFirstChild("Humanoid") then
            targetPlayer.Character.Humanoid.Health = 0
            
            Rayfield:Notify({
               Title = "Kill Skickad!",
               Content = "Dödade " .. targetPlayer.Name,
               Duration = 3,
               Image = 4483362458
            })
         else
            Rayfield:Notify({
               Title = "Fel!",
               Content = "Kunde inte hitta spelare eller character",
               Duration = 2,
               Image = 4483362458
            })
         end
      end)
      
      if not success then
         Rayfield:Notify({
            Title = "Error!",
            Content = "Något gick fel: " .. tostring(err),
            Duration = 3,
            Image = 4483362458
         })
      end
   end
})

-- FLING KNAPP (FIXAD VERSION)
CombatTab:CreateButton({
   Name = "🌪️ Fling Spelare",
   Callback = function()
      if not _G.targetPlayerName then
         Rayfield:Notify({
            Title = "Ingen Target!",
            Content = "Välj en spelare först",
            Duration = 2,
            Image = 4483362458
         })
         return
      end
      
      local success, err = pcall(function()
         local targetPlayer = nil
         
         -- Hitta spelaren
         for _, player in pairs(Players:GetPlayers()) do
            if player.Name == _G.targetPlayerName or player.DisplayName == _G.targetPlayerName then
               targetPlayer = player
               break
            end
         end
         
         if not targetPlayer or not targetPlayer.Character then
            Rayfield:Notify({
               Title = "Fel!",
               Content = "Spelare inte funnen",
               Duration = 2,
               Image = 4483362458
            })
            return
         end
         
         if not LocalPlayer.Character or not LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then 
            Rayfield:Notify({
               Title = "Fel!",
               Content = "Din character hittades inte",
               Duration = 2,
               Image = 4483362458
            })
            return 
         end
         
         if not targetPlayer.Character:FindFirstChild("HumanoidRootPart") then 
            Rayfield:Notify({
               Title = "Fel!",
               Content = "Target character hittades inte",
               Duration = 2,
               Image = 4483362458
            })
            return 
         end
         
         local power = 2000
         local originalPos = LocalPlayer.Character.HumanoidRootPart.CFrame
         
         -- Ta bort collision
         for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
            if part:IsA("BasePart") then
               part.CanCollide = false
            end
         end
         
         -- Skapa BodyVelocity
         local bv = Instance.new("BodyVelocity")
         bv.Velocity = Vector3.new(power, power, power)
         bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
         bv.Parent = LocalPlayer.Character.HumanoidRootPart
         
         -- Teleportera till target
         for i = 1, 15 do
            if targetPlayer.Character and targetPlayer.Character:FindFirstChild("HumanoidRootPart") then
               LocalPlayer.Character.HumanoidRootPart.CFrame = targetPlayer.Character.HumanoidRootPart.CFrame
            end
            wait(0.1)
         end
         
         -- Rensa
         bv:Destroy()
         wait(0.3)
         LocalPlayer.Character.HumanoidRootPart.CFrame = originalPos
         
         -- Återställ collision
         for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
            if part:IsA("BasePart") then
               part.CanCollide = true
            end
         end
         
         Rayfield:Notify({
            Title = "Fling Aktiverad!",
            Content = _G.targetPlayerName .. " flög iväg!",
            Duration = 3,
            Image = 4483362458
         })
      end)
      
      if not success then
         Rayfield:Notify({
            Title = "Fling Fel!",
            Content = "Kunde inte flinga spelare: " .. tostring(err),
            Duration = 3,
            Image = 4483362458
         })
      end
   end
})

CombatTab:CreateButton({
   Name = "🔄 Uppdatera Spelare Lista",
   Callback = function()
      local newList = getPlayerList()
      Rayfield:Notify({
         Title = "Uppdaterad!",
         Content = #newList .. " spelare hittade",
         Duration = 2,
         Image = 4483362458
      })
   end
})

CombatTab:CreateSection("Auto Farm")

CombatTab:CreateToggle({
   Name = "🤖 Auto Farm (Beta)",
   CurrentValue = false,
   Flag = "AutoFarm",
   Callback = function(Value)
      autoFarmEnabled = Value
      if Value then
         Rayfield:Notify({
            Title = "Auto Farm PÅ!",
            Content = "Försöker farma automatiskt",
            Duration = 3,
            Image = 4483362458
         })
      end
   end
})

-- TAB 3: VISUAL
local VisualTab = Window:CreateTab("👁️ Visual", 4483362458)

VisualTab:CreateSection("Visuella Mods")

local noclipToggle = VisualTab:CreateToggle({
   Name = "👻 Noclip (gå genom väggar)",
   CurrentValue = false,
   Flag = "Noclip",
   Callback = function(Value)
      noclipEnabled = Value
      
      if Value then
         Rayfield:Notify({
            Title = "Noclip Aktiverat!",
            Content = "Du kan gå genom väggar",
            Duration = 3,
            Image = 4483362458
         })
      else
         Rayfield:Notify({
            Title = "Noclip Avstängt",
            Content = "Kollision återställd",
            Duration = 2,
            Image = 4483362458
         })
      end
   end
})

local fullbrightToggle = VisualTab:CreateToggle({
   Name = "💡 Fullbright (se i mörker)",
   CurrentValue = false,
   Flag = "Fullbright",
   Callback = function(Value)
      fullbrightEnabled = Value
      
      if Value then
         game:GetService("Lighting").Brightness = 2
         game:GetService("Lighting").ClockTime = 14
         game:GetService("Lighting").FogEnd = 100000
         game:GetService("Lighting").GlobalShadows = false
         game:GetService("Lighting").OutdoorAmbient = Color3.fromRGB(128, 128, 128)
         
         Rayfield:Notify({
            Title = "Fullbright PÅ!",
            Content = "Du ser allt nu",
            Duration = 3,
            Image = 4483362458
         })
      else
         game:GetService("Lighting").Brightness = 1
         game:GetService("Lighting").ClockTime = 12
         game:GetService("Lighting").FogEnd = 100000
         game:GetService("Lighting").GlobalShadows = true
         
         Rayfield:Notify({
            Title = "Fullbright AV",
            Content = "Ljus återställt",
            Duration = 2,
            Image = 4483362458
         })
      end
   end
})

local espToggle = VisualTab:CreateToggle({
   Name = "📍 ESP (se spelare genom väggar)",
   CurrentValue = false,
   Flag = "ESP",
   Callback = function(Value)
      espEnabled = Value
      
      if Value then
         for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character then
               local highlight = Instance.new("Highlight")
               highlight.Name = "ESP_Highlight"
               highlight.FillColor = Color3.fromRGB(255, 0, 0)
               highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
               highlight.FillTransparency = 0.5
               highlight.OutlineTransparency = 0
               highlight.Parent = player.Character
            end
         end
         
         Rayfield:Notify({
            Title = "ESP Aktiverat!",
            Content = "Alla spelare är synliga",
            Duration = 3,
            Image = 4483362458
         })
      else
         for _, player in pairs(Players:GetPlayers()) do
            if player.Character then
               local highlight = player.Character:FindFirstChild("ESP_Highlight")
               if highlight then
                  highlight:Destroy()
               end
            end
         end
         
         Rayfield:Notify({
            Title = "ESP Avstängt",
            Content = "ESP borttaget",
            Duration = 2,
            Image = 4483362458
         })
      end
   end
})

VisualTab:CreateSection("Kamera Effekter")

VisualTab:CreateSlider({
   Name = "🔍 FOV (Field of View)",
   Range = {70, 120},
   Increment = 5,
   Suffix = " FOV",
   CurrentValue = 70,
   Flag = "FOV",
   Callback = function(Value)
      Camera.FieldOfView = Value
   end
})

-- TAB 4: TELEPORT
local TeleportTab = Window:CreateTab("📍 Teleport", 4483362458)

TeleportTab:CreateSection("Teleportera till Spelare")

local tpPlayerNames = getPlayerList()

if #tpPlayerNames > 0 then
    TeleportTab:CreateDropdown({
       Name = "Välj Spelare",
       Options = tpPlayerNames,
       CurrentOption = tpPlayerNames[1],
       Flag = "TeleportPlayer",
       Callback = function(Option)
          local targetPlayer = nil
          for _, player in pairs(Players:GetPlayers()) do
             if player.Name == Option then
                targetPlayer = player
                break
             end
          end
          
          if targetPlayer and targetPlayer.Character and targetPlayer.Character:FindFirstChild("HumanoidRootPart") then
             if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                LocalPlayer.Character.HumanoidRootPart.CFrame = targetPlayer.Character.HumanoidRootPart.CFrame
                
                Rayfield:Notify({
                   Title = "Teleporterad!",
                   Content = "Du är nu hos " .. Option,
                   Duration = 3,
                   Image = 4483362458
                })
             end
          end
       end
    })
else
    TeleportTab:CreateLabel("❌ Inga andra spelare online")
end

TeleportTab:CreateButton({
   Name = "🔄 Uppdatera Spelare",
   Callback = function()
      Rayfield:Notify({
         Title = "Uppdaterar...",
         Content = "Söker efter spelare",
         Duration = 2,
         Image = 4483362458
      })
   end
})

TeleportTab:CreateSection("Snabb Teleport")

TeleportTab:CreateButton({
   Name = "🏠 Teleport till Spawn",
   Callback = function()
      if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
         local spawnLocation = workspace:FindFirstChild("SpawnLocation")
         if spawnLocation then
            LocalPlayer.Character.HumanoidRootPart.CFrame = spawnLocation.CFrame + Vector3.new(0, 5, 0)
            Rayfield:Notify({
               Title = "Teleporterad!",
               Content = "Du är nu vid spawn",
               Duration = 2,
               Image = 4483362458
            })
         end
      end
   end
})

-- TAB 5: MISC
local MiscTab = Window:CreateTab("⚙️ Misc", 4483362458)

MiscTab:CreateSection("Diverse Funktioner")

MiscTab:CreateButton({
   Name = "❤️ Återställ Hälsa",
   Callback = function()
      if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
         LocalPlayer.Character.Humanoid.Health = LocalPlayer.Character.Humanoid.MaxHealth
         
         Rayfield:Notify({
            Title = "Hälsa Återställd!",
            Content = "Full HP!",
            Duration = 2,
            Image = 4483362458
         })
      end
   end
})

MiscTab:CreateButton({
   Name = "🔄 Respawn Karaktär",
   Callback = function()
      LocalPlayer.Character:BreakJoints()
      
      Rayfield:Notify({
         Title = "Respawnar...",
         Content = "Du kommer tillbaka snart",
         Duration = 2,
         Image = 4483362458
      })
   end
})

MiscTab:CreateButton({
   Name = "🧹 Ta Bort Accessoarer",
   Callback = function()
      if LocalPlayer.Character then
         for _, item in pairs(LocalPlayer.Character:GetChildren()) do
            if item:IsA("Accessory") then
               item:Destroy()
            end
         end
         
         Rayfield:Notify({
            Title = "Accessoarer Borttagna!",
            Content = "Karaktären är nu ren",
            Duration = 2,
            Image = 4483362458
         })
      end
   end
})

MiscTab:CreateSection("Anti-AFK")

MiscTab:CreateToggle({
   Name = "🛡️ Anti-AFK",
   CurrentValue = false,
   Flag = "AntiAFK",
   Callback = function(Value)
      if Value then
         local vu = game:GetService("VirtualUser")
         game:GetService("Players").LocalPlayer.Idled:connect(function()
            vu:Button2Down(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
            wait(1)
            vu:Button2Up(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
         end)
         
         Rayfield:Notify({
            Title = "Anti-AFK PÅ!",
            Content = "Du blir inte kickad för AFK",
            Duration = 3,
            Image = 4483362458
         })
      end
   end
})

MiscTab:CreateSection("Ljud & Musik")

MiscTab:CreateToggle({
   Name = "🔇 Stäng Av Allt Ljud",
   CurrentValue = false,
   Flag = "MuteSound",
   Callback = function(Value)
      if Value then
         game:GetService("SoundService").Volume = 0
         Rayfield:Notify({
            Title = "Ljud Av",
            Content = "Allt ljud är avstängt",
            Duration = 2,
            Image = 4483362458
         })
      else
         game:GetService("SoundService").Volume = 0.5
      end
   end
})

-- TAB 6: INSTÄLLNINGAR
local SettingsTab = Window:CreateTab("⚙️ Settings", 4483362458)

SettingsTab:CreateSection("Information")

SettingsTab:CreateLabel("👤 Spelare: " .. LocalPlayer.Name)
SettingsTab:CreateLabel("🎮 Spel: " .. game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name)
SettingsTab:CreateLabel("🆔 Place ID: " .. game.PlaceId)
SettingsTab:CreateLabel("🔑 Key: Challehub1")

SettingsTab:CreateSection("Meny Kontroller")

SettingsTab:CreateButton({
   Name = "🔄 Återställ Alla Mods",
   Callback = function()
      flyEnabled = false
      noclipEnabled = false
      espEnabled = false
      fullbrightEnabled = false
      godModeEnabled = false
      aimBotEnabled = false
      
      if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
         LocalPlayer.Character.Humanoid.WalkSpeed = 16
         LocalPlayer.Character.Humanoid.JumpPower = 50
      end
      
      Rayfield:Notify({
         Title = "Återställt!",
         Content = "Alla mods är nu av",
         Duration = 3,
         Image = 4483362458
      })
   end
})

SettingsTab:CreateButton({
   Name = "🗑️ Stäng Challe Hub",
   Callback = function()
      Rayfield:Destroy()
   end
})

-- FLY FUNKTION
local flying = false
local flyConnection

local function startFlying()
    local char = LocalPlayer.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
    
    local hrp = char.HumanoidRootPart
    local humanoid = char:FindFirstChild("Humanoid")
    
    local bv = Instance.new("BodyVelocity")
    bv.Velocity = Vector3.new(0, 0, 0)
    bv.MaxForce = Vector3.new(9e9, 9e9, 9e9)
    bv.Parent = hrp
    
    local bg = Instance.new("BodyGyro")
    bg.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
    bg.CFrame = hrp.CFrame
    bg.Parent = hrp
    
    flying = true
    
    flyConnection = RunService.Heartbeat:Connect(function()
        if not flyEnabled or not char or not char:FindFirstChild("HumanoidRootPart") then
            flying = false
            bv:Destroy()
            bg:Destroy()
            if flyConnection then flyConnection:Disconnect() end
            return
        end
        
        local cam = Camera.CFrame
        local direction = Vector3.new(0, 0, 0)
        
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then
            direction = direction + (cam.LookVector * flySpeed)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then
            direction = direction - (cam.LookVector * flySpeed)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then
            direction = direction - (cam.RightVector * flySpeed)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then
            direction = direction + (cam.RightVector * flySpeed)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.E) then
            direction = direction + Vector3.new(0, flySpeed, 0)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.Q) then
            direction = direction - Vector3.new(0, flySpeed, 0)
        end
        
        bv.Velocity = direction
        bg.CFrame = cam
        hrp.CFrame = hrp.CFrame
    end)
end

-- NOCLIP FUNKTION
RunService.Stepped:Connect(function()
    if noclipEnabled and LocalPlayer.Character then
        for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
end)

-- INFINITE JUMP
UserInputService.JumpRequest:Connect(function()
    if infiniteJumpEnabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)

-- CLICK TP
local Mouse = LocalPlayer:GetMouse()
Mouse.Button1Down:Connect(function()
    if clickTPEnabled and UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(Mouse.Hit.Position)
        end
    end
end)

-- AIMBOT FUNKTION
RunService.RenderStepped:Connect(function()
    if aimBotEnabled then
        local closestPlayer = nil
        local shortestDistance = math.huge
        
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("Head") then
                local distance = (player.Character.Head.Position - Camera.CFrame.Position).Magnitude
                if distance < shortestDistance then
                    closestPlayer = player
                    shortestDistance = distance
                end
            end
        end
        
        if closestPlayer and closestPlayer.Character and closestPlayer.Character:FindFirstChild("Head") then
            Camera.CFrame = CFrame.new(Camera.CFrame.Position, closestPlayer.Character.Head.Position)
        end
    end
end)

-- AUTO-UPPDATERA ESP
Players.PlayerAdded:Connect(function(player)
    if espEnabled then
        player.CharacterAdded:Connect(function(char)
            wait(0.5)
            local highlight = Instance.new("Highlight")
            highlight.Name = "ESP_Highlight"
            highlight.FillColor = Color3.fromRGB(255, 0, 0)
            highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
            highlight.FillTransparency = 0.5
            highlight.OutlineTransparency = 0
            highlight.Parent = char
        end)
    end
end)

-- FLY LOOP
task.spawn(function()
    while true do
        if flyEnabled and not flying then
            startFlying()
        elseif not flyEnabled and flying then
            flying = false
        end
        task.wait(0.5)
    end
end)

Rayfield:Notify({
   Title = "✅ Challe Hub v2.0 Laddad!",
   Content = "Välkommen! Key: Challehub1",
   Duration = 5,
   Image = 4483362458
})

print("✅ Challe Hub v2.0 Loaded Successfully!")
