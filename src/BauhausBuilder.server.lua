--[[
	BauhausBuilder
	Baut ein Bauhaus-Gebäude (inspiriert vom Bauhaus Dessau) in den Workspace.

	Verwendung in Roblox Studio:
	  - Als Script in ServerScriptService einfügen und "Play" drücken, oder
	  - den gesamten Code in die Command Bar (View > Command Bar) einfügen
	    und Enter drücken, damit das Gebäude dauerhaft im Ort gespeichert wird.
]]

local Workspace = game:GetService("Workspace")

local MODEL_NAME = "Bauhaus"

-- Bauhaus-Farbpalette
local WHITE = Color3.fromRGB(242, 240, 235)
local BLACK = Color3.fromRGB(25, 25, 25)
local GLASS = Color3.fromRGB(60, 75, 90)
local RED = Color3.fromRGB(200, 30, 35)
local YELLOW = Color3.fromRGB(245, 195, 20)
local BLUE = Color3.fromRGB(20, 60, 160)
local CONCRETE = Color3.fromRGB(170, 170, 165)

-- Altes Modell entfernen, damit das Script mehrfach ausgeführt werden kann
local existing = Workspace:FindFirstChild(MODEL_NAME)
if existing then
	existing:Destroy()
end

local model = Instance.new("Model")
model.Name = MODEL_NAME

local function makePart(name, size, cframe, color, material, parent, className)
	local part = Instance.new(className or "Part")
	part.Name = name
	part.Anchored = true
	part.Size = size
	part.CFrame = cframe
	part.Color = color
	part.Material = material or Enum.Material.SmoothPlastic
	part.TopSurface = Enum.SurfaceType.Smooth
	part.BottomSurface = Enum.SurfaceType.Smooth
	part.Parent = parent or model
	return part
end

local function makeFolder(name)
	local folder = Instance.new("Model")
	folder.Name = name
	folder.Parent = model
	return folder
end

-- Platz / Boden (Oberkante bei y = 1)
makePart("Plaza", Vector3.new(170, 1, 150), CFrame.new(10, 0.5, -15), CONCRETE, Enum.Material.Concrete)

-----------------------------------------------------------------------
-- Werkstattflügel: Glasfassade mit weißem Sockel und Flachdach
-----------------------------------------------------------------------
local workshop = makeFolder("Werkstattfluegel")

makePart("Sockel", Vector3.new(60, 2, 30), CFrame.new(0, 2, 0), WHITE, nil, workshop)

local glass = makePart("Glasfassade", Vector3.new(58, 18, 28), CFrame.new(0, 12, 0), GLASS, Enum.Material.Glass, workshop)
glass.Transparency = 0.35
glass.Reflectance = 0.15

for _, y in ipairs({ 9, 15 }) do
	makePart("Geschossdecke", Vector3.new(58.6, 1, 28.6), CFrame.new(0, y, 0), WHITE, nil, workshop)
end

makePart("Flachdach", Vector3.new(62, 2, 32), CFrame.new(0, 22, 0), WHITE, nil, workshop)

-- Schwarze Fassadenpfosten (Vorder-, Rück- und Seitenflächen)
for x = -28, 28, 4 do
	makePart("Pfosten", Vector3.new(0.4, 18, 0.4), CFrame.new(x, 12, -14.2), BLACK, nil, workshop)
	makePart("Pfosten", Vector3.new(0.4, 18, 0.4), CFrame.new(x, 12, 14.2), BLACK, nil, workshop)
end
for z = -12, 12, 4 do
	makePart("Pfosten", Vector3.new(0.4, 18, 0.4), CFrame.new(-29.2, 12, z), BLACK, nil, workshop)
end

-- Vertikaler Schriftzug "BAUHAUS"
local sign = makePart("Schriftzug", Vector3.new(3, 18, 0.4), CFrame.new(25, 12, -14.8), BLACK, nil, workshop)
local gui = Instance.new("SurfaceGui")
gui.Face = Enum.NormalId.Front
gui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
gui.PixelsPerStud = 40
gui.Parent = sign
local label = Instance.new("TextLabel")
label.Size = UDim2.fromScale(1, 1)
label.BackgroundTransparency = 1
label.Text = "B\nA\nU\nH\nA\nU\nS"
label.TextColor3 = WHITE
label.Font = Enum.Font.GothamBlack
label.TextScaled = true
label.Parent = gui

-----------------------------------------------------------------------
-- Atelierflügel: weißer Kubus mit Fensterbändern und blauen Balkonen
-----------------------------------------------------------------------
local studio = makeFolder("Atelierfluegel")

makePart("Baukoerper", Vector3.new(30, 13, 20), CFrame.new(45, 7.5, 0), WHITE, nil, studio)
makePart("Flachdach", Vector3.new(31, 1, 21), CFrame.new(45, 14.5, 0), WHITE, nil, studio)

for _, y in ipairs({ 5, 10.5 }) do
	makePart("Fensterband", Vector3.new(28, 2.5, 0.4), CFrame.new(45, y, -10.1), BLACK, Enum.Material.Glass, studio)
	makePart("Fensterband", Vector3.new(28, 2.5, 0.4), CFrame.new(45, y, 10.1), BLACK, Enum.Material.Glass, studio)
	makePart("Balkon", Vector3.new(3, 0.6, 6), CFrame.new(61.5, y - 1.8, 0), BLUE, nil, studio)
end

-----------------------------------------------------------------------
-- Gelber Treppenturm
-----------------------------------------------------------------------
local tower = makeFolder("Treppenturm")

-- Zylinder liegen in Roblox entlang der X-Achse, daher um Z drehen
makePart(
	"Turm",
	Vector3.new(30, 8, 8),
	CFrame.new(-34, 16, -10) * CFrame.Angles(0, 0, math.rad(90)),
	YELLOW,
	nil,
	tower
).Shape = Enum.PartType.Cylinder

makePart("Fensterschlitz", Vector3.new(1.5, 24, 0.5), CFrame.new(-34, 16, -14), BLACK, Enum.Material.Glass, tower)

-----------------------------------------------------------------------
-- Skulpturen: Kreis, Dreieck, Quadrat (rot, gelb, blau)
-----------------------------------------------------------------------
local sculptures = makeFolder("Skulpturen")

makePart(
	"RoterKreis",
	Vector3.new(1, 16, 16),
	CFrame.new(-20, 9, -45) * CFrame.Angles(0, math.rad(90), 0),
	RED,
	nil,
	sculptures
).Shape = Enum.PartType.Cylinder

makePart(
	"GelbesDreieck",
	Vector3.new(1, 14, 14),
	CFrame.new(0, 8, -45) * CFrame.Angles(0, math.rad(90), 0),
	YELLOW,
	nil,
	sculptures,
	"WedgePart"
)

makePart("BlauesQuadrat", Vector3.new(12, 12, 1), CFrame.new(20, 7, -45), BLUE, nil, sculptures)

-----------------------------------------------------------------------
-- Spawn vor dem Gebäude
-----------------------------------------------------------------------
local spawn = Instance.new("SpawnLocation")
spawn.Name = "Spawn"
spawn.Anchored = true
spawn.Size = Vector3.new(8, 1, 8)
spawn.CFrame = CFrame.new(0, 1.5, -65)
spawn.Color = BLACK
spawn.Material = Enum.Material.SmoothPlastic
spawn.Parent = model

model.PrimaryPart = glass
model.Parent = Workspace

print("Bauhaus wurde erstellt.")
