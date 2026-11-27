-- source code reconstructed and deobsfucated off some skid free to use here fr
local Players = game:GetService("Players")
local Chat = game:GetService("Chat")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")


local tool = Instance.new("Tool")
tool.Name = "KJ's 21 Series Unlimited Flex Works"
tool.RequiresHandle = false
tool.Parent = LocalPlayer:WaitForChild("Backpack")

local function sendMessage(message)
    local character = LocalPlayer.Character
    local head = character and character:FindFirstChild("Head")

    if head then
        Chat:Chat(head, message, Enum.ChatColor.White)
    end
end


local function playAnimation(id, duration)
    local character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
    local humanoid = character:WaitForChild("Humanoid")

    local animator = humanoid:FindFirstChildOfClass("Animator")

    if not animator then
        animator = Instance.new("Animator")
        animator.Parent = humanoid
    end

    local animation = Instance.new("Animation")
    animation.AnimationId = "rbxassetid://" .. tostring(id)

    local track = animator:LoadAnimation(animation)
    track:Play()

    task.delay(duration, function()
        if track.IsPlaying then
            track:Stop()
        end

        animation:Destroy()
    end)

    return track
end

local function playSound()
    local filename = "kj flex work fr.mp3"

    if not isfile(filename) then
        writefile(
            filename,
            game:HttpGet(
                "https://github.com/396abc/Script/raw/refs/heads/main/kj%20flex%20work%20fr.MP3"
            )
        )
    end

    local sound = Instance.new("Sound")
    sound.SoundId = getcustomasset(filename)
    sound.Volume = 1
    sound.Looped = false
    sound.Parent = PlayerGui
    sound:Play()

    sound.Ended:Connect(function()
        sound:Destroy()
    end)
end

tool.Activated:Connect(function()
    tool.Enabled = false

    local success, err = pcall(function()

        playSound()

        sendMessage("BECAUSE WITH THIS")
        task.wait(1)

        sendMessage("IT'S OVER")

        playAnimation(44418205, 2)
        task.wait(2)

        playAnimation(51753804, 1)
        task.wait(1)

        sendMessage("KJ's 21 Series.")

        playAnimation(105371766, 5)
        playAnimation(136938138, 5)
        playAnimation(429703734, 5)

        task.wait(3)

        playAnimation(94861246, 5)
        playAnimation(85837259, 5)

        task.wait(1.2)

        playAnimation(74937763, 1.2)
        task.wait(1.2)

        playAnimation(429730430, 2)
        task.wait(2)

        playAnimation(29517689, 1)
        task.wait(0.9)

        playAnimation(45912348, 1)
        task.wait(0.8)

        sendMessage("UNLIMITED FLEX WORKS")

        playAnimation(28156406, 1)
        task.wait(1)

        local m2 = PlayerGui:FindFirstChild("m")

        if m2 then
            local m3 = m2:FindFirstChild("m")

            if m3 then
                m2.DisplayOrder = 12
                m3.TimePosition = 0
                m3.Volume = 1
                m3.Visible = true
                m3:Play()

                task.wait(5)

                m3:Pause()
                m3.Visible = false
            end
        end

        local character = LocalPlayer.Character
        local root = character and character:FindFirstChild("HumanoidRootPart")

        if root then
            root.CFrame = root.CFrame * CFrame.new(-2, 0, -2)
            task.wait(0.1)

            root.CFrame = root.CFrame * CFrame.new(2, 0, -2)
        end

        playAnimation(89134792, 1.2)
        task.wait(1)

        playAnimation(28156406, 3)
        task.wait(2)
    end)

    if not success then
        warn("KJ Unlimited Flex Works error:", err)
    end

    tool.Enabled = true
end)
