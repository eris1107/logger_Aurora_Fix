-- Fish Catch Logger
-- Auto-save URL ON/OFF dan minimize panda.
-- Mendukung tangkapan dengan maupun tanpa berat.
-- Koneksi dan pengiriman otomatis OFF saat mulai.

local FISH_RARITY = {}

local FISH_GROUPS = {
    Common = [[
ash basslet
azure damsel
beanie leedsicheye
boa angelfish
boar fish
clownfish
common present
conspi angelfish
copperband butterfly
corazon damsel
cozy carp
dead fish
electric eel
elf guppy
fade tang
goofy santa fish
herring fish
icecap runner
icy fish
jennifer dottyback
masked angelfish
night glider fish
old boot
orangy goby
pygmy goby
reef chromis
reindeer fish
reindeer guppy
runic wispeye
sail tang
santa guppy
skeleton fish
skunk tilefish
sona fin fish
specked butterfly
speckled butterfly
strawberry dotty
vintage blue tang
volcanic basslet
watanabei angelfish
waveback fish
white tang
yellowstate angelfish
zoster butterfly
]],

    Uncommon = [[
abyshorn fish
ancient arapaima
arowana
baby shrimp
banded butterfly
bandit angelfish
blackcap basslet
blue-banded goby
bluemato clownfish
blumato clownfish
bowtie blobby
chill santa fish
coal tang
conch shell
cypress rauta
dark eel
doober fish
drippy tucanare
festive salmon
flame angelfish
flat fish
flying fish
foxtrot koanfish
frostfin
frozen tang
gar
gar fish
gingerbread fish
gingerbread starfish
glacerfin snapper
holiday guppy plushie
jingle bells fish
lava butterfly
lion fish
magma goby
maze angelfish
mistle toe fish
northfin helper
orange basslet
ornament fish
pilot fish
purp blisfish
raccoon butterfly fish
red goatfish
red snapper
rockfish
sail fish
salmon
sea shell
sea shells
shrimp goby
silver tuna
snowflake puffer fish
spotted lantern fish
swordfish
thinkler fish
tricolore butterfly
uncommon present
vintage damsel
viperfish
wahoo
water snake
wing parrotfish
winter sweater redfin
yellow damselfish
zebra snakehead
]],

    Rare = [[
ballina angelfish
barracuda fish
boney eel
candy butterfly
catfish
charmed tang
christmas light carp
coney fish
dark tentacle
darwin clownfish
finny present
fire goby
freshwater piranha
frog
frostwhisker
gingerbread fish plushie
holiday turtle plushie
icefang angler
icey pufferfish
icy depths koi
jellyfish
jewel tang
jinglefin
jolly crab
kau cardinal
king mackerel
korean angelfish
mistle toe seahorse
mossy fishlet
pearl
peppermint fish
pirate blue lobster
rare present
rockform cardinal
scissortail dartfish
sheepshead
sheepshead fish
starfish
toothy fish
train wheel
viperangler fish
volsail tang
white clownfish
]],

    Epic = [[
angler fish
angrylion fish
antique watch
astra damsel
blobby shieldfish
classy snowfish
cow clownfish
cozy narwhal plushie
domino damsel
dorhey tang
epic present
expensive chain
firecoal damsel
gingerbread crab
gingerbread ray
glacier bass
goliath tiger
holiday angler plushie
longnose butterfly
monk fish
moorish idol
narwhal
panther grouper
peppermint spike
pufferfish
putterfish
skeleton angler fish
spear guardian
sushi cardinal
unicorn tang
vampire squid
]],

    Legendary = [[
ancient pufferfish
axolotl
blue lobster
bumblebee grouper
christmas penguin
chrome tuna
deep sea crab
diamond ring
enchanted angelfish
evolved enchant stone
flying manta
frostbite bluefinn
frozen tundra
greenbee grouper
lake sturgeon
lavafin tuna
lined cardinal
lined cardinal fish
lobster
magic tang
manoai statue
manoai statue fish
pink dolphin
primal axolotl
primal lobster
reindeer shark
ruby
runic axolotl
runic lobster
slurpfish chromis
starjam tang
synodontis
temple spokes tuna
tree horse
yellowfin tuna
abyssal maw angler
alligator snapper
aquaceratops
aurora butterfly fish
aurora manatee
azul crab
bandit octopus
biolumiscent
black tide shrimp
blackhole sea dragon
blossom jelly
blue sea dragon
brimstone catfish
captain pufferfish
cloudy seal
compas carp
cosmic seahorse
cowboy octopus
cryoclaw lobster
crystal lancer
crystal octopus
crystal salamander
cute dumbo
embercrux
esoteric
fish fossil
flarebait angler
geode drifter
glacierback sea turtle
guttenfang
hyperjelly
jellypad
kitefin fish
kohana volcano
lake strurqeon
lumenray
lumilotl
magma crab
magma piranha
magmaquill pufferfish
midnight star squid
neonite fish
nine tailedfish
outlaw seahorse
radiant dolphin
rainy dumbo
rocky scorpion
sacret guardian squid
sailor crab
saw fish
sheriff lobster
slurpfish chromuis
snorkel sturgeon
star snail
stormy dumbo
sunbather mantra ray
sunfang nautilus
sunfire carp
teacup puffer
teslacoil octopus
thundercrest ray
thunderhead cuttlefish
thunderstorm jelly
tidecrest dolphin
treasure crab
]],

    Mythic = [[
abyss seahorse
ancient squid
blob fish
blueflame ray
cavern dweller
cosmic hammerhead shark
crocodile
dotted stingray
festive dolphin
flatheaded whale shark
frostglow globe jelly
hammerhead shark
hawks turtle
loggerhead turtle
magma shark
manta ray
nutcracker ray
primordial octopus
prismy seahorse
runic sea crustacean
runic squid
sea crustacean
shark
thresher shark
tralalero tralala
abyr squid
aetherhorn charger
armor catfish
baby maya fish
bioluminescent manta ray
cactus spearfish
cerulean luker
cindering reefback
cosmic blobfish
cow narwhale
dawnflare crab
fossilized shark
frostbound oracle
frostglass mako shark
goblin shark
groveback hermit
hank's diary
hermit crab
hybodus shark
komodo dragon
luminos fish
magma ptychodus
magma swordfish
moonstrider turtle
opalshell nail
pailatee
phanton goblin shark
pirate sailfish
plasma serpent
plasma shark
postmaster koi
pyroclast stonefish
runebound crocodile
runic abyssal shark
runic crustacean
rustborne shark
satrry nights sawfish
sharp one
sheriff sawfish
solarflare koi
spectral seamoth
spfin shark
sporeback sturgeon
starlight manta ray
steamforged whale
steamwork sawfish
stormcaller hammerhead
stormfrill axolotl
strippled seahorse
sunpiercer swordfish
thunder manta ray
thunder squid
]],

    Secret = [[
1x1x1x1 comet shark
ancient lochness monster
ancient whale
armored shark
ashen kingfish
big crystal goliath
big king jelly
blob shark
blocky lochness monster
bloodmoon whale
bone whale
coral reaper
cryoshade glider
crystal crab
dark megalodon
dead zombie shark
depthseeker ray
eerie shark
elemental tempest ray
elretro gran maja
elshark gran maja
emerald winter whale
frost moon whale
frostborn shark
ghost shark
ghost worm fish
giant squid
gigabyte
glacial serpent
gladiator shark
grand maja
great whale
hacker shark
heartbreak nessie
icebreaker whale
jellybeam
king crab
king jelly
kraken
krampus shark
lochness monster
megalodon
midnight blue wildes shark
monster shark
mosasaur shark
orca
panther eel
queen crab
retro maja
robot kraken
scare
skeleton narwhal
sky blue talon shark
soulveil koi
spiritborn axolotl
strawberry choc megalodon
talon serpent
vineyard kraken
winter frost shark
worm fish
zombie megalodon
zombie shark
ancient magma whale
caustic maw
coral whale
cosmic mutant shark
cryoshade gilder
crystal goliath
cursed kraken
dawnbringer betta
deepsea monster axolotl
dephseeker ray
elemental tempestray
elpirate gran maja
frostmoon whale
jelly beam
mossaurus shark
pelagon
pirate megalodon
riftborn arowana
runic enchant stone
thin armor shark
tribunal withering core
viridis luker
withering core
]],

    Forgotten = [[
elemental hydra
flame tyrant
frostbite leviathan
iridesca
soulwake express
trench warden
cerulean dragon
crimson dreadtusk
everbloom
fluorivane
overlord hydra
ragnarex
scorching veinmaw
sea eater
seraphyrion
thunderzilla
]],
}

