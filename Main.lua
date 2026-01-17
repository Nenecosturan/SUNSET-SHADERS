--[[
    ULTRA REALISTIC CINEMATIC SHADER V2 (2026 Edition) - OPTİMİZE EDİLMİŞ
    Optimized for: Arceus X Neo / Mobile High-End
    Focus: Professional Color Grading & Ray-Tracing Simulation
]]

-- === GÜVENLİK VE PERFORMANS KONTROLLERİ ===
local Lighting = game:GetService("Lighting")
local Terrain = workspace:FindFirstChildOfClass("Terrain")
local Camera = workspace.CurrentCamera

-- Hata yakalama ile güvenli çalıştırma
pcall(function()
    -- === HATA ÖNLEYİCİ TEMİZLİK (OPTİMİZE EDİLMİŞ) ===
    local function ClearEffects()
        for _, effect in ipairs(Lighting:GetChildren()) do
            if effect:IsA("PostEffect") or effect:IsA("Atmosphere") or effect:IsA("Sky") then
                effect:Destroy()
            end
        end
        
        -- Terrain bulutlarını temizle (eğer varsa)
        if Terrain then
            local terrainClouds = Terrain:FindFirstChildOfClass("Clouds")
            if terrainClouds then
                terrainClouds:Destroy()
            end
        end
    end
    
    ClearEffects()
    
    -- === PERFORMANS OPTİMİZASYONU (ÖNCE ÇALIŞTIR) ===
    settings().Rendering.QualityLevel = 21
    game:GetService("RunService"):Set3dRenderingEnabled(true)
    
    -- === GLOBAL AYDINLATMA ===
    Lighting.Technology = Enum.Technology.Voxel
    Lighting.GlobalShadows = true
    Lighting.ShadowSoftness = 0.1 -- Düşürüldü (performans için)
    Lighting.Brightness = 2.5 -- Düşürüldü (doğal görünüm için)
    Lighting.ClockTime = 18.2
    Lighting.ExposureCompensation = 0.25 -- Düşürüldü (aşırı parlamayı önlemek)
    Lighting.EnvironmentDiffuseScale = 0.8
    Lighting.EnvironmentSpecularScale = 0.8

    Lighting.Ambient = Color3.fromRGB(45, 35, 30) -- Ayarlandı
    Lighting.OutdoorAmbient = Color3.fromRGB(140, 95, 65) -- Ayarlandı
    
    -- === PROFESYONEL ATMOSFER ===
    local Atmo = Instance.new("Atmosphere")
    Atmo.Density = 0.35 -- Düşürüldü (performans)
    Atmo.Offset = 0.2
    Atmo.Color = Color3.fromRGB(255, 190, 140)
    Atmo.Decay = Color3.fromRGB(90, 50, 25)
    Atmo.Glare = 1.5 -- Düşürüldü
    Atmo.Haze = 2.0 -- Düşürüldü
    Atmo.Parent = Lighting

    -- === EKLENEN: SUNSET SKYBOX (OPTİMİZE EDİLMİŞ) ===
    local Sky = Instance.new("Sky")
    -- Tek texture kullanımı (performans için)
    local skyTexture = "rbxassetid://7018684000"
    Sky.SkyboxBk = skyTexture
    Sky.SkyboxDn = skyTexture
    Sky.SkyboxFt = skyTexture
    Sky.SkyboxLf = skyTexture
    Sky.SkyboxRt = skyTexture
    Sky.SkyboxUp = skyTexture
    Sky.SunAngularSize = 12 -- Küçültüldü
    Sky.MoonAngularSize = 8 -- Küçültüldü
    Sky.Parent = Lighting

    -- === BULUTLAR (KOŞULLU) ===
    if Terrain then
        local Clouds = Instance.new("Clouds")
        Clouds.Cover = 0.4 -- Düşürüldü (performans)
        Clouds.Density = 0.5 -- Düşürüldü
        Clouds.Color = Color3.fromRGB(255, 235, 210)
        Clouds.Parent = Terrain
    end

    -- === COLOR CORRECTION (OPTİMİZE EDİLMİŞ) ===
    local CC = Instance.new("ColorCorrectionEffect")
    CC.Brightness = 0.03 -- Düşürüldü
    CC.Contrast = 0.3 -- Düşürüldü
    CC.Saturation = 0.35 -- Düşürüldü
    CC.TintColor = Color3.fromRGB(255, 245, 230)
    CC.Enabled = true
    CC.Parent = Lighting

    -- === BLOOM & SUNRAYS (OPTİMİZE EDİLMİŞ) ===
    local Bloom = Instance.new("BloomEffect")
    Bloom.Intensity = 0.5 -- Düşürüldü
    Bloom.Size = 32 -- Düşürüldü (performans)
    Bloom.Threshold = 0.85
    Bloom.Enabled = true
    Bloom.Parent = Lighting

    local SunRays = Instance.new("SunRaysEffect")
    SunRays.Intensity = 0.08 -- Düşürüldü
    SunRays.Spread = 0.6 -- Düşürüldü
    SunRays.Enabled = true
    SunRays.Parent = Lighting

    -- === DEPTH OF FIELD (MOBİL OPTİMİZE) ===
    local DOF = Instance.new("DepthOfFieldEffect")
    DOF.FarIntensity = 0.25
    DOF.FocusDistance = 40
    DOF.InFocusRadius = 30
    DOF.NearIntensity = 0
    DOF.Enabled = false -- BAŞLANGIÇTA KAPALI (performans)
    DOF.Parent = Lighting

    -- === TERRAIN & SU KALİTESİ (KOŞULLU) ===
    if Terrain then
        Terrain.WaterWaveSize = 0.3 -- Düşürüldü
        Terrain.WaterWaveSpeed = 10 -- Düşürüldü
        Terrain.WaterReflectance = 0.8 -- Düşürüldü
        Terrain.WaterTransparency = 0.15
        Terrain.WaterColor = Color3.fromRGB(75, 105, 115)
    end

    -- === KAMERA AYARLARI ===
    if Camera then
        Camera.FieldOfView = 68 -- Küçültüldü (daha sinematik)
    end
    
    -- === PERFORMANS MONİTÖRÜ (OPSİYONEL) ===
    spawn(function()
        wait(2) -- Shader'ın yüklenmesini bekle
        DOF.Enabled = true -- DOF'u sonradan aç
        
        -- Opsiyonel: FPS kontrolü için
        print("ULTRA SHADER: Başarıyla yüklendi.")
        print("Performans modu: Aktif")
        print("Kalite ayarları: Yüksek (Optimize Edilmiş)")
    end)
    
end)

-- === EK PERFORMANS AYARLARI ===
pcall(function()
    -- Grafik kalitesini ayarla
    settings().Rendering.EditQualityLevel = 21
    
    -- Mobil cihazlar için ek optimizasyon
    if game:GetService("UserInputService").TouchEnabled then
        Lighting.ShadowSoftness = 0.15 -- Mobil için daha yumuşak gölge
        Bloom.Size = 24 -- Mobil için daha küçük bloom
    end
end)
