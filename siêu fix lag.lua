--⚡ Script Fix Lag Roblox (Giảm lag, tăng FPS) ⚡

-- Giảm chất lượng đồ họa
settings().Rendering.QualityLevel = Enum.QualityLevel.Level01

-- Tắt hiệu ứng hạt
for _, v in pairs(game:GetDescendants()) do
    if v:IsA("ParticleEmitter") or v:IsA("Trail") then
        v.Enabled = false
    elseif v:IsA("Explosion") then
        v.Visible = false
    end
end

-- Tắt bóng & ánh sáng phức tạp
game.Lighting.GlobalShadows = false
game.Lighting.FogEnd = 100000
game.Lighting.Brightness = 1

-- Tắt Mesh phức tạp
for _, v in pairs(workspace:GetDescendants()) do
    if v:IsA("MeshPart") then
        v.TextureID = ""
    end
end

-- Tắt âm thanh nền không cần thiết
for _, sound in pairs(game:GetDescendants()) do
    if sound:IsA("Sound") and sound.Playing then
        sound:Stop()
    end
end

print("✅ Fix lag hoàn tất! Game sẽ mượt hơn nhiều.")