local function trim(text)
    return text:match("^%s*(.-)%s*$")
end

local function normalize(text)
    return trim(text:lower():gsub("%s+", " "))
end

for rarity, names in pairs(FISH_GROUPS) do
    for name in names:gmatch("[^\r\n]+") do
        local key = normalize(name)
        if key ~= "" then
            FISH_RARITY[key] = rarity
        end
    end
end

local function classifyFish(name)
    return FISH_RARITY[normalize(name)] or "Unknown"
end

-- Legend menggunakan nama internal Legendary.
local RARITY_ORDER = {
    "Legendary",
    "Mythic",
    "Secret",
    "Forgotten",
}

local selectedRarities = {}
for _, rarity in ipairs(RARITY_ORDER) do
    selectedRarities[rarity] = true
end

local MUTATIONS = {
    "8-Bit",
    "Abyssal",
    "Albino",
    "Arctic Frost",
    "Aurora",
    "Binary",
    "Bloodmoon",
    "Color Burn",
    "Corrupt",
    "Cosmic",
    "Crystalized",
    "Disco",
    "Duskbreaker",
    "Elemental",
    "Fairy Dust",
    "Festive",
    "Frozen",
    "Galaxy",
    "Gemstone",
    "Ghost",
    "Glitch",
    "Gold",
    "Golden",
    "Haunted",
    "Holographic",
    "Leviathan's Rage",
    "Lightning",
    "Midnight",
    "Moon Fragment",
    "Noob",
    "Radioactive",
    "Sandy",
    "Solar",
    "Stone",
}

table.sort(MUTATIONS, function(a, b)
    return #a > #b
end)

local function expandNumber(text)
    local number, suffix = text:match("^([%d%.]+)([KkMmBb]?)$")
    number = tonumber(number)

    if not number then
        return nil
    end

    local multipliers = {
        K = 1000,
        M = 1000000,
        B = 1000000000,
    }

    return number * (multipliers[suffix:upper()] or 1)
end

local function parseCatch(message)
    local plain = message:gsub("<[^>]+>", "")

    local playerName, details, weight, rarity = plain:match(
        "^%s*(.-)%s+obtained%s+(.+)%s+%(([^()]+)%)"
        .. "%s+with%s+a%s+1%s+in%s+([%d%.]+[KkMmBb]?)"
    )

    -- Format item tanpa berat.
    if not playerName then
        playerName, details, rarity = plain:match(
            "^%s*(.-)%s+obtained%s+(.+)%s+with%s+a%s+1%s+in%s+([%d%.]+[KkMmBb]?)"
        )
    end

    if not playerName then
        return nil
    end

    playerName = trim(playerName)
    details = trim(details)

    if details:sub(1, 3):lower() == "an " then
        details = trim(details:sub(4))
    elseif details:sub(1, 2):lower() == "a " then
        details = trim(details:sub(3))
    end

    local mutation
    local big = false
    local shiny = false

    while details ~= "" do
        local lowered = details:lower()
        local matched = false

        if lowered:sub(1, 4) == "big " then
            big = true
            details = trim(details:sub(5))
            matched = true

        elseif lowered:sub(1, 6) == "shiny " then
            shiny = true
            details = trim(details:sub(7))
            matched = true

        else
            -- Pertahankan nama ikan asli yang sudah dikenal.
            if classifyFish(details) ~= "Unknown" then
                break
            end

            for _, name in ipairs(MUTATIONS) do
                local prefix = name:lower() .. " "

                if lowered:sub(1, #prefix) == prefix then
                    mutation = name
                    details = trim(details:sub(#prefix + 1))
                    matched = true
                    break
                end
            end
        end

        if not matched then
            break
        end
    end

    if details == "" then
        return nil
    end

    local weightNumber = weight and trim(weight):match(
        "^([%d%.]+[KkMmBb]?)%s*[Kk][Gg]$"
    )

    return {
        player_name = playerName,
        fish_name = details,
        mutation = mutation,
        big = big,
        shiny = shiny,
        weight_raw = weight,
        weight_kg = weightNumber and expandNumber(weightNumber),
        rarity_raw = "1 in " .. rarity,
        rarity_denominator = expandNumber(rarity),
        raw_message = plain,
    }
end

local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local TextChatService = game:GetService("TextChatService")

local player = Players.LocalPlayer
if not player then
    error("[Fish Logger] Jalankan dari sisi pemain/client.")
end

local playerGui = player:WaitForChild("PlayerGui", 15)
if not playerGui then
    error("[Fish Logger] PlayerGui tidak tersedia.")
end

do
    local oldReport = playerGui:FindFirstChild("DNA_ReadOnly_Report")
    if oldReport then oldReport:Destroy() end
end

local oldGui = playerGui:FindFirstChild("FishCatchLoggerPanel")
if oldGui then
    oldGui:Destroy()
end

local gui = Instance.new("ScreenGui")
gui.Name = "FishCatchLoggerPanel"
gui.ResetOnSpawn = false
gui.DisplayOrder = 100

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(340, 300)
frame.Position = UDim2.new(0.5, 0, 0.5, 0)
frame.AnchorPoint = Vector2.new(0.5, 0.5)
frame.BackgroundColor3 = Color3.fromRGB(27, 30, 39)
frame.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -56, 0, 36)
title.Position = UDim2.fromOffset(12, 0)
title.BackgroundTransparency = 1
title.TextColor3 = Color3.new(1, 1, 1)
title.TextSize = 16
title.Font = Enum.Font.SourceSansBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Text = "DNA logger V3 | antrean + laporan"
title.Parent = frame

local body = Instance.new("ScrollingFrame")
body.Position = UDim2.fromOffset(8, 38)
body.Size = UDim2.new(1, -16, 1, -46)
body.BackgroundTransparency = 1
body.BorderSizePixel = 0
body.ScrollBarThickness = 5
body.ScrollingDirection = Enum.ScrollingDirection.Y
body.AutomaticCanvasSize = Enum.AutomaticSize.Y
body.CanvasSize = UDim2.new()
body.Parent = frame

local layout = Instance.new("UIListLayout")
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Padding = UDim.new(0, 8)
layout.Parent = body

local order = 0

local function ordered(item)
    order = order + 1
    item.LayoutOrder = order
    item.Parent = body
    return item
end

local function label(text)
    local item = Instance.new("TextLabel")
    item.Size = UDim2.new(1, -12, 0, 22)
    item.AutomaticSize = Enum.AutomaticSize.Y
    item.BackgroundTransparency = 1
    item.TextColor3 = Color3.fromRGB(235, 235, 240)
    item.Font = Enum.Font.SourceSans
    item.TextSize = 14
    item.TextWrapped = true
    item.TextXAlignment = Enum.TextXAlignment.Left
    item.TextYAlignment = Enum.TextYAlignment.Top
    item.Text = text
    return ordered(item)
end

label("webhook JSON: nama_pemain, nama_ikan, kelangkaan, mutasi, shiny, big")

local urlBox = Instance.new("TextBox")
urlBox.Size = UDim2.new(1, -12, 0, 36)
urlBox.BackgroundColor3 = Color3.fromRGB(45, 49, 61)
urlBox.TextColor3 = Color3.new(1, 1, 1)
urlBox.TextSize = 14
urlBox.ClearTextOnFocus = false
urlBox.PlaceholderText = "URL webhook HTTPS"
urlBox.Text = ""
urlBox.TextTruncate = Enum.TextTruncate.AtEnd
ordered(urlBox)

local saveFile = "fish_logger_webhook_settings.json"
local autoSaveUrl = false
local persistenceReady = type(readfile) == "function"
    and type(writefile) == "function"

local saveButton = Instance.new("TextButton")
saveButton.Size = UDim2.new(1, -12, 0, 34)
saveButton.TextColor3 = Color3.new(1, 1, 1)
saveButton.TextSize = 14
ordered(saveButton)

local saveNotice = label(
    "Auto-save hanya menyimpan URL; koneksi dan kirim tetap OFF saat mulai."
)

local function refreshSaveButton()
    saveButton.Text = "Auto-save URL: "
        .. (autoSaveUrl and "ON" or "OFF")

    saveButton.BackgroundColor3 = autoSaveUrl
        and Color3.fromRGB(35, 112, 78)
        or Color3.fromRGB(130, 52, 52)
end

local function persistUrl()
    if not persistenceReady then
        return false
    end

    return pcall(function()
        writefile(saveFile, HttpService:JSONEncode({
            auto_save = autoSaveUrl,
            url = autoSaveUrl and trim(urlBox.Text) or "",
        }))
    end)
end

-- Muat URL hanya jika sebelumnya auto-save diaktifkan.
if persistenceReady then
    local ok, saved = pcall(function()
        return HttpService:JSONDecode(readfile(saveFile))
    end)

    if ok
        and type(saved) == "table"
        and saved.auto_save == true
        and type(saved.url) == "string" then

        autoSaveUrl = true
        urlBox.Text = saved.url
        saveNotice.Text = "URL lokal dimuat. Koneksi dan kirim tetap OFF."
    end
else
    saveNotice.Text =
        "Auto-save tidak tersedia: readfile/writefile tidak didukung."
end

refreshSaveButton()

saveButton.Activated:Connect(function()
    if not persistenceReady then
        saveNotice.Text =
            "Tidak bisa auto-save di lingkungan ini. URL hanya ada di memori sesi."
        return
    end

    if not autoSaveUrl then
        local url = trim(urlBox.Text)

        if not url:match("^https://[^%s]+$") then
            saveNotice.Text =
                "Isi URL HTTPS yang valid sebelum mengaktifkan auto-save."
            return
        end
    end

    local previous = autoSaveUrl
    autoSaveUrl = not autoSaveUrl

    if not persistUrl() then
        autoSaveUrl = previous
        refreshSaveButton()
        saveNotice.Text =
            "Gagal menyimpan pengaturan. Status tidak diubah; file lama mungkin masih ada."
        return
    end

    refreshSaveButton()

    saveNotice.Text = autoSaveUrl
        and "ON: URL disimpan lokal sebagai teks biasa. Hindari perangkat bersama."
        or "OFF: URL dikosongkan dari file pengaturan; URL panel tetap untuk sesi ini."
end)

local saveVersion = 0

urlBox:GetPropertyChangedSignal("Text"):Connect(function()
    saveVersion = saveVersion + 1
    local version = saveVersion

    if not autoSaveUrl then
        return
    end

    task.delay(0.6, function()
        if version ~= saveVersion
            or not autoSaveUrl
            or not gui.Parent then
            return
        end

        local url = trim(urlBox.Text)

        if url == "" or url:match("^https://[^%s]+$") then
            if persistUrl() then
                saveNotice.Text =
                    "URL lokal diperbarui. Pengiriman tetap dikendalikan tombol kirim."
            else
                saveNotice.Text =
                    "Gagal memperbarui URL lokal; file mungkin masih berisi URL sebelumnya."
            end
        else
            saveNotice.Text =
                "URL belum valid; file lokal belum diperbarui."
        end
    end)
end)

local masterButton = Instance.new("TextButton")
masterButton.Size = UDim2.new(1, -12, 0, 36)
masterButton.BackgroundColor3 = Color3.fromRGB(130, 52, 52)
masterButton.TextColor3 = Color3.new(1, 1, 1)
masterButton.TextSize = 15
masterButton.Text = "Koneksi utama: OFF"
ordered(masterButton)

local actionRow = Instance.new("Frame")
actionRow.Size = UDim2.new(1, -12, 0, 34)
actionRow.BackgroundTransparency = 1
ordered(actionRow)

local function button(text, x, width)
    local item = Instance.new("TextButton")
    item.Position = UDim2.new(x, 0, 0, 0)
    item.Size = UDim2.new(width, -4, 1, 0)
    item.BackgroundColor3 = Color3.fromRGB(55, 92, 150)
    item.TextColor3 = Color3.new(1, 1, 1)
    item.TextSize = 14
    item.TextWrapped = true
    item.Text = text
    item.Parent = actionRow
    return item
end

local testButton = button("Tes webhook", 0, 0.5)
local toggleButton = button("kirim: off", 0.5, 0.5)
toggleButton.BackgroundColor3 = Color3.fromRGB(130, 52, 52)

local function updateSendButton(isOn)
    toggleButton.Text = isOn and "kirim: on" or "kirim: off"
    toggleButton.BackgroundColor3 = isOn
        and Color3.fromRGB(35, 112, 78)
        or Color3.fromRGB(130, 52, 52)
end

label("filter tangkapan dan webhook")

local filters = Instance.new("Frame")
filters.Size = UDim2.new(1, -12, 0, 70)
filters.BackgroundTransparency = 1
ordered(filters)

local grid = Instance.new("UIGridLayout")
grid.CellSize = UDim2.new(0.5, -4, 0, 32)
grid.CellPadding = UDim2.fromOffset(6, 6)
grid.SortOrder = Enum.SortOrder.LayoutOrder
grid.Parent = filters

for index, rarity in ipairs(RARITY_ORDER) do
    local key = rarity
    local displayName = key == "Legendary" and "legend" or key:lower()

    local filter = Instance.new("TextButton")
    filter.LayoutOrder = index
    filter.TextColor3 = Color3.new(1, 1, 1)
    filter.TextSize = 14
    filter.TextWrapped = true
    filter.Parent = filters

    local function refresh()
        filter.Text = displayName
            .. (selectedRarities[key] and " : on" or " : off")

        filter.BackgroundColor3 = selectedRarities[key]
            and Color3.fromRGB(35, 112, 78)
            or Color3.fromRGB(66, 66, 73)
    end

    filter.Activated:Connect(function()
        selectedRarities[key] = not selectedRarities[key]
        refresh()
    end)

    refresh()
end

label("Status dan tangkapan terakhir:")

local statusLabel = label("Panel siap; menunggu listener.")
local deliveryLabel = label("Webhook: belum ada pengiriman di sesi ini.")
local lastLabel = label("Belum ada tangkapan yang terbaca.")

label("Filter hanya untuk 4 rarity di atas; tangkapan Unknown tetap diteruskan.")

local function setDeliveryStatus(text)
    if deliveryLabel.Parent then
        deliveryLabel.Text = "Webhook: " .. text
    end
end

local function setStatus(text)
    if statusLabel.Parent then
        statusLabel.Text = text
    end
end

local function resizePanel()
    local camera = workspace.CurrentCamera

    if camera then
        local size = camera.ViewportSize

        frame.Size = UDim2.fromOffset(
            math.min(340, math.max(180, size.X - 24)),
            math.min(300, math.max(130, size.Y - 48))
        )
    end
end

resizePanel()
gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(resizePanel)

local enabled = false
local activeUrl = nil
local sending = false
local masterEnabled = false
local stoppedGeneration = 0
local disposed = false
local connection = nil
local connectionKey = "__FishCatchLoggerConnection"

local function readUrl()
    local url = trim(urlBox.Text)

    if not url:match("^https://[^%s]+$") then
        return nil, "Masukkan URL HTTPS tanpa spasi."
    end

    return url
end

local function transport()
    if type(request) == "function" then
        return request
    end

    if type(http_request) == "function" then
        return http_request
    end

    if type(syn) == "table" and type(syn.request) == "function" then
        return syn.request
    end

    return nil
end

-- Message identity, NOT fish/time proximity, is the deduplication key.
-- Hex encoding is lossless; never truncate IDs or merge similar catches.
local missingSourceIds = 0
local function sourceEventId(message)
    local ok, messageId = pcall(function() return message.MessageId end)
    if not ok or type(messageId) ~= "string" or messageId == "" then
        return nil
    end
    local serverId = game.JobId
    if type(serverId) ~= "string" or serverId == "" then return nil end
    local function hex(value)
        return (value:gsub(".", function(char)
            return string.format("%02x", string.byte(char))
        end))
    end
    if 12 + 2 * (#serverId + #messageId) > 200 then return nil end
    return "dna-msg-v1:" .. hex(serverId) .. ":" .. hex(messageId)
end

-- DNA DIAGNOSTIC 20261124 r1: local observations only, no webhook changes.
-- Per-run rotating files; retains up to 400 parsed catch observations.
local diagnosticRun = HttpService:GenerateGUID(false)
local diagnosticPrefix = "dna_diag_" .. diagnosticRun
local diagnosticRows = {}
local diagnosticSequence = 0
local diagnosticWarned = false
local function diagnosticValue(object, key)
    local ok, value = pcall(function() return object[key] end)
    if not ok or value == nil then return nil end
    return tostring(value):sub(1, 1500)
end
-- Customer trial: skip only the observed Global Alerts channel.
-- Unknown/unavailable channel names retain the original behavior.
local skippedGlobalAlerts = 0
local function isGlobalAlertsMessage(message)
    local ok, name = pcall(function()
        return message.TextChannel.Name
    end)
    return ok and name == "Global Alerts"
end
local function recordCatchDiagnostic(catch, message, tier)
    -- Diagnostic failures must never interrupt the existing scoring/delivery path.
    local ok, problem = pcall(function()
        local channel = nil
        local source = nil
        pcall(function() channel = message.TextChannel end)
        pcall(function() source = message.TextSource end)
        local timestamp = nil
        pcall(function() timestamp = message.Timestamp.UnixTimestampMillis end)
        diagnosticSequence = diagnosticSequence + 1
        local row = {
            sequence = diagnosticSequence,
            observed_utc_ms = DateTime.now().UnixTimestampMillis,
            message_utc_ms = timestamp,
            logger_run = diagnosticRun,
            observer_name = player.Name,
            observer_user_id = player.UserId,
            roblox_server = game.JobId,
            roblox_place_id = game.PlaceId,
            message_id = diagnosticValue(message, "MessageId"),
            event_id = sourceEventId(message),
            channel_name = diagnosticValue(channel, "Name"),
            source_user_id = diagnosticValue(source, "UserId"),
            raw_text = diagnosticValue(message, "Text"),
            plain_text = tostring(catch.raw_message or ""):sub(1, 1500),
            player_name = catch.player_name,
            fish = catch.fish_name,
            mutation = catch.mutation,
            big = catch.big,
            shiny = catch.shiny,
            weight_raw = catch.weight_raw,
            rarity_raw = catch.rarity_raw,
            classified_rarity = tier,
            logger_variant = "DNA_CUSTOMER_SKIP_GLOBAL_ALERTS_20261125_R1",
            channel_policy = "SKIP_GLOBAL_ALERTS",
            channel_allows = not isGlobalAlertsMessage(message),
            channel_block_reason = isGlobalAlertsMessage(message) and "GLOBAL_ALERTS_SKIPPED" or nil,
            filter_allows = tier == "Unknown" or selectedRarities[tier] == true,
            sending_enabled = enabled,
            destination_configured = activeUrl ~= nil,
        }
        table.insert(diagnosticRows, row)
        if #diagnosticRows > 400 then table.remove(diagnosticRows, 1) end
        if type(writefile) ~= "function" or type(readfile) ~= "function" then
            error("Diagnostic needs readfile/writefile")
        end
        local filename = diagnosticPrefix .. (diagnosticSequence % 2 == 0 and "_a.json" or "_b.json")
        local encoded = HttpService:JSONEncode({
            format = "DNA_DIAGNOSTIC_V1",
            logger_run = diagnosticRun,
            sequence = diagnosticSequence,
            observations = diagnosticRows,
        })
        writefile(filename, encoded)
        if readfile(filename) ~= encoded then error("Diagnostic readback mismatch") end
    end)
    if not ok and not diagnosticWarned then
        diagnosticWarned = true
        warn("DNA diagnostic file failed; existing catch delivery unchanged: " .. tostring(problem))
    end
end
warn("DNA DIAGNOSTIC r1 enabled. Local files: " .. diagnosticPrefix .. "_a.json / _b.json")

local function makeCatchPayload(catch, tier, eventId)
    return {
        event_id = eventId,
        nama_pemain = catch.player_name,
        nama_ikan = catch.fish_name,
        kelangkaan = tier,
        mutasi = catch.mutation or "",
        shiny = catch.shiny,
        big = catch.big,
    }
end

-- DNA delivery v2 TEST: local outbox, two verified rotating snapshots.
-- TEST CANDIDATE: requires DNA_DELIVERY_V2 + DNA_CLOCK_CONTEXT_V1. Never use the production endpoint yet.
-- Run only ONE logger instance per device/workspace.
local OUTBOX_FILES = {"dna_candidate_v3_a.json", "dna_candidate_v3_b.json"}
local OUTBOX_LIMIT = 20000
local MAX_SNAPSHOT_BYTES = 12 * 1024 * 1024
local ledger = {version = 3, sequence = 0, jobs = {}, confirmed = 0, rejected = 0}
local ledgerLoaded = false
local ledgerBusy = false
local storageHealthy = false
local storageNotice = "Belum diperiksa"
local captureFailures = 0
local batchLimit = 50

local function destinationOf(url)
    if type(url) ~= "string" then return nil end
    -- Save account destination ONLY, never the webhook token.
    return url:match("^(https://[^/]+/api/hooks/%d+)/[^/?#%s]+$")
end

local function lockLedger()
    while ledgerBusy do task.wait(0.02) end
    ledgerBusy = true
end

local function unlockLedger()
    ledgerBusy = false
end

local function countJobs()
    local pending, held = 0, 0
    for _, job in ipairs(ledger.jobs) do
        if job.state == "pending" then pending = pending + 1 else held = held + 1 end
    end
    return pending, held
end

local function showLedger(note)
    local pending, held = countJobs()
    setDeliveryStatus((note or "") .. " | menunggu " .. pending
        .. "; ditahan " .. held .. "; konfirmasi " .. ledger.confirmed
        .. "; gagal masuk antrean " .. captureFailures
        .. "; tanpa ID sumber " .. missingSourceIds
        .. (storageHealthy and " | file OK" or " | FILE BERMASALAH: " .. storageNotice))
end

local function validLedger(value)
    if type(value) ~= "table" or value.version ~= 3
        or type(value.sequence) ~= "number" or value.sequence < 0
        or value.sequence % 1 ~= 0 or type(value.jobs) ~= "table"
        or #value.jobs > OUTBOX_LIMIT then return false end
    local seen = {}
    for _, job in ipairs(value.jobs) do
        if type(job) ~= "table" or type(job.id) ~= "string"
            or job.id == "" or #job.id > 200 or seen[job.id]
            or type(job.destination) ~= "string"
            or not job.destination:match("^https://[^/]+/api/hooks/%d+$")
            or type(job.payload) ~= "table"
            or job.payload.event_id ~= job.id
            or (job.state ~= "pending" and job.state ~= "rejected") then return false end
        seen[job.id] = true
    end
    return true
end

-- Call with ledger lock held. Both snapshots are initialized before any sends.
local function persistLedger()
    local candidate = {
        version = 3, sequence = ledger.sequence + 1, jobs = ledger.jobs,
        confirmed = ledger.confirmed, rejected = ledger.rejected,
    }
    local ok, problem = pcall(function()
        local encoded = HttpService:JSONEncode(candidate)
        if #encoded > MAX_SNAPSHOT_BYTES then error("OUTBOX_SIZE_LIMIT") end
        local slot = candidate.sequence % 2 + 1
        writefile(OUTBOX_FILES[slot], encoded)
        if readfile(OUTBOX_FILES[slot]) ~= encoded then error("READBACK_MISMATCH") end
        ledger.sequence = candidate.sequence
    end)
    storageHealthy = ok
    storageNotice = ok and "OK" or "Tulis/verifikasi file gagal; pengiriman dijeda"
    return ok
end

local function loadLedger()
    if type(readfile) ~= "function" or type(writefile) ~= "function"
        or type(isfile) ~= "function" then
        storageNotice = "Perlu readfile, writefile dan isfile; tidak beralih diam-diam ke memori"
        return false
    end
    local candidates = {}
    local anyExists = false
    for _, name in ipairs(OUTBOX_FILES) do
        local existsOK, exists = pcall(isfile, name)
        if not existsOK then storageNotice = "Pemeriksaan file gagal"; return false end
        if exists then
            anyExists = true
            local ok, value = pcall(function()
                local text = readfile(name)
                if #text > MAX_SNAPSHOT_BYTES then error("FILE_TOO_LARGE") end
                return HttpService:JSONDecode(text)
            end)
            if ok and validLedger(value) then table.insert(candidates, value) end
        end
    end
    if anyExists and #candidates == 0 then
        storageNotice = "Kedua snapshot tidak dapat dibaca; jangan hapus file"
        return false
    end
    if #candidates > 0 then
        table.sort(candidates, function(a,b) return a.sequence > b.sequence end)
        ledger = candidates[1]
        ledger.confirmed = tonumber(ledger.confirmed) or 0
        ledger.rejected = tonumber(ledger.rejected) or 0
        for _, job in ipairs(ledger.jobs) do job.readyAt = 0 end
    end
    ledgerLoaded = true
    -- Verify that recovery AND fresh writes work before starting HTTP.
    if not persistLedger() then return false end
    if not persistLedger() then return false end
    return true
end

local function ensureLedger()
    if not ledgerLoaded then return loadLedger() end
    if not storageHealthy then return persistLedger() end
    return true
end

local function safeReason(value)
    -- Reason is shown locally; URLs and credentials are never included intentionally.
    local text = tostring(value or "Tanpa alasan")
    text = text:gsub("https?://%S+", "[URL disembunyikan]")
    return text:sub(1, 180)
end

-- Capture context is immutable once attached to an outbox entry.
-- The signed snapshot authenticates server session facts, NOT the truth of a catch.
local clockContext = nil
local CLOCK_MAX_AGE = 120

local function captureTiming(url)
    local context = clockContext
    if not context or context.url ~= url then return nil, "Jam/sesi server belum tersinkron" end
    local now = os.clock()
    local age = now - context.midpoint
    if age < 0 or age > CLOCK_MAX_AGE then return nil, "Acuan jam server kedaluwarsa" end
    local uncertainty = context.uncertainty + age * 0.001 + 0.05
    if uncertainty > 2 then return nil, "Ketidakpastian jam terlalu besar" end
    return {
        captured_at = context.serverTime + age,
        individual_session_id = context.individual or 0,
        group_session_id = context.group or 0,
        context_ticket = context.ticket,
        capture_uncertainty = uncertainty,
    }
end

task.spawn(function()
    while not disposed do
        if masterEnabled and enabled and activeUrl then
            local url = activeUrl
            local sent = os.clock()
            local ok, response = pcall(function()
                local sender = transport()
                if not sender then error("NO_TRANSPORT") end
                return sender({Url = url, Method = "POST",
                    Headers = {["Content-Type"] = "application/json"},
                    Body = HttpService:JSONEncode({type = "timing_context"})})
            end)
            local received = os.clock()
            local code = ok and type(response) == "table" and tonumber(response.StatusCode or response.Status) or nil
            if code == 200 and type(response.Body) == "string" then
                local parsed, context = pcall(function() return HttpService:JSONDecode(response.Body) end)
                local rtt = received - sent
                if parsed and type(context) == "table" and context.protocol == "DNA_CLOCK_CONTEXT_V1"
                    and type(context.server_time) == "number" and type(context.context_ticket) == "string"
                    and rtt >= 0 and rtt <= 3.5 and activeUrl == url and enabled then
                    clockContext = {url = url, serverTime = context.server_time,
                        midpoint = (sent + received) / 2, uncertainty = rtt / 2,
                        ticket = context.context_ticket,
                        individual = tonumber(context.individual_session_id),
                        group = tonumber(context.group_session_id)}
                end
            end
        end
        task.wait(2)
    end
end)

-- Integrated diagnostics: reads the in-memory outbox under its existing lock.
-- This button makes NO HTTP requests and does not write/change queued jobs.
do
    local inspectButton = Instance.new("TextButton")
    inspectButton.Size = UDim2.new(1, -12, 0, 36)
    inspectButton.BackgroundColor3 = Color3.fromRGB(45, 65, 95)
    inspectButton.TextColor3 = Color3.new(1, 1, 1)
    inspectButton.TextSize = 14
    inspectButton.Text = "Periksa antrean / Perbarui laporan"
    ordered(inspectButton)

    local hideButton = Instance.new("TextButton")
    hideButton.Size = UDim2.new(1, -12, 0, 30)
    hideButton.BackgroundColor3 = Color3.fromRGB(45, 49, 61)
    hideButton.TextColor3 = Color3.new(1, 1, 1)
    hideButton.TextSize = 14
    hideButton.Text = "Sembunyikan laporan antrean"
    ordered(hideButton)
    hideButton.Visible = false

    local details = label("")
    details.Visible = false

    inspectButton.Activated:Connect(function()
        local lines = {"PEMERIKSA ANTREAN - BACA SAJA"}
        lockLedger()
        if not ledgerLoaded then
            table.insert(lines, "Antrean belum selesai dimuat. Tunggu lalu periksa lagi. Jangan hapus file.")
        else
            local pending, held = countJobs()
            table.insert(lines, "Menunggu: " .. pending .. " | Ditahan: " .. held
                .. " | Konfirmasi server: " .. tostring(ledger.confirmed))
            table.insert(lines, "Konfirmasi server bukan otomatis berarti masuk skor.")
            table.insert(lines, storageHealthy and "Status penyimpanan logger: file OK"
                or ("Status penyimpanan logger: " .. storageNotice))
            local counts = {}
            for _, job in ipairs(ledger.jobs) do
                if job.state == "rejected" then
                    local reason = safeReason(job.reason or "Tanpa alasan")
                    counts[reason] = (counts[reason] or 0) + 1
                end
            end
            local sorted = {}
            for reason, count in pairs(counts) do
                table.insert(sorted, {reason = reason, count = count})
            end
            table.sort(sorted, function(a, b)
                if a.count == b.count then return a.reason < b.reason end
                return a.count > b.count
            end)
            for _, item in ipairs(sorted) do
                table.insert(lines, item.count .. " kiriman: " .. item.reason)
            end
            if held == 0 then table.insert(lines, "Tidak ada kiriman ditahan pada antrean ini.") end
        end
        unlockLedger()
        details.Text = table.concat(lines, "\n\n")
        details.Visible = true
        hideButton.Visible = true
    end)

    hideButton.Activated:Connect(function()
        details.Visible = false
        hideButton.Visible = false
    end)
end

local function postContent(url, content, isTest, catchPayload)
    if disposed or not masterEnabled then
        setDeliveryStatus("Koneksi utama OFF; belum merekam tangkapan baru.")
        return
    end
    local destination = destinationOf(url)
    if not destination then
        captureFailures = captureFailures + (isTest and 0 or 1)
        setDeliveryStatus("Gunakan URL DNA /api/hooks/nomor/token. Token jangan dibagikan.")
        return
    end
    if isTest then
        task.spawn(function()
            local ok, response = pcall(function()
                local sender = transport()
                if not sender then error("NO_TRANSPORT") end
                return sender({Url = url, Method = "POST",
                    Headers = {["Content-Type"] = "application/json"},
                    Body = HttpService:JSONEncode({content = content})})
            end)
            local code = ok and type(response) == "table"
                and tonumber(response.StatusCode or response.Status) or nil
            showLedger("Tes HTTP " .. tostring(code or "gagal") .. "; bukan bukti tangkapan tersimpan")
        end)
        return
    end
    if type(catchPayload) ~= "table" then
        captureFailures = captureFailures + 1
        showLedger("Payload tidak valid; belum diantrekan")
        return
    end
    catchPayload.event_id = catchPayload.event_id or HttpService:GenerateGUID(false)
    local timing, timingProblem = captureTiming(url)
    if timing then catchPayload.delivery_timing = timing end
    lockLedger()
    local ready = ensureLedger()
    if ready then
        for _, existing in ipairs(ledger.jobs) do
            if existing.destination == destination and existing.id == catchPayload.event_id then
                showLedger("Pesan sumber sama; sudah ada di antrean, tidak ditambah lagi")
                unlockLedger()
                return
            end
        end
    end
    if not ready or #ledger.jobs >= OUTBOX_LIMIT then
        captureFailures = captureFailures + 1
        showLedger(ready and "BATAS antrean tercapai; tangkapan ini belum disimpan" or "FILE gagal; tangkapan ini belum disimpan")
        unlockLedger()
        return
    end
    table.insert(ledger.jobs, {
        id = catchPayload.event_id, destination = destination,
        payload = catchPayload, state = timing and "pending" or "rejected", attempts = 0, readyAt = 0,
        reason = timingProblem, captured_local_utc = DateTime.now().UnixTimestampMillis / 1000,
    })
    local saved = persistLedger()
    showLedger(saved and (timing and "Tangkapan + sesi asal disimpan" or ("DITAHAN: " .. tostring(timingProblem))) or "Tangkapan baru masih di memori; jangan tutup")
    unlockLedger()
end

-- One worker, with network outside the file lock.
task.spawn(function()
    lockLedger()
    ensureLedger()
    showLedger("Outbox diperiksa; aktifkan koneksi dan kirim untuk melanjutkan")
    unlockLedger()
    while not disposed do
        local jobs = {}
        local requestUrl = nil
        if masterEnabled and enabled and activeUrl then
            lockLedger()
            if ensureLedger() then
                local destination = destinationOf(activeUrl)
                requestUrl = activeUrl
                for _, job in ipairs(ledger.jobs) do
                    if job.state == "pending" and job.destination == destination
                        and (tonumber(job.readyAt) or 0) <= os.time() and #jobs < batchLimit then
                        table.insert(jobs, job)
                    end
                end
            end
            unlockLedger()
        end
        if #jobs == 0 then
            task.wait(0.2)
        else
            local catches = {}
            for _, job in ipairs(jobs) do table.insert(catches, job.payload) end
            local ok, response = pcall(function()
                local sender = transport()
                if not sender then error("NO_TRANSPORT") end
                return sender({Url = requestUrl, Method = "POST",
                    Headers = {["Content-Type"] = "application/json"},
                    Body = HttpService:JSONEncode({protocol = "DNA_DELIVERY_V2", catches = catches})})
            end)
            local code = ok and type(response) == "table"
                and tonumber(response.StatusCode or response.Status) or nil
            local decoded = nil
            if ok and type(response) == "table" and type(response.Body) == "string" then
                local parsed, value = pcall(function() return HttpService:JSONDecode(response.Body) end)
                if parsed and type(value) == "table" then decoded = value end
            end
            lockLedger()
            local resultsById = {}
            local protocolOK = code and code >= 200 and code < 300 and decoded
                and decoded.protocol == "DNA_DELIVERY_V2" and type(decoded.results) == "table"
            if protocolOK then
                -- Duplicate response IDs invalidate that ID's acknowledgement.
                for _, result in ipairs(decoded.results) do
                    if type(result) == "table" and type(result.event_id) == "string" then
                        if resultsById[result.event_id] ~= nil then
                            resultsById[result.event_id] = false
                        else
                            resultsById[result.event_id] = result
                        end
                    end
                end
            end
            local completed = {}
            local lastReason = ""
            for _, job in ipairs(jobs) do
                local result = protocolOK and resultsById[job.id] or nil
                if result and (result.status == "accepted" or result.status == "duplicate") then
                    ledger.confirmed = ledger.confirmed + 1
                    local timed = result.timing
                    if type(timed) == "table" and (timed.individual_decision == "COUNT" or timed.group_decision == "COUNT") then
                        completed[job.id] = true
                    else
                        job.state = "rejected"
                        job.reason = safeReason("Tersimpan server; perlu diperiksa: " .. tostring(type(timed) == "table" and timed.individual_decision or "NO_TIMING_ACK") .. "/" .. tostring(type(timed) == "table" and timed.group_decision or "NO_TIMING_ACK"))
                        ledger.rejected = ledger.rejected + 1
                        lastReason = job.reason
                    end
                elseif result and (result.status == "rejected" or result.status == "ignored") then
                    -- Keep rejected payloads for audit/correction. Never count them as scored.
                    job.state = "rejected"
                    job.reason = safeReason(result.error or result.code)
                    ledger.rejected = ledger.rejected + 1
                    lastReason = job.reason
                else
                    job.attempts = (tonumber(job.attempts) or 0) + 1
                    job.readyAt = os.time() + math.min(30, 2 ^ math.min(job.attempts, 5)) + math.random(0, 2)
                    if result then lastReason = safeReason(result.error or result.code) end
                end
            end
            for i = #ledger.jobs, 1, -1 do
                if completed[ledger.jobs[i].id] then table.remove(ledger.jobs, i) end
            end
            local saved = persistLedger()
            if not saved then
                showLedger("Konfirmasi belum tersimpan ke file; HTTP dijeda sampai file pulih")
            elseif not protocolOK then
                showLedger("HTTP " .. tostring(code or "gagal koneksi") .. "; perlu server V2; antrean dipertahankan")
            else
                showLedger(lastReason ~= "" and ("Ditahan: " .. lastReason) or "Hasil tiap tangkapan diproses")
            end
            unlockLedger()
        end
    end
end)

testButton.Activated:Connect(function()
    local url, err = readUrl()

    if not url then
        setStatus(err)
        return
    end

    postContent(
        url,
        "[TEST] Fish Catch Logger: tes koneksi, bukan tangkapan ikan.",
        true
    )
end)

toggleButton.Activated:Connect(function()
    if not masterEnabled then
        setStatus("Aktifkan koneksi utama dulu.")
        return
    end

    if enabled then
        stoppedGeneration = stoppedGeneration + 1
        enabled = false
        activeUrl = nil
        updateSendButton(false)

        setStatus(
            "Pengiriman berikutnya dinonaktifkan. "
            .. "Request yang berjalan tidak dibatalkan."
        )
        return
    end

    local url, err = readUrl()

    if not url then
        setStatus(err)
        return
    end

    if not transport() then
        setStatus("Fungsi HTTP request tidak tersedia.")
        return
    end

    activeUrl = url
    enabled = true
    updateSendButton(true)
    setStatus("Otomatis aktif untuk pesan baru yang berhasil dibaca.")
end)

urlBox:GetPropertyChangedSignal("Text"):Connect(function()
    stoppedGeneration = stoppedGeneration + 1
    enabled = false
    activeUrl = nil
    updateSendButton(false)
end)

local function sendCatch(catch, message)
    if disposed or not masterEnabled then
        return
    end

    local rarityCategory = classifyFish(catch.fish_name)
    recordCatchDiagnostic(catch, message, rarityCategory)

    if isGlobalAlertsMessage(message) then
        skippedGlobalAlerts = skippedGlobalAlerts + 1
        setStatus("UJI PELANGGAN: Global Alerts dilewati; " .. skippedGlobalAlerts
            .. " pesan. Pesan biasa tetap diproses. Antrean lama tidak diubah.")
        return
    end

    if rarityCategory ~= "Unknown"
        and not selectedRarities[rarityCategory] then
        setStatus(
            "Tangkapan dilewati oleh filter rarity: " .. rarityCategory
        )
        return
    end

    lastLabel.Text = catch.player_name
        .. " | " .. catch.fish_name
        .. " | " .. rarityCategory
        .. " | mutasi: " .. (catch.mutation or "-")
        .. " | " .. (catch.weight_raw or "tanpa berat")
        .. " | " .. catch.rarity_raw

    if enabled and activeUrl then
        local eventId = sourceEventId(message)
        if not eventId then
            missingSourceIds = missingSourceIds + 1
            -- Preserve catches when the game does not provide a usable source ID.
            -- This fallback cannot protect against repeated source notifications.
            setStatus("PERINGATAN: ID pesan sumber tidak tersedia; perlindungan sumber tidak berlaku untuk tangkapan ini.")
        end
        local payload = makeCatchPayload(catch, rarityCategory, eventId)
        postContent(activeUrl, catch.raw_message, false, payload)
    else
        setStatus("Tangkapan terbaca. Pengiriman otomatis masih OFF.")
    end
end

if _G[connectionKey] then
    pcall(function()
        _G[connectionKey]:Disconnect()
    end)

    _G[connectionKey] = nil
end

local function disconnectListener()
    if connection then
        local old = connection
        connection = nil
        old:Disconnect()

        if _G[connectionKey] == old then
            _G[connectionKey] = nil
        end
    end
end

local function stopMain()
    masterEnabled = false
    stoppedGeneration = stoppedGeneration + 1
    enabled = false
    activeUrl = nil

    disconnectListener()

    masterButton.Text = "Koneksi utama: OFF"
    masterButton.BackgroundColor3 = Color3.fromRGB(130, 52, 52)
    updateSendButton(false)

    setStatus(
        "OFF: listener terputus. "
        .. "Request yang sudah terkirim tidak dapat ditarik."
    )
end

local function startMain()
    if disposed or masterEnabled then
        return
    end

    local ok, result = pcall(function()
        return TextChatService.MessageReceived:Connect(function(message)
            if disposed or not masterEnabled then
                return
            end

            local text = message.Text

            if type(text) ~= "string" then
                return
            end

            local catch = parseCatch(text)

            if catch then
                sendCatch(catch, message)
            end
        end)
    end)

    if not ok then
        setStatus("Gagal menghubungkan listener. Koneksi tetap OFF.")
        return
    end

    connection = result
    _G[connectionKey] = connection
    masterEnabled = true

    masterButton.Text = "Koneksi utama: ON"
    masterButton.BackgroundColor3 = Color3.fromRGB(35, 112, 78)

    setStatus("Listener ON. Kirim otomatis masih OFF; aktifkan terpisah.")
end

masterButton.Activated:Connect(function()
    if masterEnabled then
        stopMain()
    else
        startMain()
    end
end)

gui.Destroying:Connect(function()
    disposed = true
    stopMain()
end)

setStatus("Koneksi utama OFF. Aktifkan untuk membaca pesan baru.")

local minimizeButton = Instance.new("TextButton")
minimizeButton.Name = "Minimize"
minimizeButton.Size = UDim2.new(0, 30, 0, 26)
minimizeButton.Position = UDim2.new(1, -36, 0, 6)
minimizeButton.BackgroundColor3 = Color3.fromRGB(55, 92, 150)
minimizeButton.TextColor3 = Color3.new(1, 1, 1)
minimizeButton.TextSize = 20
minimizeButton.Text = "-"
minimizeButton.ZIndex = 5
minimizeButton.Parent = frame

local restoreButton = Instance.new("TextButton")
restoreButton.Name = "Restore"
restoreButton.Size = UDim2.fromOffset(40, 40)
restoreButton.Position = UDim2.new(0, 10, 0.5, -20)
restoreButton.BackgroundColor3 = Color3.fromRGB(245, 246, 250)
restoreButton.BackgroundTransparency = 0.08
restoreButton.BorderSizePixel = 0
restoreButton.TextColor3 = Color3.fromRGB(25, 25, 30)
restoreButton.TextSize = 28
restoreButton.Text = "🐼"
restoreButton.ZIndex = 10
restoreButton.Visible = false
restoreButton.Parent = gui

local pandaCorner = Instance.new("UICorner")
pandaCorner.CornerRadius = UDim.new(1, 0)
pandaCorner.Parent = restoreButton

local pandaOutline = Instance.new("UIStroke")
pandaOutline.Color = Color3.fromRGB(210, 214, 225)
pandaOutline.Thickness = 1
pandaOutline.Parent = restoreButton

minimizeButton.Activated:Connect(function()
    frame.Visible = false
    restoreButton.Visible = true
    urlBox:ReleaseFocus()
end)

restoreButton.Activated:Connect(function()
    frame.Visible = true
    restoreButton.Visible = false
end)

-- Presence reports only. No key presses, clicks, movement, or anti-idle.
do
    local sourceId = "server:" .. tostring(game.JobId)
    if game.JobId == "" then sourceId = "client:" .. HttpService:GenerateGUID(false) end
    local dirty = true
    local lastAttempt = -100
    local wasReady = false
    local urlBefore = nil
    local presenceLabel = Instance.new("TextLabel")
    presenceLabel.BackgroundTransparency = 1
    presenceLabel.TextColor3 = Color3.fromRGB(166, 190, 210)
    presenceLabel.TextSize = 13
    presenceLabel.Font = Enum.Font.SourceSans
    presenceLabel.TextWrapped = true
    presenceLabel.Size = UDim2.new(1, -12, 0, 40)
    presenceLabel.Text = "Status pemain: OFF (aktifkan koneksi dan kirim)."
    ordered(presenceLabel)

    local joined = Players.PlayerAdded:Connect(function() dirty = true end)
    local left = Players.PlayerRemoving:Connect(function() dirty = true end)
    local displayConnections = {}
    local function watch(p)
        if displayConnections[p] then return end
        displayConnections[p] = p:GetPropertyChangedSignal("DisplayName"):Connect(function() dirty = true end)
    end
    for _, p in ipairs(Players:GetPlayers()) do watch(p) end
    local watchJoined = Players.PlayerAdded:Connect(watch)
    local watchLeft = Players.PlayerRemoving:Connect(function(p)
        local connection = displayConnections[p]
        if connection then connection:Disconnect(); displayConnections[p] = nil end
    end)
    gui.Destroying:Connect(function()
        joined:Disconnect(); left:Disconnect(); watchJoined:Disconnect(); watchLeft:Disconnect()
        for _, connection in pairs(displayConnections) do connection:Disconnect() end
    end)

    task.spawn(function()
        while not disposed do
            task.wait(0.5)
            local ready = masterEnabled and enabled and activeUrl ~= nil
            if ready and (not wasReady or urlBefore ~= activeUrl) then dirty = true end
            wasReady = ready
            if not ready then
                presenceLabel.Text = "Status pemain: OFF; laporan lama kedaluwarsa dalam 45 detik."
            elseif (dirty and os.clock() - lastAttempt >= 2) or os.clock() - lastAttempt >= 15 then
                lastAttempt = os.clock()
                dirty = false
                local url = activeUrl
                urlBefore = url
                local roster, seen = {}, {}
                for _, p in ipairs(Players:GetPlayers()) do
                    for _, name in ipairs({p.Name, p.DisplayName}) do
                        if type(name) == "string" and name ~= "" and not seen[name] then
                            seen[name] = true
                            table.insert(roster, name)
                        end
                    end
                end
                local ok, response = pcall(function()
                    local sender = transport()
                    if not sender then error("Transport tidak tersedia") end
                    return sender({Url = url, Method = "POST", Headers = {["Content-Type"] = "application/json"},
                        Body = HttpService:JSONEncode({type = "presence", source_id = sourceId, players = roster})})
                end)
                if disposed then break end
                if ready and enabled and masterEnabled and activeUrl == url then
                    local code = ok and type(response) == "table" and tonumber(response.StatusCode or response.Status) or nil
                    local parsed, report = false, nil
                    if code == 200 and type(response.Body) == "string" then
                        parsed, report = pcall(function() return HttpService:JSONDecode(response.Body) end)
                    end
                    if parsed and type(report) == "table" and report.presence == true then
                        presenceLabel.Text = "Status pemain: laporan server diterima; pembaruan tiap 15 detik."
                    else
                        presenceLabel.Text = "Status pemain: laporan gagal; akan dicoba lagi. Tangkapan memakai antrean terpisah."
                    end
                end
            end
        end
    end)
end

gui.Parent = playerGui

-- DNA Aurora diagnostic v1: local observations only.
-- Does not send HTTP requests, change catch payloads, or identify an activator.
do
    local ok, err = pcall(function()
        local running = true
        local links, watchedText, watchedCharacters = {}, {}, {}
        local rows = {}
        local panel = Instance.new("Frame")
        panel.Name = "DNAAuroraDiagnostic"
        panel.Size = UDim2.new(0, 340, 0, 220)
        panel.Position = UDim2.new(1, -350, 0, 65)
        panel.BackgroundColor3 = Color3.fromRGB(22, 25, 34)
        panel.Parent = gui

        local title = Instance.new("TextButton")
        title.Size = UDim2.new(1, 0, 0, 30)
        title.Text = "Aurora diagnostic: ON (klik untuk OFF)"
        title.TextSize = 14
        title.Parent = panel

        local output = Instance.new("TextBox")
        output.Position = UDim2.new(0, 5, 0, 35)
        output.Size = UDim2.new(1, -10, 1, -40)
        output.MultiLine = true
        output.ClearTextOnFocus = false
        output.TextEditable = false
        output.TextWrapped = true
        output.TextXAlignment = Enum.TextXAlignment.Left
        output.TextYAlignment = Enum.TextYAlignment.Top
        output.TextSize = 12
        output.TextColor3 = Color3.fromRGB(225, 230, 240)
        output.BackgroundTransparency = 1
        output.Parent = panel

        local function keep(connection)
            table.insert(links, connection)
            return connection
        end
        local function log(kind, text)
            if not running or disposed then return end
            text = tostring(text):gsub("[\r\n]", " "):sub(1, 350)
            local line = os.date("!%H:%M:%S") .. " UTC | " .. kind .. " | " .. text
            table.insert(rows, line)
            if #rows > 120 then table.remove(rows, 1) end
            output.Text = table.concat(rows, "\n")
            print("[DNA Aurora diagnostic] " .. line)
        end

        local pendingAurora = {}
        local lastAurora = {}
        local diagnosticSource = "server:" .. tostring(game.JobId)
        task.spawn(function()
            while not disposed do
                task.wait(0.5)
                if not running or not masterEnabled or not enabled or not activeUrl then
                    pendingAurora = {}
                elseif #pendingAurora > 0 then
                    local event = table.remove(pendingAurora, 1)
                    local destination = activeUrl
                    local sent, response = pcall(function()
                        local sender = transport()
                        if not sender then error("HTTP transport unavailable") end
                        return sender({Url = destination, Method = "POST",
                            Headers = {["Content-Type"] = "application/json"},
                            Body = HttpService:JSONEncode({type = "aurora_diagnostic",
                                event_id = event.id, source_id = diagnosticSource,
                                message = event.text})})
                    end)
                    local status = sent and type(response) == "table"
                        and tonumber(response.StatusCode or response.Status) or nil
                    local accepted = false
                    if status == 200 then
                        local parsed, body = pcall(function() return HttpService:JSONDecode(response.Body) end)
                        accepted = parsed and type(body) == "table" and body.aurora_diagnostic == true
                    end
                    if not disposed then
                        log(accepted and "WEB_ACCEPTED" or "WEB_FAILED",
                            accepted and "Diagnostik diterima server; pengaktif belum diketahui."
                                or "Diagnostik tidak terkonfirmasi. Tidak dicoba ulang; rekap tidak diubah.")
                    end
                end
            end
        end)
        local function queueAurora(text)
            if not running or not masterEnabled or not enabled or not activeUrl then
                log("WEB_SKIPPED", "Aktifkan koneksi utama dan kirim otomatis untuk laporan web.")
                return
            end
            local now = os.clock()
            if lastAurora[text] and now - lastAurora[text] < 15 then return end
            for key, at in pairs(lastAurora) do
                if now - at > 60 then lastAurora[key] = nil end
            end
            lastAurora[text] = now
            if #pendingAurora >= 10 then log("WEB_SKIPPED", "Antrean diagnostik penuh."); return end
            table.insert(pendingAurora, {id = HttpService:GenerateGUID(false), text = text:sub(1, 350)})
            log("WEB_QUEUED", "Laporan teks Aurora; bukan bukti identitas pengaktif.")
        end
        local function inspectText(object, initial)
            if not running then return end
            local text = object.Text
            if type(text) == "string" and text:lower():find("aurora", 1, true) then
                log(initial and "TEXT_PRESENT" or "TEXT_CHANGED", text)
                -- Existing inventory labels are not activation evidence.
                -- Only changed, visibly rendered text is reported to the web.
                if not initial and object.Visible then
                    local visible = true
                    local parent = object.Parent
                    while parent and parent ~= playerGui do
                        if parent:IsA("GuiObject") and not parent.Visible then visible = false end
                        if parent:IsA("ScreenGui") and not parent.Enabled then visible = false end
                        parent = parent.Parent
                    end
                    if visible then queueAurora(text) end
                end
            end
        end
        local function watchText(object, isNew)
            if object:IsDescendantOf(panel) then return end
            if not (object:IsA("TextLabel") or object:IsA("TextButton")) then return end
            if watchedText[object] then return end
            local connections = {}
            watchedText[object] = connections
            inspectText(object, not isNew)
            connections[1] = object:GetPropertyChangedSignal("Text"):Connect(function()
                inspectText(object, false)
            end)
            connections[2] = object.Destroying:Connect(function()
                for _, connection in ipairs(connections) do connection:Disconnect() end
                watchedText[object] = nil
            end)
        end
        local function watchCharacter(p, character)
            if watchedCharacters[character] then return end
            local connections = {}
            watchedCharacters[character] = connections
            local identity = p.Name .. " (#" .. tostring(p.UserId) .. ")"
            local function tool(object, kind)
                if object:IsA("Tool") then
                    log(kind, identity .. " | " .. object.Name .. " | NOT proof of activation")
                end
            end
            for _, object in ipairs(character:GetChildren()) do tool(object, "TOOL_PRESENT") end
            connections[1] = character.ChildAdded:Connect(function(object) tool(object, "TOOL_ADDED") end)
            connections[2] = character.ChildRemoved:Connect(function(object) tool(object, "TOOL_REMOVED") end)
            connections[3] = character.Destroying:Connect(function()
                for _, connection in ipairs(connections) do connection:Disconnect() end
                watchedCharacters[character] = nil
            end)
        end
        local playerLinks = {}
        local function watchPlayer(p)
            if playerLinks[p] then return end
            playerLinks[p] = p.CharacterAdded:Connect(function(character)
                watchCharacter(p, character)
            end)
            if p.Character then watchCharacter(p, p.Character) end
        end
        log("START", "Local only. Tool changes are clues, NOT activation proof. No rekap/webhook changes.")
        for _, object in ipairs(playerGui:GetDescendants()) do watchText(object) end
        keep(playerGui.DescendantAdded:Connect(function(object) watchText(object, true) end))
        for _, p in ipairs(Players:GetPlayers()) do watchPlayer(p) end
        keep(Players.PlayerAdded:Connect(watchPlayer))
        keep(Players.PlayerRemoving:Connect(function(p)
            if playerLinks[p] then playerLinks[p]:Disconnect(); playerLinks[p] = nil end
        end))
        keep(title.Activated:Connect(function()
            running = not running
            title.Text = running and "Aurora diagnostic: ON (klik untuk OFF)"
                or "Aurora diagnostic: OFF (klik untuk ON)"
            if running then log("RESUME", "New observations only; no catch data sent.") end
        end))
        gui.Destroying:Connect(function()
            running = false
            for _, connection in ipairs(links) do connection:Disconnect() end
            for _, connection in pairs(playerLinks) do connection:Disconnect() end
            for _, connections in pairs(watchedText) do
                for _, connection in ipairs(connections) do connection:Disconnect() end
            end
            for _, connections in pairs(watchedCharacters) do
                for _, connection in ipairs(connections) do connection:Disconnect() end
            end
        end)
    end)
    if not ok then warn("[DNA Aurora diagnostic] Initialization failed: " .. tostring(err)) end
end
