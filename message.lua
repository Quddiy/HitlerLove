if not game:IsLoaded() then
  game.Loaded:Wait()
end
task.wait(1) 
print("Due to optimization color output is disabled.")
local getupvalue = getupvalue or debug.getupvalue 
local getgenv = getgenv or (syn and syn.getgenv) or function() return _G end
local request = request or (syn and syn.request) or http_request or http and http.request
local makefolder = makefolder or (syn and syn.makefolder)
local isfile = isfile or (syn and syn.isfile)
local writefile = writefile or (syn and syn.writefile)
local getcustomasset = getcustomasset or (syn and syn.getcustomasset)
local LocalPlayer = game:GetService("Players").LocalPlayer
local gethui = gethui or get_hui or (syn and syn.gethui) or function(...) return LocalPlayer.PlayerGui end
local HttpService = game:GetService("HttpService")
_G.EXEC = _G.EXEC or 0
_G.EXEC += 1
if _G.EXEC > 1 then
  LocalPlayer:Kick("Do NOT try to inject it again!")
  error("", 0)
end
local bool_folder, res_folder = pcall(makefolder, "Arcanic")
_G.asset = nil
if bool_folder then
  local bool_file, res_file = pcall(isfile, "Arcanic/arcsrcplate.png")
  if bool_file then
  	if res_file then
  	  local bool_asset, res_asset = pcall(getcustomasset, "Arcanic/arcsrcplate.png")
  	  if bool_asset then
  	  	_G.asset = res_asset
  	  else
  	  	print("getcustomasset function is not supported by executor.")
  	  end
  	else
  	  local bool_wfile, res_wfile = pcall(writefile, "Arcanic/arcsrcplate.png", game:HttpGet("https://i.imageupload.app/6e3c4149ad8bfdfb4eee.png"))
  	  if bool_wfile then
  	  	local bool_asset, res_asset = pcall(getcustomasset, "Arcanic/arcsrcplate.png")
  	  	if bool_asset then
  	  	  _G.asset = res_asset
  	  	else
  	  	  print("getcustomasset function is not supported by executor.")
  	  	end
  	  else
  	  	print("writefile function is not supported by executor.")
  	  end
  	end
  else
  	print("isfile function is not supported by executor.")
  end
else 
  print("makefolder function is not supported by executor.")
end
local RunService = game:GetService("RunService")
local NetworkClient = game:GetService("NetworkClient")
local TeleportService = game:GetService("TeleportService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local VirtualUser = game:GetService("VirtualUser")
local Stats = game:GetService("Stats")
local API = ReplicatedStorage.API
local loader = require(ReplicatedStorage:WaitForChild("Fsys")).load
local UIManager = loader("UIManager")
local ClientData = loader("ClientData")
local InventoryDB = loader("InventoryDB")
local PetEntityManager = loader("PetEntityManager")
local InteriorsM = loader("InteriorsM")
local HouseClient = loader("HouseClient")
local PetActions = loader("PetActions")
local StateManagerClient = loader("StateManagerClient")
local LiveOpsTime = loader("LiveOpsTime")
local Calculator = require(ReplicatedStorage.new.modules.PetRecycler.PetRecyclerCalculator)
local AilmentsDB = require(ReplicatedStorage.new.modules.Ailments.AilmentsDB)
local StateDB = {
  total_fullgrowned = {},
  starter_value = ClientData.get("money") or 0,
}
local actual_pet = {
  unique = false,
  remote = false,
  model = false,
  wrapper = false,
  is_egg = false,
}
local farmed = {
  money = 0,
  pets_fullgrown = 0,
  ailments = 0,
  potions = 0,
  friendship_levels = 0,
  event_currency = 0,
  baby_ailments = 0,
  eggs_hatched = 0,
  time = 0,
  total_money = 0,
}
local Cooldown = {
  init_autofarm = 0,
  init_baby_autofarm = 0,
  init_auto_buy = 0,
  init_auto_recycle = 0,
  init_auto_trade = 0,
  init_lurebox_farm = 2,
  init_gift_autoopen = 0,
  init_auto_give_potion = 0,
  watchdog = 0,
  awaiting_currency_update = 0,
  daily_rewards_cooldown = 0,
  auto_neon = 15,
  auto_mega_neon = 20,
  Event = {
    marshmallow_autocollect = 0,
	daily_dice_cooldown = 0,
	daily_rewards_cooldown = 0,
	try_use_inventory_dices = 5,
	play_mochi_stump_minigame = 1
  },
}
local marshmallow = {
"{46dca2e4-1ac9-4859-942b-f1c80b6d070b}",
"{45f636ca-5b3b-43b7-ba2b-fe68568b6c41}",
"{bfbfac00-a715-44a6-a32d-b02fb4fc71d7}",
"{e838c521-7f7a-4307-b2a1-333a47485eaf}",
"{dda99337-dec1-4e4c-b10c-4cab4e29f014}",
"{65dff08c-c13a-4483-bc8e-b8246d2944f5}",
"{b12eacc6-a77c-408d-bf3d-3fa6ec22b864}",
"{b8af299f-f9e3-4c9b-8d9b-c90ab67e05ef}",
"{d53bcd3e-e8c5-46d5-814d-c531af19b313}",
"{ffbaad1b-d694-484a-8d21-338564b913f8}",
"{503633c5-07a4-4452-9923-7d959fcc84bb}",
"{392f996d-3dde-47fe-84a5-0a8989d38a24}",
"{6793647b-8deb-47c6-8341-985cae96da9c}",
"{fb1162cc-45ff-4e33-bf12-59399c4053a4}",
"{cb24b90b-41ef-4062-8290-5c3daa9f0ebb}",
"{ed56c5a7-6e5f-4923-9e33-386863295295}",
"{722590bd-f2e4-40f9-9764-064e188da384}",
"{13f51cec-d29b-4aff-90d0-f272f971c345}",
"{84cc461f-f18c-486a-b52b-c02fd5d14951}",
"{39d7a4a8-76bf-4f68-9705-d92b6ab4fd70}",
"{1a0f3a77-adb7-45b4-9168-e27643493e42}",
"{0104d31d-2ccc-41e4-b415-4ed1dde10312}",
"{94a2c2bd-d22f-4819-a058-faa3021bdaad}",
"{3203fbe6-7723-4378-9bf6-5c8a24ab1be2}",
"{14619336-a4d1-4bee-960c-69aa204626db}",
"{6ea7b899-4b3b-4a1a-899e-27afddae023a}",
"{026ade17-6e94-4c22-83d7-425d99ab7e66}",
"{6de1b526-6b01-4ff9-811b-687b4c0b9b3e}",
"{64085bd1-e20e-4998-86e8-f67a478939e9}",
"{6f897409-0177-458c-b377-4569e997a13a}",
"{8e34db76-d4b2-4a40-9167-31d0d5470ee4}",
"{87d1777e-38f8-43d0-a564-c5c7f6e22203}",
"{42307410-1e97-4ba2-9096-20dd1c51a63d}",
"{a00bb1d2-97c0-462b-a66c-c1049eb973a3}",
"{16f59f0c-ed14-45cf-a6f9-51f9c051f7e0}",
"{a734bf4b-be08-4038-a0c3-7eb3c6111fdb}",
"{f34ed415-d405-4579-ab1f-8fbe53aa22f2}",
"{9d205f01-ae45-4559-baac-4cb6c0c8993d}",
"{bf5eb2a3-d2c8-4f6e-a7cb-7e724b12c5ae}",
"{bd281fb7-d03f-4f28-9fd3-2d4eea36e743}",
"{06407d28-82ad-442b-96bb-818f907493ff}",
"{65e6b558-5220-435c-a805-513095676aa9}",
"{0bc92778-87f1-4409-a54a-cf9178964b1f}",
"{b9daf426-92c1-49b4-abca-c58ca5d9e0a9}",
"{78710ec1-0493-4748-a610-83fee2716624}",
"{a3c7f548-e41a-46b1-8d87-c5de3a566148}",
"{e02061cb-cf98-4fe4-9802-145c98c0867b}",
"{2babb231-7601-41bf-bbb4-f0edf5a1747d}",
"{83e6fdda-ad9a-4528-9520-479b5852a361}",
"{5d94b1f9-e1f8-447e-aacc-7433703547e9}",
"{88b29049-39c6-455e-be1f-75530cf110aa}",
"{d5bc0c47-1580-4fdd-9cf3-102f7843c39e}",
"{ee4b4ef5-09b8-4bdd-805c-c1fd20f9bae0}",
"{cb1c2f4a-34d0-4685-a6cf-01a4d20bfd2d}",
"{1dc10d7d-c04a-48f6-a823-54bca1f2be3d}",
"{cb955dfc-093d-4001-b5b0-ef6b175072a1}",
"{bee31fae-6a2e-4c95-a673-36b275c75949}",
"{25a67c29-8c07-4065-9a77-73c34f2f0a0e}",
"{8dd0d543-1617-4bdf-a26a-53cd87610262}",
"{30fb32a8-4d35-4093-875f-a62aa5e51417}",
"{00449e7d-6dd4-4d3b-a884-924e79e7d545}",
"{168b3ef7-1333-4dac-a725-c1e9b3f1b2f0}",
"{f7a4b382-bf78-4be3-928b-dff5b4c2e72f}",
"{c75165b8-a8b8-4759-831e-1ea6022688c7}",
"{8d7ca87b-3661-4cc9-b205-089c357b17dc}",
"{1282b867-96a8-4267-8582-2e91712478af}",
"{4584035e-483d-4297-88ac-8c2e8661ec5d}",
"{9a5b0a26-3b95-49b7-828d-3813b71c4e3e}",
"{68f85bed-4a19-4d73-a7f8-951335ba9355}",
"{e7f5681d-0b3a-42ff-9cf1-eaec59b64672}",
"{bd307b69-7ce4-48df-a067-c80979c4dc94}",
"{0fcc587a-22ed-4ae2-888d-97fefe2fb869}",
"{a4a8791f-e993-44e2-87e4-0031fc210d18}",
"{8215710d-9345-43c3-892e-bac765ea2d4b}",
"{226038b9-cd4e-4746-a8f0-6087f75d08b5}",
"{68d47ab1-dc88-4cf2-ac32-d172b5a084fa}",
"{29633ad0-9a26-49bf-84c1-4326bd105bff}",
"{2b42e6ef-7ce6-4e79-baa9-c6ddafd0aae7}",
"{0fb7de61-82ba-47a5-bfbb-882751320ef0}",
"{836ebd89-fb1e-4209-bbd9-8a72a33b7cdc}",
"{e0bb09bf-53b8-4e10-9dbd-e1958731cc7a}",
"{ce58a7ce-11de-4dc8-a707-3547974c122c}",
"{31ddd2ed-0d40-4282-9d1e-91171f623ef2}",
"{471f1636-cb7d-41d4-96ca-2e14c1a2f183}",
"{34d7d7ee-54e2-4d06-bb00-69fd5e39beb1}",
"{e9466b21-fe37-40f0-ba35-66a9567396a8}",
"{5f692b00-a30a-4fce-8e5a-f6d3dd7e2916}",
"{cddabde9-0758-40b9-bb11-6962a4722a57}",
"{50feac33-9eee-4588-afc3-97df922e3f00}",
"{e650261b-64fc-4c08-a75a-3b2a4082d014}",
"{6285ff12-7e0d-4ea3-bfac-b708f7365d54}",
"{0a62702e-2eb4-4628-b128-25bd9bc24f0e}",
"{3ef891aa-e19e-4d17-842c-93af4177ca35}",
"{b8da90f7-bc29-4d4d-8d78-900a2e2c3e37}",
"{4a056f1a-37d8-4d4f-94b7-b82b62336853}",
"{92d40e4b-7b11-40e5-b2ae-4b3026e02817}",
"{b350cb36-9362-4f0f-a211-64401bcfbf07}",
"{c5ad92df-018c-4c5a-ad06-deab43d0061c}",
"{01d591d9-b992-42be-9414-baf55b410727}",
"{3d111c0e-23ea-441e-b2b1-3000b2d1abe8}",
"{680e7b63-a67f-4cc0-be71-887b85ebfef6}",
"{97b8ced9-a518-46b4-89ac-db4c7bf1ada2}",
"{68a61a0d-ade1-48c9-9f94-0aa4ed75342b}",
"{9b8a54ab-0ceb-4da5-a631-47453d887121}",
"{a2a0075b-47a9-4e0c-9a36-10e6608175d9}",
"{74df0f87-4ccc-485c-8cba-d265b28cbac4}",
"{0d988090-c906-4cb5-95d9-f0de8bba141e}",
"{1e0a75f5-a635-463d-8cec-2345e852b85c}",
"{6505337b-0020-466c-89a0-051118c7902b}",
"{943a378c-45ca-4beb-82c4-4bd9f19dfcad}",
"{95e065db-b9f1-4a29-9cc9-d8c6db795ef2}",
"{0411269e-69f3-4e27-8a05-b0299da87394}",
"{3753c264-3548-4afa-b355-5722f90f6a69}",
"{b5fe9857-95cf-4a77-aba2-c633d77698cf}",
"{642e8389-1353-417a-ab9c-940876373917}",
"{5f4c7e43-2c1a-4c12-8cf2-b34bceb7af70}",
"{054f97cb-753c-4d8c-9281-930418b5f5ec}",
"{896d9f21-776f-4dee-b22c-11ecab9b6c9b}",
"{dd025eb2-10b6-46d3-8468-994282cd29ab}",
"{2085eb60-8b89-456d-a7ab-70e54ccbf346}",
"{414ac687-fb44-45ca-ac90-526f5ae22057}",
"{b9ce37d2-fd61-4fe2-b513-e0314fe79514}",
"{db50e49e-6354-4597-af0a-9b9b7e0cfbe8}",
"{d7c51b61-218b-4c1d-8e24-16b16dd38dba}",
"{dd4e80a1-a8bc-43a6-a18d-07e0e9cdebb8}",
"{c8093c22-2a65-46a5-bd5b-ce7e207a6e86}",
"{4a221530-7fcf-480a-bc29-c210511b7ff2}",
"{886df299-df87-4c08-b244-78af0c59c27e}",
"{18e0c4cc-3d06-4331-b73b-cae5ef2e6715}",
"{0c87b405-232b-48d7-b7b7-0c0636899a33}",
"{203064f6-2485-483b-bfb7-ef35465465fe}",
"{6b627e9b-ee52-456b-833e-4c59d522510e}",
"{2c5411a9-693e-415d-b7e9-03cf06bf99b1}",
"{3f22d40a-4ee0-44da-8adf-1ea0fbbb340d}",
"{436438e8-983d-47bd-92cf-035bbcbb1de5}",
"{b38f85d7-e7da-4ed1-979a-cc39ac61c5f5}",
"{4796c501-7172-465d-acfe-07140c2cb8f6}",
"{a84c8c62-f11c-4c1d-a297-1bed6d880054}",
"{087cca29-ac27-403a-a9db-06fd353f0145}",
"{008581c8-0479-4fbe-9034-c2a42c7e5d25}",
"{c874f7e6-c67c-4e40-a645-bbba707c34e1}",
"{dab729ce-1a78-44d8-b8e6-873ec5c49f4e}",
"{d00b5a85-9d9c-413d-8da4-7134d96c9919}",
"{a629e0da-32cb-46dd-8e33-e8c4238c539e}",
"{9525ebe4-fc85-4024-9ae4-5994fd6e7788}",
"{eb2318a3-3e2f-42de-b3ab-7474ee12d9d9}",
"{85dba3ea-fa05-4652-916c-02c2d5cf31de}",
"{21840898-ee73-4bdf-8a94-5338f290d9e0}",
"{08e4d9b6-cd7e-4005-91b1-cfde5cd50a14}",
"{2bf4ce11-5905-4c97-ab4f-298025e5b4e0}",
"{721f5ad8-453b-4a32-a8f8-8a2bf5704db2}",
"{30d06033-95f8-43a1-a311-dcde2dfd6a34}",
"{2b5ccdab-832d-40ba-ad3b-460452445b67}",
"{2cadac03-4f42-43f6-b4b3-c3764848ef08}",
"{f9463560-7550-40d5-9cee-b47f1e1d5ff6}",
"{8ab0c870-bc05-4b8a-9e85-2c60dc0b156d}",
"{00ffe177-bae9-4b56-a6cf-57a0bfa59f04}",
"{993b0fb9-f6f2-4542-867a-e7ae76b0bc00}",
"{c171242e-1662-43ef-a7a6-ef6ed4c16929}",
"{ae5b4d83-c5f6-48bd-9072-d6607145caf4}",
"{6dc84eed-c94b-4cca-af77-a83e15f8a3f2}",
"{8900eea5-fccc-4d0c-8b55-3cb4e2991261}",
"{6662d503-755c-40cc-89fd-6fa237616470}",
"{2b9bb081-9fd8-481c-b49a-2f93110083d6}",
"{ceb96285-96c9-4b0a-99d4-8d07bc9e6a1f}",
"{b1c79cc8-86e4-43c8-a67b-221a4a8f3546}",
"{454c9f46-b453-4d56-8621-9bfdac448523}",
}
formatted_pet = {
  ["camping"] = "🏕️ Task [camping] detected for:",
  ["hungry"] = "🍔 Task [hungry] detected for:",
  ["thirsty"] = "🍼 Task [thirsty] detected for:",
  ["sick"] = "💊 Task [sick] detected for:",
  ["bored"] = "🛝 Task [bored] detected for:",
  ["salon"] = "✂️ Task [salon] detected for:",
  ["play"] = "🏓 Task [play] detected for:",
  ["toilet"] = "🚽 Task [toilet] detected for:",
  ["beach_party"] = "🏖️ Task [beach-party] detected for:",
  ["ride"] = "🏎️ Task [ride] detected for:",
  ["dirty"] = "🚿 Task [dirty] detected for:",
  ["walk"] = "🥾 Task [walk] detected for:",
  ["school"] = "🏫 Task [school] detected for:",
  ["sleepy"] = "🛏️ Task [sleepy] detected for:",
  ["mystery"] = "❓ Task [mystery] detected for:",
  ["pizza_party"] = "🍕 Task [pizza-party] detected for:",
  ["pet_me"] = "🐾 Task [pet-me] detected for:"
}
formatted_baby = {
  ["camping"] = "🏕️ Task [camping] detected for baby!",
  ["hungry"] = "🍔 Task [hungry] detected for baby!",
  ["thirsty"] = "🍼 Task [thirsty] detected for baby!",
  ["sick"] = "💊 Task [sick] detected for baby!",
  ["bored"] = "🛝 Task [bored] detected for baby!",
  ["salon"] = "✂️ Task [salon] detected for baby!", 
  ["beach_party"] = "🏖️ Task [beach-party] detected for baby!",
  ["dirty"] = "🚿 Task [dirty] detected for baby!",
  ["school"] = "🏫 Task [school] detected for baby!",
  ["sleepy"] = "🛏️ Task [sleepy] detected for baby!",
  ["pizza_party"] = "🍕 Task [pizza-party] detected for baby!",
}
local PetRarities = {
  ["common"] = true,
  ["uncommon"] = true,
  ["rare"] = true,
  ["ultra_rare"] = true,
  ["legendary"] = true,
}
local Rarities = {
  [1] = "common",
  [2] = "uncommon",
  [3] = "rare",
  [4] = "ultra_rare",
  [5] = "legendary",
}
local PetAges = {
  ["newborn"] = 1,
  ["junior"] = 2,
  ["preteen"] = 3,
  ["teen"] = 4,
  ["postteen"] = 5,
  ["fullgrown"] = 6,
}
local TASKS_BY_RARITY = {
  common = 25,
  uncommon = 36,
  rare = 54,
  ultra_rare = 107,
  legendary = 183,
}
Recycler_values = {
  base_values = {
	legendary = 900,
	ultra_rare = 300,
	common = 100,
	uncommon = 125,
	rare = 150,
  },
  age_multipliers = {
	[1] = 0.9,
	[2] = 1,
	[3] = 1.5,
	[4] = 2,
	[5] = 3,
	[6] = 5,
  },
  property_bonuses = {
	rideable = 150,
	flyable = 300
  },
  extremely_rare_chase_pet = "pet_recycler_2025_giant_panda",
  eggs_to_exclude = {
	retired_egg = true
  },
  non_tradeable_multiplier = 0.5,
  max_pets_to_show = 10,
}
local parts = {
  ["main"] = {0,100,0},
  ["_camp"] = {-25, 30, -1054},
  ["_playground"] = {-387, 31, -1750},
  ["_beach"] = {-670, 37, -1413},
}
local furn = {}
local Event = {}
Event.starter_value = ClientData.get("eggs_2026") or 0
_G.potionfarm = false
_G.InternalConfig = {}
_G.flag_if_no_one_to_farm = false
CONNECTIONS = {}
_G.Looping = {}
CLEANUP_INSTANCES = {}
_G.HeadCashed = nil
_G.CILENT_HARD_LOCK = false
_G.mystery = false
local function init_part(name, xyz) 
  if game.Workspace:FindFirstChild(name) then return end
  local main = Instance.new("Part")
  main.Size = Vector3.new(150, 1, 150)
  main.Position = Vector3.new(table.unpack(xyz))
  main.Anchored = true
  main.Name = name
  main.Parent = workspace
  local gui = Instance.new("SurfaceGui")
  gui.Face = Enum.NormalId.Top
  gui.Parent = main
  if _G.asset then 
	local img = Instance.new("ImageLabel")
	img.Size = UDim2.new(1, 0, 1, 0)
	img.BackgroundTransparency=  1
	img.Image = _G.asset
	img.Parent = gui
  end
end
local function safeInvoke(api, ...)
  local args = { ... }
  local ok, res = pcall(function() return API[api]:InvokeServer(table.unpack(args)) end)
  return ok, res
end
local function safeFire(api, ...)
  local args = { ... }
  local ok = pcall(function() API[api]:FireServer(table.unpack(args)) end)
  return ok	
end
local function equiped() 
  return ClientData.get("pet_char_wrappers")[1]
end
local function addConnection(name, conn) 
  CONNECTIONS[name] = conn 
  return conn 
end
local function gotopart(name) 
  local part = game.Workspace:FindFirstChild(name)
  if not part then
  	init_part(name, parts[name])
  	LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(part.Position + Vector3.new(0, 5, 0))
  	return
  end
  if actual_pet.unique and actual_pet.wrapper and equiped() then
  	PetActions.pick_up(actual_pet.wrapper)
  	LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(part.Position + Vector3.new(0, 5, 0))
  	task.wait(0.3)
  	if actual_pet.model then
  	  safeFire("AdoptAPI/EjectBaby", actual_pet.model)
  	end
  	return true
  end
  LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(part.Position + Vector3.new(0, 5, 0))
end
local function get_current_location()
  return InteriorsM.get_current_location()["destination_id"]
end 	
local function emulate_location(dest, house_owner, subdest)	
  safeFire("LocationAPI/SetLocation", dest, house_owner or LocalPlayer, subdest)
end
local function get_equiped_model() 
  local model
  for _, v in ipairs(workspace.Pets:GetChildren()) do
  	local entity = PetEntityManager.get_pet_entity(v)
  	if entity and entity.session_memory and entity.session_memory.meta.owned_by_local_player then
  	  model = v
  	  break
  	end
  end
  return model
end
local function cur_unique()
  local w = ClientData.get("pet_char_wrappers")[1]
  return w and w.pet_unique
end
local function get_owned_pets()
  local inv = ClientData.get("inventory")
  local pets = inv and inv.pets
  if not pets then return {} end
  local result = {}
  for unique,v in pairs(pets) do
    local info = InventoryDB.pets[v.id]
	if info then
	  result[unique] = {
	  remote = v.id,
	  age = v.properties.age,
	  friendship = v.properties.friendship_level,
	  name = info.name,
	  rarity = info.rarity,
	  neon = v.properties.neon or false,
	  mega_neon = v.properties.mega_neon or false,
	  rideable = v.properties.rideable or false,
	  flyable = v.properties.flyable or false
	  }
	end
  end
  return result
end
local function get_owned_eggs()
  local inv = ClientData.get("inventory")
  local pets = inv and inv.pets
  if not pets then return {} end
  local result = {}
  for unique,v in pairs(pets) do 
	local info = InventoryDB.pets[v.id]
	if (info.name:lower()):match("egg") then
	  result[unique] = true
	end
  end
  return result
end
local function get_owned_category(category)
  local inv = ClientData.get("inventory")
  local cat = inv and inv[category]
  if not cat then return {} end
  local result = {}
  for unique, v in pairs(cat) do
  	result[unique] = { remote = v.id, unique = unique }
  end
  return result
end
local function init_furniture() 
  while get_current_location() ~= "housing" and task.wait(1) do
  	InteriorsM.enter("housing", "MainDoor", { house_owner = LocalPlayer })
  end
  local furniture = {}
  local filter = {
  	bed = true,
  	crib = true,
  	shower = true,
  	toilet = true,
  	tub = true,
  	litter = true,
  	potty = true,
  	lures2023normallure = true
  }
  for _, v in ipairs(game.Workspace.HouseInteriors.furniture:GetDescendants()) do
  	if v:IsA("Model") then
  	  local name = v.Name:lower()
  	  for key in pairs(filter) do
  	  	if name:find(key) then
  	  	  local part = v:FindFirstChild("UseBlocks")
      	  	if part then
  	  	  	part = part:FindFirstChildWhichIsA("Part")
      	  	  if part then
  	  	  	  furniture[name] = part
  	  	  	end
  	  	  end
  	  	end
  	  end
  	end
  end
  for k,v in pairs(ClientData.get("house_interior")['furniture'] or {}) do
  	local id = v.id:lower():gsub("_", "")
  	local part = furniture[id]
  	if part then
  	  if id:find("bed") or id:find("crib") then 
  	  	furn.bed = {
  	  	  id=v.id,
  	  	  unique=k,
  	  	  usepart=part.Name,
  	  	}
  	  elseif id:find("shower") or id:find("bathtub") or id:find("tub") then
  	  	furn.bath = {
  	  	  id=v.id,
  	  	  unique=k,
  	  	  usepart=part.Name,
  	  	}
  	  elseif id:find("litter") or id:find("potty") or id:find("toilet") then
  	  	furn.toilet = {
  	  	  id=v.id,
  	  	  unique=k,
  	  	  usepart=part.Name,
  	  	}
  	  elseif id:find("lures2023normallure") then
  	  	furn.lurebox = {
  	  	  id=v.id,
  	  	  unique=k,
  	  	  usepart=part.name,
  	  	}
  	  end
  	end
  	if furn.bed and furn.bath and furn.toilet and furn.lurebox then break end
  end
  if not furn.bed then
  	safeInvoke("HousingAPI/BuyFurnitures",
  	  {
  	  	{
  	  	  kind = "basicbed",
  	  	  properties = {
  	  	    cframe = CFrame.new(11.89990234375, 0, -27.10009765625, 1, -3.8213709303294e-15, 8.7422776573476e-08, 3.8213709303294e-15, 1, 0, -8.7422776573476e-08, 0, 1)
  	  	  }
  	  	}
  	  }
  	)
  	if not furn.bath then
  	  safeInvoke("HousingAPI/BuyFurnitures",
  	  	{
  	  	  {
  	  	  	kind = "cheap_pet_bathtub",
  	  	  	properties = {
  	  	  	  cframe = CFrame.new(31.300048828125, 0, -3.5, 1, -3.8213709303294e-15, 8.7422776573476e-08, 3.8213709303294e-15, 1, 0, -8.7422776573476e-08, 0, 1)
  	  	  	}
  	  	  }
  	  	}
  	  )
  	end
  	if not furn.toilet then
  	  safeInvoke("HousingAPI/BuyFurnitures",
  	  	{
  	  	  {
  	  	  	kind = "ailments_refresh_2024_litter_box",
  	  	  	properties = {
  	  	  	  cframe = CFrame.new(3.199951171875, 0, -24.2998046875, 1, -3.8213709303294e-15, 8.7422776573476e-08, 3.8213709303294e-15, 1, 0, -8.7422776573476e-08, 0, 1)
  	  	  	}
  	  	  }
  	  	}
  	  )
  	end
	if not furn.lurebox then
	  safeInvoke("HousingAPI/BuyFurnitures",
	    {
		  {
			kind = "lures_2023_normal_lure",
			properties = {
			  cframe = CFrame.new(-0.5, 2.5, -18.5, 5.960464477539063e-08, 1, -1.910685465164705e-15, -1, 5.960464477539063e-08, -4.371138828673793e-08, -4.371138828673793e-08, 4.516087448393127e-15, 1)
			}
		  }
		}
	  )
	end
  	furn.bed = {
  	  id="basicbed",
  	  usepart="Seat1",
  	}
  	furn.bath = {
  	  id="cheap_pet_bathtub",
  	  usepart="UseBlock",
  	}
  	furn.toilet = {
  	  id="ailments_refresh_2024_litter_box",
  	  usepart="Seat1",
  	}	
  	furn.lurebox = {
  	  id="lures_2033_normal_lure",
  	  usepart="UseBlock",
  	}
  	task.wait(.8)
  	for k,v in pairs(ClientData.get("house_interior")['furniture']) do
  	  if not furn.bed.unique and v.id == "basicbed" then
  	  	furn.bed.unique = k
  	  end
  	  if not furn.bath.unique and v.id == "cheap_pet_bathtub" then
  	  	furn.bath.unique = k
  	  end
  	  if not furn.toilet.unique and v.id == "ailments_refresh_2024_litter_box" then
  	  	furn.toilet.unique = k
  	  end
  	  if not furn.lurebox.unique and v.id == "lures_2033_normal_lure" then
  	  	furn.lurebox.unique = k
  	  end
  	end	
  end
  print("[🪑]:[✅] Furniture init done!")
  gotopart("main")
end
local function get_equiped_pet_ailments() 
  local ailments = {}
  if actual_pet.unique then
  	local path = ClientData.get("ailments_manager")["ailments"][actual_pet.unique]
  	if not path then return {} end
  	for k,_ in pairs(path) do
  	  ailments[k] = true
  	end
  end
  return ailments 
end
local function has_ailment(ailment) 
  local ail = ClientData.get("ailments_manager")["ailments"][actual_pet.unique]
  return ail and ail[ailment] ~= nil
end
local function has_ailment_baby(ailment) 
  local ail = ClientData.get("ailments_manager")["baby_ailments"]
  return ail and ail[ailment] ~= nil
end	
local function get_baby_ailments() 
  local ailments = {}
  for k, _ in pairs(ClientData.get("ailments_manager")["baby_ailments"]) do
    ailments[k] = true
  end 
  return ailments 
end
local function inv_get_category_unique(category, remote)
  local inv = ClientData.get("inventory")
  local cat = inv and inv[category]
  if not cat then return nil end
  for unique, v in pairs(cat) do
  	if v.id == remote then
  	  return unique
  	end
  end
end
local function format_time(sec)
  local hours = math.floor(sec / 3600)
  local minutes = math.floor((sec % 3600) / 60)
  local seconds = sec % 60
  return string.format("%02d:%02d:%02d", hours, minutes, seconds)
end

local function check_pet_owned(remote)
  local inv = ClientData.get("inventory")
  local pets = inv and inv.pets
  if not pets then return false end
  if pets[inv_get_category_unique("pets", remote)] then
  	return true
  end
  return false
end
local function send_trade_request(user)  
  safeFire("TradeAPI/SendTradeRequest", game.Players[user])
  print("⚙️ Trade request to user sent!")
  local deadline = os.clock() + 120
  local declined = false
  local ev = API["MsgAPI/HintSent"].OnClientEvent:Connect(function(...)
	if select(1, ...)["text"]:match("declined your trade request.") then
	  declined = true
	end
 end)
  while not UIManager.is_visible("TradeApp") and os.clock() < deadline and not declined do
  	task.wait(1)
  end
  ev:Disconnect()
  if declined then 
	return "declined"
  end
  if not UIManager.is_visible("TradeApp") or os.clock() > deadline then
  	return "No response"
  end
  return true  
end 
local function count_of_product(category, remote)
  local inv = ClientData.get("inventory")
  local cat = inv and inv[category]
  if not cat then return 0 end
  local count = 0
  for _, v in pairs(cat) do
  	if v.id == remote then
  	  count += 1
  	end
  end
  return count
end
local function count(t)
  local n = 0
  for _ in pairs(t) do
  	n +=1 
  end
  return n
end
local function shallow_keys_copy(t)
  local r = {}
  for k,_ in pairs(t) do
  	r[k] = true
  end
  return r
end
local function get_potions() 
  local big = {}
  local tiny = {}
  for k,v in pairs(get_owned_category("food")) do
	if (v.remote:lower()):match("tiny_pet_age_potion") then
	  tiny[k] = true
	elseif (v.remote:lower()):match("pet_age_potion") then
	  big[k] = true
	end
  end
  if count(big) == 0 then big = nil end
  if count(tiny) == 0 then tiny = nil end
  return { big, tiny }
end
local function calculate_optimal_potions_by_rarity(age, rarity, potions)
  local total_tasks = TASKS_BY_RARITY[rarity:lower()]
  local remaining = total_tasks - age
  if remaining <= 0 then
  	return { {}, {}, }
  end
  local _age = potions[1] and shallow_keys_copy(potions[1]) or {}  
  local _tiny = potions[2] and shallow_keys_copy(potions[2]) or {}
  local big_up = count(_age)
  local tiny_up = count(_tiny)
  local use_age = math.floor(remaining / 30)
  local leftover = remaining % 30
  local use_tiny = 0
  if leftover > 0 then
  	if leftover <= 3 and tiny_up > 0 then
  	  use_tiny = 1
  	else
  	  use_age += 1
  	end
  end
  local original_age = use_age
  use_age = math.min(use_age, big_up)
  if use_age < original_age and tiny_up > 0 then
  	local missing_age = original_age - use_age
  	local tiny_needed = math.ceil((missing_age * 30) / 3)
  	use_tiny = math.min(tiny_needed, tiny_up)
  end
  use_tiny = math.min(use_tiny, tiny_up)
  if use_age > 0 and big_up > use_age then
  	for k,_ in pairs(_age) do 
  	  _age[k] = nil
  	  if count(_age) == use_age then
  		break
  	  end
  	end
  end
  if use_tiny > 0 and tiny_up > use_tiny then
  	for k,_ in pairs(_tiny) do 
  	  _tiny[k] = nil
  	  if count(_tiny) == use_tiny then
  		break
  	  end
  	end
  end
  return { _age, _tiny }
end
local function Avatar()
  local success, response = pcall(function()
  	return request({
  	  Url = "https://thumbnails.roblox.com/v1/users/avatar-headshot?userIds="
  		.. LocalPlayer.UserId
  		.. "&size=420x420&format=Png&isCircular=false",
  	  Method = "GET",
  	})
  end)
  if not success or not response or not response.Body then
  	warn("[-] Failed to fetch avatar.")
  	return
  end
  local decoded
  pcall(function()
  	decoded = HttpService:JSONDecode(response.Body)
  end)
  _G.HeadCashed = decoded.data[1].imageUrl
end
local function webhook(title, description)
  local url = _G.InternalConfig.DiscordWebhookURL
  if not url then return end
  if not _G.HeadCashed then
  	Avatar()
  end
  local payload = {
  	content = nil,
  	embeds = {
  	  {
  	  	title = "`              "..title.."              `",				
  	  	description = description,
  	  	color = 0,
  	  	author = {
  	  	  name = LocalPlayer.Name,
  	  	  url = "https://discord.gg/E8BVmZWnHs",
  	  	  icon_url = _G.HeadCashed or "https://i.imageupload.app/936d8d1617445f2a3fbd.png"
  	  	},
  	  	footer = {
  	      text = os.date("%d.%m.%Y") .. " " .. os.date("%H:%M:%S")
  	  	}
  	  }
  	},
  	username = "Arcanic",
  	avatar_url = "https://i.imageupload.app/936d8d1617445f2a3fbd.png",
  	attachments = {}
  }
  local ok, _ = pcall(function()
  	request({
  	  Url = url,
  	  Method = "POST",
  	  Headers = { ["Content-Type"] = "application/json" },
  	  Body = HttpService:JSONEncode(payload)
  	})
  end)
  if ok then
	print("☑️ Discord webhook sent.")
  else
	print("❌ Unsuccessed to send discord webhook.")
	Cooldown.discord_webhook_send_delay = 60
  end
end
local function telegram_webhook(msg)
  local body = HttpService:JSONEncode({
	chat_id=_G.InternalConfig.TelegramChatId,
	text = msg,
	parse_mode = "HTML"
  })
  local ok, res = pcall(function() 
    return request({
      Url = "https://api.telegram.org/bot" .. _G.InternalConfig.TelegramBotApiKey .. "/sendMessage",
	  Method = "POST",
	  Headers = { ["Content-Type"] = "application/json" },
	  Body = body
	})
  end)
  if not ok then
	print("❌ Unsuccessed to send telegram webhook.")
	Cooldown.telegram_webhook_send_delay = 60
  end
  local data
  pcall(function() 
	data = HttpService:JSONDecode(res.Body)
  end)
  if data and data.ok then
	print("☑️ Telegram webhook sent.")
  else
	print("❌ Telegram error while trying to send webhook:", data and data.description or "Unknown error")
  end
end
local function update_gui(label, val) 
  task.spawn(function()
  	local hui = gethui()
  	local overlay = hui:FindFirstChild("StatsOverlay")
  	if not overlay then print("overlay", overlay) return end
  	local frame = overlay:FindFirstChild("StatsFrame")
  	if not frame then print("frame", frame) return end
  	local lbl = frame:FindFirstChild(label)
  	if not lbl then print("lbl", lbl) return end
  	local prefix = lbl.Text:match("^[^:]+") or lbl.Name
  	if prefix then
  	  lbl.Text = prefix .. ": " .. val
  	end		
  end)
end  
local function calculate_money() 
  farmed.money = (ClientData.get("money") or 0) - StateDB.starter_value 
  farmed.total_money = ClientData.get("money") or 0
  update_gui("bucks", farmed.money)
  update_gui("total_bucks", farmed.total_money)
end
local function pet_update()
  local wrapper = ClientData.get("pet_char_wrappers")[1]
  local deadline = os.clock() + 2.5
  while not wrapper and deadline > os.clock() do
	task.wait(.2)
  end
  if deadline < os.clock() then
	print("⚙️ Could not find pet model")
	return 
  end
  local unique = wrapper.pet_unique
  local remote = wrapper.pet_id
  local pet_info = InventoryDB.pets[remote]
  local name = pet_info and pet_info.name
  actual_pet.unique = unique 
  actual_pet.remote = remote
  actual_pet.model = get_equiped_model() 
  actual_pet.wrapper = wrapper
  actual_pet.is_egg = (name:lower()):match("egg") ~= nil
end
local function __baby_callbak() 
  farmed.baby_ailments += 1 
  update_gui("baby_needs", farmed.baby_ailments)
end
local function enstat(age, friendship, money, ailment, baby_has_ailment)  
  Event.calculate_currency()
  local deadline = os.clock() + 5
  if money then 
	while money == ClientData.get("money") and os.clock() < deadline do
	  task.wait(.1)
	end
    calculate_money()
  else
	task.wait(.5)
  end
  if deadline < os.clock() then
	print("Went beyond the deadline")
	return
  end
  if baby_has_ailment and ClientData.get("team") == "Babies" and not has_ailment_baby(ailment) then
  	__baby_callbak()
  end
  if actual_pet.is_egg then
	task.wait(2)
  	if not get_owned_eggs()[actual_pet.unique] then
  	  farmed.eggs_hatched += 1 
  	  farmed.ailments += 1
  	  update_gui("eggs", farmed.eggs_hatched)
  	  update_gui("pet_needs", farmed.ailments)
  	  if not _G.flag_if_no_one_to_farm then 
  	  	actual_pet.unique = false 
  	  else
  	  	pet_update()
  	  	task.wait(.3)
  	  end
  	else
  	  farmed.ailments +=1
  	  update_gui("pet_needs", farmed.ailments)
  	end
  	return
  end
  if age < 6 and ClientData.get("pet_char_wrappers")[1].pet_progression.age == 6 then
    farmed.pets_fullgrown += 1
    update_gui("fullgrown", farmed.pets_fullgrown)
    StateDB.total_fullgrowned[actual_pet.unique] = true
    if not _G.InternalConfig.AutoFarmFilter.PotionFarm then
  	  if not _G.flag_if_no_one_to_farm then
  	    actual_pet.unique = false
  	  end
    end
  end
  if friendship < ClientData.get("inventory").pets[actual_pet.unique].properties.friendship_level then
    farmed.friendship_levels += 1
    farmed.potions += 1
    update_gui("friendship", farmed.friendship_levels)
    update_gui("potions", farmed.potions)
  end
  farmed.ailments += 1
  update_gui("pet_needs", farmed.ailments)
end
local function __pet_callback(age, friendship, ailment) 
  if not _G.InternalConfig.FarmPriority then
  	farmed.ailments += 1
  	update_gui("pet_needs", farmed.ailments) 
  else
  	enstat(age, friendship, nil, ailment)
  end
end
local function enstat_baby(money, ailment, pet_has_ailment, petData) 
  Event.calculate_currency()
  local deadline = os.clock() + 5
  while money == ClientData.get("money") and os.clock() < deadline do
  	task.wait(.1)
  end
  if deadline < os.clock() then
	print("Went beyond the deadline")
	return
  end
  farmed.baby_ailments += 1
  if pet_has_ailment and equiped() and not has_ailment(ailment) then
  	__pet_callback(petData[1], petData[2], ailment)
  end
   calculate_money()
  update_gui("baby_needs", farmed.baby_ailments)
end
local pet_ailments = { 
  ["camping"] = function()
    local pet = ClientData.get("pet_char_wrappers")[1]
	local cdata = ClientData.get("inventory").pets[actual_pet.unique]
	local friendship = cdata.properties.friendship_level
	local money = ClientData.get("money")
	local age = pet.pet_progression.age
	local baby_has_ailment = has_ailment_baby("camping")
	gotopart("_camp")
    emulate_location("MainMap", LocalPlayer, "Default")  
	local deadline = os.clock() + 60
	repeat 
      task.wait(1)
    until not has_ailment("camping") or os.clock() > deadline  
	if os.clock() > deadline then 
	  print(string.format("🟥 Task camping for %s - Out of limits!", actual_pet.remote)) 
	  return
    end        
	gotopart("main")
    print(string.format("🟩 Task camping for %s - done!", actual_pet.remote)) 
	enstat(age, friendship, money, "camping", baby_has_ailment)
 end,
 ["hungry"] = function() 
	local pet = ClientData.get("pet_char_wrappers")[1]
	local cdata = ClientData.get("inventory").pets[actual_pet.unique]
	local friendship = cdata.properties.friendship_level
	local money = ClientData.get("money")
	local age = pet.pet_progression.age
	if count_of_product("food", "apple") == 0 then
	  if money == 0 then 
		print("⚠️ No money to buy food!") 
		return
	  end
	  if money > 20 then
		safeInvoke("ShopAPI/BuyItem",
		  "food",
		  "apple",
		  {
		 	buy_count = 20
		  }
		)
	  else
		safeInvoke("ShopAPI/BuyItem",
		  "food",
		  "apple",
		  {
		 	buy_count = money / 2
		  }
		)
	  end
	end
	local deadline = os.clock() + 10
	local money = ClientData.get("money")
	safeInvoke("PetObjectAPI/CreatePetObject",
	  "__Enum_PetObjectCreatorType_2",
	  {
		additional_consume_uniques={},
		pet_unique = actual_pet.unique,
		unique_id = inv_get_category_unique("food", "apple")
	  }
	)
	repeat 
	  task.wait(1)
	until not has_ailment("hungry") or os.clock() > deadline
	if os.clock() > deadline then 
	  print(string.format("🟥 Task hungry for %s - Out of limits!", actual_pet.remote)) 
	  return		
	end        
	print(string.format("🟩 Task hungry for %s - done!", actual_pet.remote)) 
	enstat(age, friendship, money, "hungry")  
  end,
  ["thirsty"] = function() 
	local pet = ClientData.get("pet_char_wrappers")[1]
	local cdata = ClientData.get("inventory").pets[actual_pet.unique]
	local friendship = cdata.properties.friendship_level
	local money = ClientData.get("money")
	local age = pet.pet_progression.age
	if count_of_product("food", "water") == 0 then
	  if money == 0 then 
		print("⚠️ No money to buy food.") 
		return
	  end
	  if money > 20 then
		safeInvoke("ShopAPI/BuyItem",
	   	  "food",
		  "water",
		  {
		 	buy_count = 20
		  }
		)
	  else 
		safeInvoke("ShopAPI/BuyItem",
		  "food",
		  "water",
		  {
		 	buy_count = money / 2
		  }
		)
	  end
	end
	local deadline = os.clock() + 10
	local money = ClientData.get("money")
	safeInvoke("PetObjectAPI/CreatePetObject",
	  "__Enum_PetObjectCreatorType_2",
	  {
		additional_consume_uniques={},
		pet_unique = actual_pet.unique,
		unique_id = inv_get_category_unique("food", "water")
	  }
	)
	repeat 
 	  task.wait(1)
	until not has_ailment("thirsty") or os.clock() > deadline
	if os.clock() > deadline then 
	  print(string.format("🟥 Task thirsty for %s - Out of limits!", actual_pet.remote)) 
	  return		
	end            	
	print(string.format("🟩 Task thirsty for %s - done!", actual_pet.remote)) 
	enstat(age, friendship, money, "thirsty")  
  end,
  ["sick"] = function() 
	local pet = ClientData.get("pet_char_wrappers")[1]
	local cdata = ClientData.get("inventory").pets[actual_pet.unique]
	local friendship = cdata.properties.friendship_level
	local money = ClientData.get("money")
	local age = pet.pet_progression.age
	local baby_has_ailment = has_ailment_baby("sick")
	emulate_location("Hospital")
	safeInvoke("HousingAPI/ActivateInteriorFurniture",
	  "f-14",
	  "UseBlock",
	  "Yes",
	  LocalPlayer.Character
	)
	task.wait(.85)
	print(string.format("🟩 Task sick for %s - done!", actual_pet.remote)) 
	enstat(age, friendship, money, "sick", baby_has_ailment)
  end,
  ["bored"] = function() 
	local pet = ClientData.get("pet_char_wrappers")[1]
	local cdata = ClientData.get("inventory").pets[actual_pet.unique]
	local friendship = cdata.properties.friendship_level
	local money = ClientData.get("money")
	local age = pet.pet_progression.age
	local baby_has_ailment = has_ailment_baby("bored")
	gotopart("_playground")
	emulate_location("MainMap", LocalPlayer, "Default")
	local deadline = os.clock() + 60
	repeat 
	  task.wait(1)
	until not has_ailment("bored") or os.clock() > deadline
	if os.clock() > deadline then 
	  print(string.format("🟥 Task bored for %s - Out of limits!", actual_pet.remote)) 
	  return		
	end        
	gotopart("main")
	print(string.format("🟩 Task bored for %s - done!", actual_pet.remote)) 
	enstat(age, friendship, money, "bored", baby_has_ailment)  
  end,
  ["salon"] = function() 
	local pet = ClientData.get("pet_char_wrappers")[1]
	local cdata = ClientData.get("inventory").pets[actual_pet.unique]
	local friendship = cdata.properties.friendship_level
	local money = ClientData.get("money")
	local age = pet.pet_progression.age
	local baby_has_ailment = has_ailment_baby("salon")
	emulate_location("Salon")
	local deadline = os.clock() + 60
	repeat 
	  task.wait(1)
	until not has_ailment("salon") or os.clock() > deadline
	if os.clock() > deadline then 
	  print(string.format("🟥 Task salon for %s - Out of limits!", actual_pet.remote)) 
	  return		
	end        
	print(string.format("🟩 Task salon for %s - done!", actual_pet.remote)) 
	enstat(age, friendship, money, "salon", baby_has_ailment)
  end,
  ["play"] = function() 
	local pet = ClientData.get("pet_char_wrappers")[1]
	local cdata = ClientData.get("inventory").pets[actual_pet.unique]
	local friendship = cdata.properties.friendship_level
	local money = ClientData.get("money")
	local age = pet.pet_progression.age
	safeInvoke("ToolAPI/Equip", inv_get_category_unique("toys", "squeaky_bone_default"), {})
	local deadline = os.clock() + 25
	repeat 
	  safeInvoke("PetObjectAPI/CreatePetObject",
	    "__Enum_PetObjectCreatorType_1",
		{
	  	  reaction_name = "ThrowToyReaction",
		  unique_id = inv_get_category_unique("toys", "squeaky_bone_default")
		}
	  )
	  task.wait(5) 
	until not has_ailment("play") or os.clock() > deadline
	safeInvoke("ToolAPI/Unequip", inv_get_category_unique("toys", "squeaky_bone_default"), {})
	if os.clock() > deadline then 
	  print(string.format("🟥 Task play for %s - Out of limits!", actual_pet.remote)) 
	  return		
	end        
	print(string.format("🟩 Task play for %s - done!", actual_pet.remote)) 
	enstat(age, friendship, money, "play") 
  end,
  ["toilet"] = function() 
	local pet = ClientData.get("pet_char_wrappers")[1]
	local cdata = ClientData.get("inventory").pets[actual_pet.unique]
	local friendship = cdata.properties.friendship_level
	local money = ClientData.get("money")
	local age = pet.pet_progression.age
	safeInvoke('HousingAPI/ActivateFurniture',
	  LocalPlayer,
	  furn.toilet.unique,
	  furn.toilet.usepart,
	  {
		cframe = CFrame.new(LocalPlayer.Character.HumanoidRootPart.CFrame.Position)
	  },
	  actual_pet.model
	)
	local deadline = os.clock() + 15
	repeat 
	  task.wait(1)
	until not has_ailment("toilet") or os.clock() > deadline
	if os.clock() > deadline then 
	  print(string.format("🟥 Task toilet for %s - Out of limits!", actual_pet.remote)) 
	  actual_pet.model = get_equiped_model()
	  return		
	end        
	print(string.format("🟩 Task toilet for %s - done!", actual_pet.remote)) 
	enstat(age, friendship, money, "toilet")
  end,
  ["beach_party"] = function() 
	local pet = ClientData.get("pet_char_wrappers")[1]
	local cdata = ClientData.get("inventory").pets[actual_pet.unique]
	local friendship = cdata.properties.friendship_level
	local money = ClientData.get("money")
	local age = pet.pet_progression.age
	local baby_has_ailment = has_ailment_baby("beach_party")
	gotopart("_beach")
	emulate_location("MainMap", LocalPlayer, "Default")
	local deadline = os.clock() + 60
	repeat 
	  task.wait(1)
	until not has_ailment("beach_party") or os.clock() > deadline
	if os.clock() > deadline then 
	  print(string.format("🟥 Task beach-party for %s - Out of limits!", actual_pet.remote)) 
	  return		
	end        
	gotopart("main")
	print(string.format("🟩 Task beach-party for %s - done!", actual_pet.remote)) 
	enstat(age, friendship, money, "beach_party", baby_has_ailment)  
  end,
  ["ride"] = function()
	local pet = ClientData.get("pet_char_wrappers")[1]
	local cdata = ClientData.get("inventory").pets[actual_pet.unique]
	local friendship = cdata.properties.friendship_level
	local money = ClientData.get("money")
	local age = pet.pet_progression.age
	local deadline = os.clock() + 60
	gotopart("main")
	task.wait(.25)
	safeInvoke("ToolAPI/Equip", inv_get_category_unique("strollers", "stroller-default"), {})
	local hrp = LocalPlayer.Character.HumanoidRootPart
	local lockedpos = hrp.Position
	CONNECTIONS.RideLock = addConnection("RideLock", RunService.RenderStepped:Connect(function()
	  hrp.CFrame = CFrame.new(lockedpos) * (hrp.CFrame - hrp.CFrame.Position)
	  LocalPlayer.Character.Humanoid:Move(Vector3.new(0, 0, -.1), false) 
	end))
	while os.clock() < deadline and has_ailment("ride") do
	  task.wait(1)
	end
	CONNECTIONS.RideLock:Disconnect()
	CONNECTIONS.RideLock = nil
	safeInvoke("ToolAPI/Unequip", inv_get_category_unique("strollers", "stroller-default"), {})
	if os.clock() > deadline then 
	  print(string.format("🟥 Task ride for %s - Out of limits!", actual_pet.remote)) 
	  return		
	end        
	print(string.format("🟩 Task ride for %s - done!", actual_pet.remote)) 
	enstat(age, friendship, money, "ride") 
  end,
  ["dirty"] = function() 
	local pet = ClientData.get("pet_char_wrappers")[1]
	local cdata = ClientData.get("inventory").pets[actual_pet.unique]
	local friendship = cdata.properties.friendship_level
	local money = ClientData.get("money")
	local age = pet.pet_progression.age
	safeInvoke('HousingAPI/ActivateFurniture',
	  LocalPlayer,
	  furn.bath.unique,
	  furn.bath.usepart,
	  {
		cframe = CFrame.new(LocalPlayer.Character.HumanoidRootPart.CFrame.Position)
	  },
	  actual_pet.model
	)
	local deadline = os.clock() + 20
	repeat 
	  task.wait(1)
	until not has_ailment("dirty") or os.clock() > deadline
	if os.clock() > deadline then 
	  print(string.format("🟥 Task dirty for %s - Out of limits!", actual_pet.remote)) 
	  actual_pet.model = get_equiped_model()
	  return		
	end        
	print(string.format("🟩 Task dirty for %s - done!", actual_pet.remote)) 
	enstat(age, friendship, money, "dirty")  
  end,
  ["walk"] = function() 
	local pet = ClientData.get("pet_char_wrappers")[1]
	local cdata = ClientData.get("inventory").pets[actual_pet.unique]
	local friendship = cdata.properties.friendship_level
	local money = ClientData.get("money")
	local age = pet.pet_progression.age
	local deadline = os.clock() + 60
	local conn
	gotopart("main")
	task.wait(.25)
	safeFire("AdoptAPI/HoldBaby", actual_pet.model)
	local hrp = LocalPlayer.Character.HumanoidRootPart
	local lockedpos = hrp.Position
	CONNECTIONS.WalkLock = addConnection("WalkLock", RunService.RenderStepped:Connect(function()
	  hrp.CFrame = CFrame.new(lockedpos) * (hrp.CFrame - hrp.CFrame.Position)
	  LocalPlayer.Character.Humanoid:Move(Vector3.new(0, 0, -.1), false)  
	end))
	while os.clock() < deadline and has_ailment("walk") do
	  task.wait(1)
	end
	CONNECTIONS.WalkLock:Disconnect()
	CONNECTIONS.WalkLock = nil
	safeFire("AdoptAPI/EjectBaby", actual_pet.model)
	if os.clock() > deadline then 
	  print(string.format("🟥 Task walk for %s - Out of limits!", actual_pet.remote)) 
	  return		
	end      
	print(string.format("🟩 Task walk for %s - done!", actual_pet.remote)) 
	enstat(age, friendship, money, "walk") 
  end,
  ["school"] = function() 
	local pet = ClientData.get("pet_char_wrappers")[1]
	local cdata = ClientData.get("inventory").pets[actual_pet.unique]
	local friendship = cdata.properties.friendship_level
	local money = ClientData.get("money")
	local age = pet.pet_progression.age
	local baby_has_ailment = has_ailment_baby("school")
	emulate_location("School")
	local deadline = os.clock() + 60
	repeat 
	  task.wait(1)
	until not has_ailment("school") or os.clock() > deadline
	if os.clock() > deadline then 
	  print(string.format("🟥 Task school for %s - Out of limits!", actual_pet.remote)) 
	  return		
	end        
	print(string.format("🟩 Task school for %s - done!", actual_pet.remote)) 
	enstat(age, friendship, money, "school", baby_has_ailment)
  end,
  ["sleepy"] = function()
	local pet = ClientData.get("pet_char_wrappers")[1]
	local cdata = ClientData.get("inventory").pets[actual_pet.unique]
	local friendship = cdata.properties.friendship_level
	local money = ClientData.get("money")
	local age = pet.pet_progression.age
	safeInvoke('HousingAPI/ActivateFurniture',
	  LocalPlayer,
	  furn.bed.unique,
	  furn.bed.usepart,
	  {
	 	cframe = CFrame.new(LocalPlayer.Character.HumanoidRootPart.CFrame.Position)
	  },
	  actual_pet.model
	)
	local deadline = os.clock() + 20
	repeat 
	  task.wait(1)
	until not has_ailment("sleepy") or os.clock() > deadline
	if os.clock() > deadline then 
	  print(string.format("🟥 Task sleepy for %s - Out of limits!", actual_pet.remote)) 
	  actual_pet.model = get_equiped_model()
	  return		
	end        
	print(string.format("🟩 Task sleepy for %s - done!", actual_pet.remote)) 
	enstat(age, friendship, money, "sleepy")  	
  end,
  ["mystery"] = function() 
    _G.mystery = true
	while task.wait(5) and has_ailment("mystery") do 
	  for k,_ in AilmentsDB do
	  safeFire("AilmentsAPI/ChooseMysteryAilment", unpack({
	  	[1] = actual_pet.unique,
	  	[2] = "mystery",
	  	[3] = 1,
	  	[4] = k
	  }))
	  end
	end
	_G.mystery = false
	print(string.format("🟩 Task mystery for %s - done!", actual_pet.remote)) 
  end,
  ["pizza_party"] = function() 
	local pet = ClientData.get("pet_char_wrappers")[1]
	local cdata = ClientData.get("inventory").pets[actual_pet.unique]
	local friendship = cdata.properties.friendship_level
	local money = ClientData.get("money")
	local age = pet.pet_progression.age
	local baby_has_ailment = has_ailment_baby("pizza_party")
	emulate_location("PizzaShop")
	local deadline = os.clock() + 60
	repeat 
	  task.wait(1)
	until not has_ailment("pizza_party") or os.clock() > deadline
	if os.clock() > deadline then 
	  print(string.format("🟥 Task pizza-party for %s - Out of limits!", actual_pet.remote)) 
	  return		
	end       
	print(string.format("🟩 Task pizza-party for %s - done!", actual_pet.remote)) 
	enstat(age, friendship, money, "pizza_party", baby_has_ailment)  
  end,
  ["pet_me"] = function()
	local pet = ClientData.get("pet_char_wrappers")[1]
	local cdata = ClientData.get("inventory").pets[actual_pet.unique]
	local friendship = cdata.properties.friendship_level
	local money = ClientData.get("money")
	local age = pet.pet_progression.age
	safeFire("PetAPI/ReplicateActivePerformances", actual_pet.model, { ["FocusPet"] = true })
	task.wait(.15)
	safeFire("AilmentsAPI/ProgressPetMeAilment", actual_pet.unique)
	print(string.format("🟩 Task pet-me for %s - done!", actual_pet.remote)) 
	enstat(age, friendship, money, "pet_me")  
  end,
}
baby_ailments = {
  ["camping"] = function() 
	local money = ClientData.get("money")
	gotopart("_camp")
	emulate_location("MainMap", LocalPlayer, "Default")
	local deadline = os.clock() + 60
	local pet_has_ailment = has_ailment("camping")
	local age, friendship
	if pet_has_ailment then
  	  age = ClientData.get("pet_char_wrappers")[1].pet_progression.age
	  friendship = ClientData.get("inventory").pets[actual_pet.unique].properties.friendship_level
	end
 	repeat 
	  task.wait(1)
	until not has_ailment_baby("camping") or os.clock() > deadline
 	if os.clock() > deadline then 
	  print("🟥 Task camping for baby - Out of limits!")
	  return		
	end		
	gotopart("main")
	print("🟩 Task camping for baby - done!")
	enstat_baby(money, "camping", pet_has_ailment, { age, friendship, })
  end,
  ["hungry"] = function() 
	local money = ClientData.get("money")
	if count_of_product("food", "apple") < 3 then
	  if money == 0 then  
		print("⚠️ No money to buy food!") 
		return
	  end
  	  if money > 20 then
		safeInvoke("ShopAPI/BuyItem",
	  	  "food",
		  "apple",
		  {
			buy_count = 30
		  }
		)
	  else
		safeInvoke("ShopAPI/BuyItem",
		  "food",
		  "apple",
		  {
			buy_count = money / 2
		  }
		)
	  end
	end
	local money = ClientData.get("money")
	local deadline = os.clock() + 5
	repeat 
  	  safeFire("ToolAPI/ServerUseTool",
	    inv_get_category_unique("food", "apple"),
		"END"
	  )
	  task.wait(.5)
	until not has_ailment_baby("hungry") or os.clock() > deadline
	if os.clock() > deadline then 
	  print("🟥 Task hungry for baby - Out of limits!")
	  return		
	end	
	print("🟩 Task hungry for baby - done!")
	enstat_baby(money, "hungry")  
  end,
  ["thirsty"] = function() 
	local money = ClientData.get("money")
	if count_of_product("food", "water") == 0 then
	  if money == 0 then 
	  	print("⚠️ No money to buy food!") 
	  	return
	  end			
	  if money > 20 then
	  	safeInvoke("ShopAPI/BuyItem",
	  	  "food",
	  	  "water",
	  	  {
	  		buy_count = 20
	  	  }
	  	)
	  else 
	  	safeInvoke("ShopAPI/BuyItem",
	  	  "food",
	  	  "water",
	  	  {
	  	 	buy_count = money / 2
	  	  }
	  	)
	  end
	end
	local money = ClientData.get("money")
	local deadline = os.clock() + 5
	repeat			
	  safeFire("ToolAPI/ServerUseTool",
	    inv_get_category_unique("food", "water"),
		"END"
	  )
	  task.wait(.5)
	until not has_ailment_baby("thirsty") or os.clock() > deadline  
	if os.clock() > deadline then 
	  print("🟥 Task thirsty for baby - Out of limits!")
	  return		
	end		
	print("🟩 Task thirsty for baby - done!")
	enstat_baby(money, "thirsty")  
  end,
  ["sick"] = function() 
	local money = ClientData.get("money")
	local pet_has_ailment = has_ailment("sick")
	local age, friendship
	if pet_has_ailment then
	  age = ClientData.get("pet_char_wrappers")[1].pet_progression.age
	  friendship = ClientData.get("inventory").pets[actual_pet.unique].properties.friendship_level
	end
	emulate_location("Hospital")
	safeInvoke("HousingAPI/ActivateInteriorFurniture",
	  "f-14",
	  "UseBlock",
	  "Yes",
	  LocalPlayer.Character
	)
	task.wait(.85)
	print("🟩 Task sick for baby - done!")
	enstat_baby(money, "sick", pet_has_ailment, { age, friendship, }) 
  end,
  ["bored"] = function() 
	local money = ClientData.get("money")
	local pet_has_ailment = has_ailment("bored")
	local age, friendship
	if pet_has_ailment then
	  age = ClientData.get("pet_char_wrappers")[1].pet_progression.age
	  friendship = ClientData.get("inventory").pets[actual_pet.unique].properties.friendship_level
	end
	gotopart("_playground")
	emulate_location("MainMap", LocalPlayer, "Default")
	local deadline = os.clock() + 60
	repeat 
	  task.wait(1)
	until not has_ailment_baby("bored") or os.clock() > deadline
	if os.clock() > deadline then 
	  print("🟥 Task bored for baby - Out of limits!")
	  return		
	end		
	gotopart("main")
	print("🟩 Task bored for baby - done!")
	enstat_baby(money, "bored", pet_has_ailment, { age, friendship, })  
  end,
  ["salon"] = function() 
	local money = ClientData.get("money")
	local pet_has_ailment = has_ailment("salon")
	local age, friendship
	if pet_has_ailment then
	  age = ClientData.get("pet_char_wrappers")[1].pet_progression.age
	  friendship = ClientData.get("inventory").pets[actual_pet.unique].properties.friendship_level
	end
	emulate_location("Salon")
	local deadline = os.clock() + 60
	repeat 
	  task.wait(1)
	until not has_ailment_baby("salon") or os.clock() > deadline
	if os.clock() > deadline then 
	  print("🟥 Task salon for baby - Out of limits!")
	  return		
	end		
	print("🟩 Task salon for baby - done!")
	enstat_baby(money, "salon", pet_has_ailment, { age, friendship, }) 
  end,
  ["beach_party"] = function() 
	local money = ClientData.get("money")
	local pet_has_ailment = has_ailment("beach_party")
	local age, friendship
	if pet_has_ailment then
	  age = ClientData.get("pet_char_wrappers")[1].pet_progression.age
	  friendship = ClientData.get("inventory").pets[actual_pet.unique].properties.friendship_level
	end
	gotopart("_beach")
	emulate_location("MainMap", LocalPlayer, "Default")
	local deadline = os.clock() + 60
	repeat 
	  task.wait(1)
	until not has_ailment_baby("beach_party") or os.clock() > deadline
	if os.clock() > deadline then 
	  print("🟥 Task beach-party for baby - Out of limits!")
	  return		
	end		
	gotopart("main")
	print("🟩 Task beach-party for baby - done!")
	enstat_baby(money, "beach_party", pet_has_ailment, { age, friendship, })  
  end,
  ["dirty"] = function() 
	local money = ClientData.get("money")
	task.spawn(function() 
	  safeInvoke('HousingAPI/ActivateFurniture',
	  	LocalPlayer,
	  	furn.bath.unique,
	  	furn.bath.usepart,
	  	{
	  	  cframe = CFrame.new(LocalPlayer.Character.HumanoidRootPart.CFrame.Position)
	  	},
	  	LocalPlayer.Character
	  )
	end)
	local deadline = os.clock() + 20
	repeat 
	  task.wait(1)
	until not has_ailment_baby("dirty") or os.clock() > deadline
	StateManagerClient.exit_seat_states()
	if os.clock() > deadline then 
	  print("🟥 Task dirty for baby - Out of limits!")
	  return		
	end		
	print("🟩 Task dirty for baby - done!")
	enstat_baby(money, "dirty")  
  end,
  ["school"] = function() 
	local money = ClientData.get("money")
	local pet_has_ailment = has_ailment("school")
	local age, friendship
	if pet_has_ailment then
	  age = ClientData.get("pet_char_wrappers")[1].pet_progression.age
	  friendship = ClientData.get("inventory").pets[actual_pet.unique].properties.friendship_level
	end
	emulate_location("School")
	local deadline = os.clock() + 60
	repeat 
	  task.wait(1)
	until not has_ailment_baby("school") or os.clock() > deadline
	if os.clock() > deadline then 
	  print("🟥 Task school for baby - Out of limits!")
	  return		
	end		
	print("🟩 Task school for baby - done!")
	enstat_baby(money, "school", pet_has_ailment, { age, friendship, })  
  end,
  ["sleepy"] = function() 
	local money = ClientData.get("money")
	task.spawn(function() 
	  safeInvoke('HousingAPI/ActivateFurniture',
	  	LocalPlayer,
	  	furn.bed.unique,
	  	furn.bed.usepart,
	  	{
	  	  cframe = CFrame.new(LocalPlayer.Character.HumanoidRootPart.CFrame.Position)
	  	},
	  	LocalPlayer.Character
	  )
	end)
	local deadline = os.clock() + 20
	repeat 
	  task.wait(1)
	until not has_ailment_baby("sleepy") or os.clock() > deadline
	StateManagerClient.exit_seat_states()
	if os.clock() > deadline then 
	  print("🟥 Task sleepy for baby - Out of limits!")
	  return		
	end		
	print("🟩 Task sleepy for baby - done!")
	enstat_baby(money, "sleepy")  
  end,
  ["pizza_party"] = function() 
	local money = ClientData.get("money")
	local pet_has_ailment = has_ailment("pizza_party")
	local age, friendship
	if pet_has_ailment then
	  age = ClientData.get("pet_char_wrappers")[1].pet_progression.age
	  friendship = ClientData.get("inventory").pets[actual_pet.unique].properties.friendship_level
	end
	emulate_location("PizzaShop")
	local deadline = os.clock() + 60
	repeat 
	  task.wait(1)
	until not has_ailment_baby("pizza_party") or os.clock() > deadline
	if os.clock() > deadline then 
	  print("🟥 Task pizza-party for baby - Out of limits!")
	  return		
	end		
	print("🟩 Task pizza-party for baby - done!")
	enstat_baby(money, "pizza_party", pet_has_ailment, { age, friendship, })  
  end,
}
local function house_check() 
  if get_current_location() ~= "housing" then
  	print("🏠 Not in house, redirecting..")
  	InteriorsM.enter("housing", "MainDoor", { house_owner = LocalPlayer })
  	task.wait(.6)
  	gotopart("main")
  	return
  end
  print(string.format("🏠 House: %s", HouseClient.get_current_house_type() or "Type not detected, but in house."))
end
local function init_autofarm() 
  print("⚙️ Running pet check.")
  if count(ClientData.get("inventory").pets) < 1 then
  	Cooldown.init_autofarm = 50 
  	return
  end
  local flag = false
  local kitty_exist = check_pet_owned("2d_kitty")
  local kitty_unique = inv_get_category_unique("pets", "2d_kitty")
  if _G.InternalConfig.PrioritizeMochiMeow then
	if not actual_pet.unique or actual_pet.remote ~= "sugarfest_2026_mochi_meow" then 
      for k,v in get_owned_pets() do
   	    if v.remote == "sugarfest_2026_mochi_meow" and v.age < 6 then
	  	safeInvoke("ToolAPI/Equip",
	      k,
	  	  {
	  		use_sound_delay = true,
	  		equip_as_last = false
	  	  }
	      ) 
		  print("🐱 Found and equiped Mochi Meow.")
		  flag = true
		  _G.flag_if_no_one_to_farm = false
		  task.wait(1)
		  pet_update()
		  task.wait(.2)
		  break
	    end
      end 
    end
  end
  if kitty_exist and kitty_unique ~= actual_pet.unique then
    safeInvoke("ToolAPI/Equip",
      kitty_unique,
      {
        use_sound_delay = true,
        equip_as_last = false
      }
    )
    print("🐱 Found and equiped 2D-kitty.")
    flag = true
    _G.flag_if_no_one_to_farm = false
    task.wait(1)
    pet_update()
    task.wait(.2)
  end
  if not kitty_exist then
	if (actual_pet.unique and not equiped()) or (actual_pet.unique and actual_pet.unique ~= cur_unique()) then
	  safeInvoke("ToolAPI/Equip",
	    actual_pet.unique, 
	    {
	      use_sound_delay = true,
	      equip_as_last = false
	    }
	  )	 
	  print(string.format("🐶 Pet has been changed. Switching back to: %s", actual_pet.remote or "not pet detected."))
	end
  end
  task.wait(1)
  if not equiped() or cur_unique() ~= actual_pet.unique then
  	actual_pet.unique = false
	if _G.flag_if_no_one_to_farm then
  	  print("⚙️ Opposite farm disabled.")
	end
	_G.flag_if_no_one_to_farm = false
	_G.random_farm = false
	_G.potionfarm = false
  end 
  if not actual_pet.unique or (_G.flag_if_no_one_to_farm and not _G.potionfarm) then
	local owned_pets = get_owned_pets()
  	if _G.InternalConfig.FarmPriority == "pets" then	
  	  local found = false
  	  for _,r in ipairs(Rarities) do
  	    for k,v in pairs(owned_pets) do
  	      if v.remote ~= "practice_dog" and v.rarity == r and v.age < 6 and not _G.InternalConfig.AutoFarmFilter.PetsToExclude[v.remote] and not (v.name:lower()):match("egg") then
  	        safeInvoke("ToolAPI/Equip",
  	          k,
  	          {
  	            use_sound_delay = true,
  	            equip_as_last = false
  	          }
  	        )
  	        flag = true
  	        found = true
  	        _G.flag_if_no_one_to_farm = false
			_G.random_farm = false
  	        break
  	      end
  	    end
  	    if found then break end
  	  end
  	else 
  	  for k,v in pairs(owned_pets) do
  	    if not _G.InternalConfig.AutoFarmFilter.PetsToExclude[v.remote] and (v.name:lower()):match("egg") then
  	      safeInvoke("ToolAPI/Equip",
  	        k,
  	        {
  	          use_sound_delay = true,
  	          equip_as_last = false
  	        }
  	      )
  	      flag = true
  	      _G.flag_if_no_one_to_farm = false
  	      _G.random_farm = false
  	      break
  	    end
  	  end
  	end
  	if not flag then
  	  if _G.InternalConfig.AutoFarmFilter.OppositeFarmEnabled then
  	    if not _G.flag_if_no_one_to_farm then  
  	      print("⚙️ Enabling opposite farm..")
  	      if _G.InternalConfig.FarmPriority == "pets" then
  	      	local found = false
  	      	for _,r in ipairs(Rarities) do
  	      	  for k,v in pairs(owned_pets) do
  	      	  	if v.remote ~= "practice_dog" and v.rarity == r and not _G.InternalConfig.AutoFarmFilter.PetsToExclude[v.remote] and not (v.name:lower()):match("egg") then
  	      	  	  safeInvoke("ToolAPI/Equip",
  	      	  	  	k,
  	      	  	  	{
  	      	  	   	  use_sound_delay = true,
  	      	  	  	  equip_as_last = false
  	      	  	  	}
  	      	  	  )
  	      	  	  flag = true
  	      	  	  found = true
  	      	  	  _G.random_farm = true
  	      	  	  _G.flag_if_no_one_to_farm = true
  	      	  	  if _G.InternalConfig.AutoFarmFilter.PotionFarm then
  	      	  	  	_G.potionfarm = true
  	      	  	  end
  	      	  	  break
  	      	  	end 
  	      	  end
  	      	  if found then break end
  	      	end
  	      	if not found then
  	      	  local found = false
  	      	  for _,r in ipairs(Rarities) do
  	      	  	for k,v in pairs(owned_pets) do
  	      	  	  if v.remote ~= "practice_dog" and v.rarity == r and not _G.InternalConfig.AutoFarmFilter.PetsToExclude[v.remote] then
  	      	  	  	safeInvoke("ToolAPI/Equip",
  	      	  	  	  k,
  	      	  	  	  {
  	      	  	  	  	use_sound_delay = true,
  	      	  	  	  	equip_as_last = false
  	      	  	  	  }
  	      	  	  	)
  	      	  	  	flag = true
  	      	  	  	found = true
  	      	  	  	_G.flag_if_no_one_to_farm = true
  	      	  	  	_G.random_farm = true
  	      	  	  	break
  	      	  	  end
  	      	  	end
  	      	  	if found then break end
  	      	  end
  	      	end
  	      else
  	        local found = false
  	        for _,r in ipairs(Rarities) do
  	          for k,v in pairs(owned_pets) do
  	            if v.remote ~= "practice_dog" and v.rarity == r and not _G.InternalConfig.AutoFarmFilter.PetsToExclude[v.remote]  then
  	              safeInvoke("ToolAPI/Equip",
  	                k,
  	                {
  	                  use_sound_delay = true,
  	                  equip_as_last = false
  	                }
  	              )
  	              flag = true
  	              found = true
  	              _G.flag_if_no_one_to_farm = true
  	              _G.random_farm = true
  	              break
  	            end
  	          end
  	          if found then break end
  	        end
  	      end
  	      if not flag then
  	        local practice_dog = inv_get_category_unique("pets", "practice_dog")
  	        if practice_dog then 
  	          safeInvoke("ToolAPI/Equip",
  	            practice_dog,
  	            {
  	              use_sound_delay = true,
  	              equip_as_last = false
  	            }
  	          )
  	          flag = true
  	          _G.flag_if_no_one_to_farm = true
  	          _G.random_farm = true
  	          task.wait(2)
  	          if cur_unique() ~= practice_dog then
  	            flag = false
  	            _G.random_farm = false
  	            _G.flag_if_no_one_to_farm = false
  	          end
  	        end
  	      end
  	    end
  	  end
    end  
  	if (flag and not equiped()) then
  	  Cooldown.init_autofarm = 5
  	  return
	end
	if not _G.flag_if_no_one_to_farm and _G.random_farm then
  	  print("⚙️ Opposite farm disabled.")
  	  _G.random_farm = false
	end
	if flag then 
	  task.wait(1)
	  pet_update()
	  task.wait(.2)
	  if actual_pet.unique then
		print("🐨 New pet to farm detected:", actual_pet.remote)
	  end
	end
  end 
  local eqailments = get_equiped_pet_ailments()
  print(string.format("🔎 Detecting tasks for %s..", actual_pet.remote))
  for k,_ in pairs(eqailments) do 
  	if pet_ailments[k] then
  	  house_check()
	  if k == "mystery" then 
  	  	if not _G.mystery then
  	  	  print(formatted_pet["mystery"], actual_pet.remote)
  	  	  task.spawn(pet_ailments[k]) 
  	  	end
  	  	continue
  	  end
  	  print(formatted_pet[k], actual_pet.remote)
  	  pcall(pet_ailments[k])
  	  if CONNECTIONS.WalkLock then CONNECTIONS.WalkLock:Disconnect(); CONNECTIONS.WalkLock = nil end
  	  if CONNECTIONS.RideLock then CONNECTIONS.RideLock:Disconnect(); CONNECTIONS.RideLock = nil end
  	  Cooldown.init_autofarm = 0
  	  return
  	end
  end
  Cooldown.init_autofarm = 15
end
local function init_baby_autofarm() 
  print("⚙️ Running baby check.")
  if ClientData.get("team") ~= "Babies" then
  	safeInvoke("TeamAPI/ChooseTeam",
  	  "Babies",
  	  {
  	  	dont_respawn = true,
  	  	source_for_logging = "avatar_editor"
  	  }
  	)
  end	
  local active_ailments = get_baby_ailments()
  print("🔎 Detecting tasks for baby..")
  for k,_ in pairs(active_ailments) do
  	if baby_ailments[k] then
  	  house_check()
  	  print(formatted_baby[k])
  	  pcall(baby_ailments[k])
  	  Cooldown.init_baby_autofarm = 0
  	  return
  	end
  end
  Cooldown.init_baby_autofarm = 15
end
local function init_auto_buy()
  local farmd = StateDB.starter_value
  local cost = InventoryDB.pets[_G.InternalConfig.AutoFarmFilter.EggAutoBuy].cost
  local bc
  if cost then 
  	print("[🥚] Buying eggs..")
  	bc = math.floor(ClientData.get("money") / cost)
  	safeInvoke("ShopAPI/BuyItem",
  	  "pets",
  	  _G.InternalConfig.AutoFarmFilter.EggAutoBuy,
  	  {
  		buy_count = bc
  	  }
    )
  	print("[🥚]:[✅]", bc, "eggs bought!")
  	StateDB.starter_value = farmd
  	Cooldown.init_auto_buy = 600		
  else
  	print("[🥚]:[❌] cost of egg: %s not found, cannot buy it..")
  end
end
local function init_auto_recycle() 
  if not _G.pet_recycler_precessing then 
    local pets_to_exchange = {}
    local owned_pets = get_owned_pets()
    local value = 0
    for k,v in owned_pets do
      if v.remote == "practice_dog" then continue end
      if _G.InternalConfig.PetExchangeRarityBlacklist and _G.InternalConfig.PetExchangeRarityBlacklist[v.rarity] then continue end
      if _G.InternalConfig.PetExchangeAgeBlacklist and _G.InternalConfig.PetExchangeAgeBlacklist[v.age] then continue end
      if (v.name:lower()):match("egg") then continue end
      local ok, val = pcall(Calculator.get_pet_value, 
        { 
          kind = v.remote, 
          properties = {
            age = v.age,
            neon = v.neon,
            mega_neon = v.mega_neon,
            rideable = v.rideable,
            flyable = v.flyable
          },
        }
      ) 
      if ok then 
        value += val 
        pets_to_exchange[k] = true
      end
    end
	local val = (value + (ClientData.get("pet_recycler_manager").saved_points or 0)) 
    if val >= 4500 then 
      emulate_location("Nursery")
      if not ClientData.get("pet_recycler_manager").timestamp then
        safeInvoke("HousingAPI/ActivateInteriorFurniture",
          "f-9",
    	  "UseBlock",
    	  {
    	    action = "use",
    	    uniques = pets_to_exchange
    	  },
    	  LocalPlayer.Character
    	)
  	  task.wait(1)
	  _G.pet_recycler_precessing = true
	  local tmps = ClientData.get("pet_recycler_manager").timestamp
	  local ok, tms = pcall(LiveOpsTime.get_time_until, tmps)
	  if not ok or not tms then 
		tms = 300
	  end
	  Cooldown.init_auto_recycle = tms + 5
	  return
      end
	else
  	  print(string.format("[♻️]:[❌] Not enough points to use pet recycler (%d of 4500). Next try in [1200]s.", val))
	  Cooldown.init_auto_recycle = 300 
	  return
	end
  end
  local timestamp = ClientData.get("pet_recycler_manager").timestamp 
  if timestamp and LiveOpsTime.get_time_until(timestamp) > 1 then	
	local expr = ClientData.get("pet_recycler_manager").expected_rewards 
	if expr and expr.reward_kinds then
	  local rewards = {}
	  for _,v in ClientData.get("pet_recycler_manager").expected_rewards.reward_kinds or {} do
	  	table.insert(rewards, v)
	  end
	  emulate_location("Nursery")    
	  safeInvoke("HousingAPI/ActivateInteriorFurniture",
	    "f-9",
	    "UseBlock",
	    {
	      action = "claim"
	    },
	    LocalPlayer.Character
	  )
	  task.wait(1)
	  if not ClientData.get("pet_recycler_manager").expected_rewards or count((ClientData.get("pet_recycler_manager").expected_rewards or {})) == 0 then
        print("[♻️]:[🎁] Successfully received rewards from pet recycler:", table.unpack(rewards) .. ". Next recycle after [5]s.")
	    _G.pet_recycler_precessing = false
	    Cooldown.init_auto_recycle = 5
	    return		
	  else
        Cooldown.init_auto_recycle = 5
	    return
	  end	
    end
  end
end
local function init_auto_trade() 
  local user = _G.InternalConfig.AutoTradeFilter.PlayerTradeWith 
  local need_repeat = false
  local pets_to_send = {}
  local confirmed = false
  if game.Players:FindFirstChild(user) then
  	if not game.Players[user].Character or not game.Players[user].Character.Humanoid then
  	  Cooldown.init_auto_trade = 5
  	  print("[🔄] Waiting for player loads the game.")
  	  return 
  	end
  	local owned_pets = get_owned_pets()
  	for k,v in owned_pets do
  	  if v.remote ~= "practice_dog" then
  	  	if _G.InternalConfig.AutoTradeFilter.TradeFarmed and StateDB.total_fullgrowned[k] then
  	  	  pets_to_send[k] = true
  	  	  continue
  	  	end
  	  	if _G.InternalConfig.AutoTradeFilter.TradePriority == "eggs" and not (v.name:lower()):match("egg") then
  	  	  continue
  	  	elseif _G.InternalConfig.AutoTradeFilter.TradePriority == "pets" and (v.name:lower()):match("egg") then
  	  	  continue
  	  	end
  	  	if _G.InternalConfig.AutoTradeFilter.Blacklist.Rarity then
  	  	  if _G.InternalConfig.AutoTradeFilter.Blacklist.Rarity[v.rarity] then
  	  		continue
  	  	  end
  	  	end
  	  	if _G.InternalConfig.AutoTradeFilter.Blacklist.Age then
  	  	  if _G.InternalConfig.AutoTradeFilter.Blacklist.Age[v.age] then
  	  	  	continue
  	  	  end
  	  	end
  	  	if _G.InternalConfig.AutoTradeFilter.Blacklist.Property then
  	  	  if v.neon and _G.InternalConfig.AutoTradeFilter.Blacklist.Property["n"] then continue end
  	  	  if v.mega_neon and _G.InternalConfig.AutoTradeFilter.Blacklist.Property["m"] then continue end
  	  	  if v.flyable and _G.InternalConfig.AutoTradeFilter.Blacklist.Property["f"] then continue end
  	  	  if v.rideable and _G.InternalConfig.AutoTradeFilter.Blacklist.Property["r"] then continue end
  	  	end
  	  	if _G.InternalConfig.AutoTradeFilter.Blacklist.Friendly then
  	  	  if v.friendship > 0 then
  	  		continue
  	  	  end
  	  	end
  	  	if _G.InternalConfig.AutoTradeFilter.Blacklist.Pets then
  	  	  if _G.InternalConfig.AutoTradeFilter.Blacklist.Pets[v.remote] then
  	  	 	continue
  	  	  end
  	  	end
  	  	pets_to_send[k] = true
  	  end
  	end
  	if count(pets_to_send) == 0 then
  	  Cooldown.init_auto_trade = 1200
  	  print("[🔄]:[‼️] Internal pet list to trade is empty. Cooldown: [1200]s.")
  	  return
  	elseif count(pets_to_send) > 18 then
  	  for k in pairs(pets_to_send) do
  	  	pets_to_send[k] = nil
  	  	if count(pets_to_send) <= 18 then
  	  	  need_repeat = true
  	  	  break
  	  	end
  	  end
  	end
  	local r = send_trade_request(user)
  	if r == "No response" then
  	  print("[🔄]:[‼️] No response from:", user)
  	  Cooldown.init_auto_trade = _G.InternalConfig.AutoTradeFilter.TradeDelay
  	  return
  	elseif r == "declined" then
  	  print("[🔄]:[‼️] Trade declined by", user)
  	  Cooldown.init_auto_trade = _G.InternalConfig.AutoTradeFilter.TradeDelay
  	  return 
  	end
  	task.wait(1)
  	local deadline = os.clock() + 180
  	local ui = UIManager.apps.TradeApp
  	if ui.visible then -- dodelat
  	  ui.negotiation_decline_button.mouse_button1_click = function() print("[-] Decline button is locked for script better working.") end 
  	  ui.confirmation_decline_button.mouse_button1_click = function() print("[-] Cancel button is locked for script better working.") end 
  	  ui.negotiation_accept_button.mouse_button1_click  = function() print("[-] Accept button is locked for script better working.") end 
  	  ui.confirmation_accept_button.mouse_button1_click  = function() print("[-] Confirm button is locked for script better working.") end 
  	  ui.my_negotiation_offer_pane.add_item_callback = function() print("[-] Add item button is locked for script better working.") end
  	  pcall(function()
  	  	for k,_ in pairs(pets_to_send) do 
  	  	  safeFire("TradeAPI/AddItemToOffer", k)
  	  	  task.wait(.25)
  	  	end
  	  end)
  	  while task.wait(1) and ui.visible and os.clock() < deadline do
  	  	if ui:_get_current_trade_stage() == "negotiation" then
  	  	  if ui:_get_partner_offer().negotiated then
  	  	  	safeFire("TradeAPI/AcceptNegotiation")
  	  	  else
  	  	  	continue
  	  	  end
  	  	elseif ui:_get_current_trade_stage() == "confirmation" then
  	  	  if ui:_get_partner_offer().confirmed then
  	  	  	safeFire("TradeAPI/ConfirmTrade")
  	  	  	confirmed = true
  	  	  else
  	  	  	continue
  	  	  end
  	  	end
  	  end
  	  if os.clock() > deadline then
  	  	print("[🔄]:[‼️] Trade is taking longer than expected. Repeating after", string.format("[%d]s.", _G.InternalConfig.AutoTradeFilter.TradeDelay))
  	  	safeFire("TradeAPI/DeclineTrade")
  	  	Cooldown.init_auto_trade = _G.InternalConfig.AutoTradeFilter.TradeDelay
  	  	return
  	  end
  	else
  	  Cooldown.init_auto_trade = _G.InternalConfig.AutoTradeFilter.TradeDelay
  	  return
  	end
  	if not confirmed then
  	  print(string.format("[🔄]:[❌] Trade unsuccessed. Timeout: [%d]s.", _G.InternalConfig.AutoTradeFilter.TradeDelay))
  	  Cooldown.init_auto_trade = _G.InternalConfig.AutoTradeFilter.TradeDelay
  	  if _G.InternalConfig.AutoTradeFilter.WebhookEnabled then 
  	  	webhook(
  	  	  "Trade-Log",
  	  	  "```diff\n- Trade with " 
  	  	  .. user 
  	  	  .. " unsuccessed. Timeout: [" 
  	  	  .. _G.InternalConfig.AutoTradeFilter.TradeDelay 
  	  	  .. "]s.\n```"
  	  	)
		telegram_webhook(string.format([[
		<code>Trade-Log</code>
	    <b>Trade with %s unsuccessed. Timeout: [%d]s.</b>
		]], user, _G.InternalConfig.AutoTradeFilter.TradeDelay))
  	  	return
  	  end
  	end
  	print("[🔄]:[✅] Trade successed.")
  	if _G.InternalConfig.AutoTradeFilter.WebhookEnabled then
  	  webhook("Trade-Log", "```diff\n+ Trade with " .. user .. " succeeded.\n```")		
  	  Cooldown.init_auto_trade = 3600
  	end
  	  if need_repeat then
  	  print("⚙️ Detected more than 18 pets to trade. Trade will be repeated soon.")
  	  Cooldown.init_auto_trade = 5	
  	end
  else
  	Cooldown.init_auto_trade = 60
  end
end
local function init_lurebox_farm() 
  if count(ClientData.get("lures_2023_lure_manager").lures_map) == 0 then 
  	safeInvoke("HousingAPI/ActivateFurniture",
  	  LocalPlayer,
  	  furn.lurebox.unique,
  	  "UseBlock",
  	  {
  	  	bait_unique = inv_get_category_unique("food", "ice_dimension_2025_ice_soup_bait") 
  	  },
  	  LocalPlayer.Character
  	)
  	task.wait(2)
  	local l = ClientData.get("lures_2023_lure_manager").lures_map.BasicLure
  	if l and l.bait_kind then
  	  print("[📦]:[✅] Bait placed:", l.bait_kind)
  	else
  	  print("[📦]:[❌] Bait not placed. Repeating after [5]s.")
  	  Cooldown.init_lurebox_farm = 5
  	  return
  	end
    local tmps = ClientData.get("lures_2023_lure_manager").lure_start_timestamp 
    local ok, tms = pcall(LiveOpsTime.get_time_until, tmps)
	if not ok or not tms then 
	  tms = 3600 
	end
    Cooldown.init_lurebox_farm = tms + 5
  else
    local l = ClientData.get("lures_2023_lure_manager").lures_map.BasicLure or {}
    if not l.finished then
    local tmps = ClientData.get("lures_2023_lure_manager").lure_start_timestamp 
    local ok, tms = pcall(LiveOpsTime.get_time_until, tmps)
	if not ok or not tms then 
	  tms = 3600 
	end
    Cooldown.init_lurebox_farm = tms + 5    else
      local reward = l.reward or {kind="Unidentified reward", amount=1}
  	  safeInvoke("HousingAPI/ActivateFurniture",
  	    LocalPlayer,
  	    furn.lurebox.unique,
  	    "UseBlock",
  	    false,
  	    LocalPlayer.Character
  	  )
      task.wait(1)
      local luresmap = ClientData.get("lures_2023_lure_manager").lures_map 
      if count(luresmap) == 0 then
  	  	print(string.format("[📦]:[🎁] [%d %s] Found in lurebox!", reward.amount, reward.kind))
        Cooldown.init_lurebox_farm = 1
      else
  	  	print("[📦]:[❌] Unsuccessed to get lurebox reward. Repeating after [5]s.")
  	  	Cooldown.init_lurebox_farm = 5
      end
    end 
  end
end
local function init_gift_autoopen() 
  if count(get_owned_category("gifts")) < 1 then
  	print("📦 No gifts/chests detected.")
  	Cooldown.init_gift_autoopen = 3600
  	return
  end
  local gifts = 0
  local chests = 0
  for k,v in pairs(get_owned_category("gifts")) do
    local r = v.remote:lower()
  	if r:match("box") or r:match("chest") then
  	  safeInvoke("LootBoxAPI/ExchangeItemForReward", v.remote, k)
  	  chests += 1
  	else
  	  safeInvoke("ShopAPI/OpenGift", k)
  	  gifts += 1
  	end
  	task.wait(.15) 
  end
  print(string.format("📦 Opened %d gifts and %d chests!", gifts, chests))
  Cooldown.init_gift_autoopen = 3600 
end
local function init_auto_give_potion()
  local pet_to_grow = {}
  local owned_pets = get_owned_pets()
  local _repeat = false
  if _G.InternalConfig.AutoGivePotion ~= "any" then
  	for id,_ in pairs(_G.InternalConfig.AutoGivePotion) do
  	  local unique = inv_get_category_unique("pets", id)
  	  if unique then
  	  	local pet = owned_pets[unique]
  	  	if pet and pet.age < 6 and not (pet.name:lower()):match("egg") then
  	  	  table.insert(pet_to_grow, { unique, pet.age, pet.rarity, pet.remote, })
  	  	end 
  	  end
  	end
  else
  	for k,v in pairs(owned_pets) do
  	  if v.age < 6 and not (v.name:lower()):match("egg") then
  	  	table.insert(pet_to_grow, { k, v.age, v.rarity, v.remote, })
  	  end
  	end
  end
  if #pet_to_grow == 0 then 
  	print("🧪 No pets to grow up. Cooldown: [900]s.")
  	Cooldown.init_auto_give_potion = 900
  	return
  elseif #pet_to_grow > 1 then
  	_repeat = true
  	for k,_ in ipairs(pet_to_grow) do
  	  pet_to_grow[k] = nil
  	  if #pet_to_grow == 1 then
  	  	break
  	  end
  	end
  end
  local potions = get_potions()
  if not potions[1] and not potions[2] then 
  	print("🧪 No potions to use. Cooldown: [900]s.")
  	Cooldown.init_auto_give_potion = 900
  	return
  end	
  local potions_to_give = calculate_optimal_potions_by_rarity(pet_to_grow[1][2], pet_to_grow[1][3], potions)
  print(string.format("⚙️ Calculated optimal count of potion to use based on total potions count and pet rarity: [%d Age potions] and [%d Tiny age potions].", potions_to_give[1], potions_to_give[2]))
  local equiped_pet = ClientData.get("pet_char_wrappers")[1]
  if equiped_pet then
  	safeInvoke("ToolAPI/Unequip",
  	  equiped_pet.pet_unique,
  	  {
  	 	use_sound_delay = true,
  		equip_as_last = false
  	  }
  	)
  end
  task.wait(1)
  safeInvoke("ToolAPI/Equip",
  	pet_to_grow[1][1],
  	{
  	  use_sound_delay = true,
  	  equip_as_last = false
  	}
  )
  if count(potions_to_give[1]) > 0 then
  	local main = nil
  	local others = {}
  	for k,_ in pairs(potions_to_give[1]) do
  	  if main then 
  	  	table.insert(others, k)
  	  else 
  	  	main = k 
  	  end
  	end
  	safeInvoke("PetObjectAPI/CreatePetObject",
  	  "__Enum_PetObjectCreatorType_2",
  	  {
  	  	additional_consume_uniques = {
  	  	  table.unpack(others)
  	  	},
  	  	pet_unique = pet_to_grow[1][1],
  	  	unique_id = main
  	  }
  	)
  	task.wait(15)
  end
  if count(potions_to_give[2]) > 0 then
  	task.wait(5)
  	local main = nil
  	local others = {}
  	for k,_ in pairs(potions_to_give[2]) do
  	  if main then 
  	  	table.insert(others, k)
  	  else 
  	  	main = k 
  	  end
  	end
  	safeInvoke("PetObjectAPI/CreatePetObject",
  	  "__Enum_PetObjectCreatorType_2",
  	  {
  	  	additional_consume_uniques = {
  	  	  table.unpack(others)
  	  	},
  	  	pet_unique = pet_to_grow[1][1],
  	  	unique_id = main
  	  }
  	)
  	task.wait(12)
  end
  print("🧪 potions used on pet:", pet_to_grow[1][4])
  if cur_unique() == pet_to_grow[1][1] and ClientData.get("pet_char_wrappers")[1].pet_progression.age == 6 then
  	print("✅", pet_to_grow[1][4], "now full-grown!")
  	farmed.pets_fullgrown += 1
  	update_gui("fullgrown", farmed.pets_fullgrown)
  end
  safeInvoke("ToolAPI/Equip",
  	equiped_pet.pet_unique or actual_pet.unique or "",
  	{
  	  use_sound_delay = true,
  	  equip_as_last = false
  	}
  )
  if _repeat then 
  	print("⚙️ Detected more than 1 pet to grow up.")
  	Cooldown.init_auto_give_potion = 1
  	return
  end
  Cooldown.init_auto_give_potion = 900
end
local function init_auto_neon()
  local owned = get_owned_pets()
  local internal_expected = _G.InternalConfig.AutoNeon
  local internal_to_process = {}
  for k,_ in pairs(internal_expected) do
    if count_of_product("pets", k) > 3 then
	  internal_to_process[k] = {}
	end
  end
  if count(internal_to_process) == 0 then
	print("[🧿]:[❌] Expected pets for make Neon not found.")
    Cooldown.auto_neon = 900
	return  
  end
  for k,v in pairs(internal_to_process) do
    local count = 0
	local _index = k
	local _temp_unique_set = {}
	for a,b in pairs(owned) do
	  if b.remote == v and b.age == 6 then
		count += 1
		table.insert(_temp_unique_set, a)
	  end
	end
	if count > 3 then
	  internal_to_process[_index] = _temp_unique_set
	else
	  internal_to_process[_index] = nil
	end
  end
  for _,v in pairs(internal_to_process) do
	emulate_location("Cave")
    local ok, _ = safeInvoke("PetAPI/DoNeonFusion", table.unpack(v)) 
	task.wait(2)
	if ok then 
	  print("[🧿]:[✅] Pet is Neon now!")
	end
  end
  Cooldown.auto_neon = 1800
end
local function init_auto_mega_neon()
  local owned = get_owned_pets()
  local internal_expected = _G.InternalConfig.AutoNeon
  local internal_to_process = {}
  for k,_ in pairs(internal_expected) do
    if count_of_product("pets", k) > 3 then
	  internal_to_process[k] = {}
	end
  end
  if count(internal_to_process) == 0 then
	print("[🧿]:[❌] Expected pets for make MegaNeon not found.")
    Cooldown.auto_mega_neon = 900
	return  
  end
  for k,v in pairs(internal_to_process) do
    local count = 0
	local _index = k
	local _temp_unique_set = {}
	for a,b in pairs(owned) do
	  if b.remote == v and b.neon then
		count += 1
		table.insert(_temp_unique_set, a)
	  end
	end
	if count > 3 then
	  internal_to_process[_index] = _temp_unique_set
	else
	  internal_to_process[_index] = nil
	end
  end
  for _,v in pairs(internal_to_process) do
	emulate_location("Cave")
    local ok, _ = safeInvoke("PetAPI/DoNeonFusion", table.unpack(v)) 
	task.wait(2)
	if ok then 
	  print("[🧿]:[✅] Pet is MegaNeon now!")
	end
  end
  Cooldown.auto_mega_neon = 1800
end
local function init_send_webhook_discord() 
  local desc = string.format([[
  > 💸 Money Earned - [ **%d** ]
  > 📈 Pets Full-grown - [ **%d** ]
  > 🐶 Pet Needs Completed - [ **%d** ]
  > 🧪 Potions Farmed - [ **%d** ]
  > 🧸 Friendship Levels Farmed - [ **%d** ]
  > 👶 Baby Needs Completed - [ **%d** ]
  > 🥚 Eggs Hatched - [ **%d** ]
  > 🍬 Candy Eggs - [ **%d** ]
  ---------------------------------------
  > 💸 Total Bucks - [ **%d** ]
  > 🍬 Total Candy Eggs - [ **%d** ]
  ---------------------------------------
  > ⏰ Runtime - [ **%s** ]
  ]],
  farmed.money,
  farmed.pets_fullgrown,
  farmed.ailments,
  farmed.potions,
  farmed.friendship_levels,
  farmed.baby_ailments,
  farmed.eggs_hatched,
  farmed.event_currency,
  ClientData.get("money"),
  ClientData.get("eggs_2026") or 0,
  format_time(farmed.time)
)
webhook(
  "Farm-Log",
  desc
)
  Cooldown.discord_webhook_send_delay = _G.InternalConfig.WebhookSendDelay
end
local function init_send_webhook_telegram()
  local msg = string.format([[
  **Farm-Log**
  <code>%s</code>
  <b>💸 Money Earned</b> – <code>%d</code>
  <b>📈 Pets Full-grown</b> – <code>%d</code>
  <b>🐶 Pet Needs Completed</b> – <code>%d</code>
  <b>🧪 Potions Farmed</b> – <code>%d</code>
  <b>🧸 Friendship Levels Farmed</b> – <code>%d</code>
  <b>👶 Baby Needs Completed</b> – <code>%d</code>
  <b>🥚 Eggs Hatched</b> – <code>%d</code>
  <b>🍬 Candy Eggs</b> – <code>%d</code>
  -----------------------------------------------
  <b>💸 Total Bucks</b> – <code>%d</code>
  <b>🍬 Total Candy Eggs</b> – <code>%d</code>
  -----------------------------------------------
  <b>⏰ Runtime</b> – <code>%s</code>
  ]],
  LocalPlayer.Name,
  farmed.money,
  farmed.pets_fullgrown,
  farmed.ailments,
  farmed.potions,
  farmed.friendship_levels,
  farmed.baby_ailments,
  farmed.eggs_hatched,
  farmed.event_currency,
  ClientData.get("money"),
  ClientData.get("eggs_2026") or 0,
  format_time(farmed.time)
  )
  telegram_webhook(msg)
  Cooldown.telegram_webhook_send_delay = _G.InternalConfig.WebhookSendDelay
end
function collect_dailies()
  print("[📋] Looking and processing vanilla dailies..")
  ReplicatedStorage.adoptme_new_net["adoptme_new.modules.Dailies.DailiesNetService:9"]:FireServer("vanilla") -- dailies
  ReplicatedStorage.adoptme_new_net["adoptme_new.modules.Dailies.DailiesNetService:15"]:FireServer("vanilla") --main dailie 
  local vanilla = ClientData.get("dailies_manager")['serialized_tabs']['vanilla']
  if not vanilla.active_dailies or count(vanilla.active_dailies) == 0 then
	print("[📋]:[✅] All vanilla dailies completed.")
	local tms = LiveOpsTime.get_time_until(vanilla.bext_distribution_timestamp) or 3600
	Cooldown.daily_rewards_cooldown = tms + 5
	return
  end
  Cooldown.daily_rewards_cooldown = 300
end
local function init_looping_currency_update()
  calculate_money()
  Event.calculate_currency()
  Cooldown.awaiting_currency_update = 60
end
function Event.marshmallow_autocollect() 
  print("[🍭] Trying to collect river eggs..")
  for _,v in ipairs(marshmallow) do
    ReplicatedStorage.adoptme_new_net["adoptme_legacy_shared.ContentPacks.Sugarfest2026.Game.CocoadileRiver.ChocolateRiverNet:6"]:FireServer(unpack({
      [1] = {
        ["interior_name"] = "MainMap",
        ["marshmallow_ids"] = {
          [1] = v
        }
      }
    }))
    task.wait(.26)
  end
  task.wait(.5)
  ReplicatedStorage.adoptme_new_net["adoptme_legacy_shared.ContentPacks.Sugarfest2026.Game.CocoadileRiver.ChocolateRiverNet:14"]:FireServer()
  print("[🍭]:[✅] River eggs collected.")
  Event.calculate_currency()
  Cooldown.Event.marshmallow_autocollect = 120
end
function Event.calculate_currency()
  update_gui("event_currency", (ClientData.get("eggs_2026") or 0) - Event.starter_value)
  update_gui("total_event_currency", (ClientData.get("eggs_2026") or 0))
end
function Event.get_sugar_dices() 
  local dices = {}
  local gifts = ClientData.get("inventory").gifts
  for _,v in gifts do
	if v.id == "sugarfest_2026_dice" or v.id == "sugarfest_2026_custom_dice" then
      dices[v.unique] = v
	end
  end
  if count(dices) == 0 then return nil end
  return dices
end
function Event.try_use_dices()
  local sugar_dices = Event.get_sugar_dices()
  if not sugar_dices then return end
  for k,v in sugar_dices do
	emulate_location("MainMap", LocalPlayer, "Sugarfest2026")
	if v.id == "sugarfest_2026_dice" then
	  ReplicatedStorage.adoptme_new_net["adoptme_legacy_shared.ContentPacks.Sugarfest2026.Game.BoardGame.BoardGameNetService:10"]:FireServer({["dice_item_unique"] = k})	
	else
	  ReplicatedStorage.adoptme_new_net["adoptme_legacy_shared.ContentPacks.Sugarfest2026.Game.BoardGame.BoardGameNetService:10"]:FireServer({dice_item_unique = k, supplied_distance = 6})
	end
	print("[🎲]:[✅] Sugar dice used.")
	task.wait(1.5)
  end
  Event.calculate_currency()
end
function Event.collect_dailies_rewards()
  print("[📋] Looking and processing sugarfest dailies..")
  ReplicatedStorage.adoptme_new_net["adoptme_new.modules.Dailies.DailiesNetService:9"]:FireServer("sugarfest")
  ReplicatedStorage.adoptme_new_net["adoptme_new.modules.Dailies.DailiesNetService:15"]:FireServer("sugarfest") -- custom dice
  local sugarfest = ClientData.get("dailies_manager")['serialized_tabs']['sugarfest']
  if not sugarfest.active_dailies or count(sugarfest.active_dailies) == 0 then
	print("[📋]:[✅] All sugarfest dailies completed.")
	local tms = LiveOpsTime.get_time_until(sugarfest.bext_distribution_timestamp) or 3600
	Cooldown.Event.daily_rewards_cooldown = tms + 5
	return
  end
  Cooldown.Event.daily_rewards_cooldown = 300
end
function Event.list_candy_chisels()
  local chisels = {}
  local gifts = ClientData.get("inventory").gifts
  for _, v in gifts do
	if v.id == "sugarfest_2026_candy_chisel" then
	  chisels[v.unique] = v
	end	
  end
  if count(chisels) == 0 then return nil end
  return chisels
end
function Event.get_daily_dice()
  local tms = LiveOpsTime.get_time_until(ClientData.get("board_game_daily_refresh_cycle_timestamp").timestamp)
  if ClientData.get("board_game_manager").free_dice_claimed then
    print("[🎲]:[✅] Daily sugar dice is already collected.")
	Cooldown.Event.daily_dice_cooldown = (tms + 5) or 3600
	return
  end
  ReplicatedStorage.adoptme_new_net["adoptme_legacy_shared.ContentPacks.Sugarfest2026.Game.BoardGame.BoardGameNetService:23"]:FireServer()
  print("[🎲]:[✅] Daily sugar dice collected.")
  Cooldown.Event.daily_dice_cooldown = tms + 5
end
function Event.buy_missing_mallets()
  local mallet_count = #Event.list_mochi_mallets()
  local event_currency = ClientData.get("eggs_2026")
  local active_stamps = count(ClientData.get("mochi_stump_hp"))
  local to_buy = (5 - active_stamps) - mallet_count
  if to_buy == 0 then return true end
  if event_currency >= to_buy * 25000 then
	local s = ClientData.get("eggs_2026") or 0
    safeInvoke("ShopAPI/BuyItem", "gifts", "sugarfest_2026_mochi_mallet", { buy_count = to_buy })
    task.wait(.3)
	local after = ClientData.get("eggs_2026") or 0
	local spent = s - after
	Event.starter_value = Event.starter_value - spent
	if #Event.list_mochi_mallets() >= 5 then 
      print(string.format("[🍥]:[✅] Successfully bought %d mochi mallets.", to_buy))
      return true
    end
  else
    print(string.format("[🍥]:[❌] Not enough Candy Eggs to buy %d mochi mallets.", to_buy))
    return false
  end
end
function Event.list_mochi_mallets()
  local mochi_mallets = {}
  local gifts = ClientData.get("inventory").gifts
  for _,v in gifts do
    if v.id == "sugarfest_2026_mochi_mallet" then
      table.insert(mochi_mallets, v.unique)
    end
  end
  return mochi_mallets
end
function Event.play_mochi_stump_minigame()
  if LiveOpsTime.get_is_day() then 
	print("[🍥] Mochi minigame is only avaiable at night!")
    Cooldown.Event.play_mochi_stump_minigame = 60
    return
  end
  task.wait(.5)
  local done = count((ClientData.get("mochi_stump_hp")) or 0)
  local remaining = 5 - done
  if remaining <= 0 then
	print("[🍥] Mochi minigame already played this night!")
	Cooldown.Event.play_mochi_stump_minigame = 60
	return 
  end
  for i = 1, remaining do 
    if not Event.buy_missing_mallets() then 
      Cooldown.Event.play_mochi_stump_minigame = 300
      return
    end 
    local mallets = Event.list_mochi_mallets()
    local current_stamp = count(ClientData.get("mochi_stump_hp"))
    for s = 1, 3 do 
	  print(string.format("[🍥] Processing %d stamp %d time..", i, s))
      ReplicatedStorage.adoptme_new_net["adoptme_legacy_shared.ContentPacks.Sugarfest2026.Game.MochiCat.MochiCatNet:11"]:InvokeServer(
        {
          stump_id = tostring((current_stamp + 1)),
          item_unique_id = mallets[1]
        }
      )
	  task.wait(.5)
    end
    task.wait(.3)
    if count(ClientData.get("mochi_stump_hp")) == 5 then
      print(string.format("[🍥]:[✅] Succesffully processed all mochi stumps. Mochi Meow received!", current_stamp))
      Cooldown.Event.play_mochi_stump_minigame = 60
    end
  end
end
local function __init_babypet_autofarm() 
  while task.wait(1) do
	if _G.CLIENT_HARD_LOCK then continue end
    if _G.InternalConfig.FarmPriority then
      if Cooldown.init_autofarm and Cooldown.init_autofarm <= 0 then
		Cooldown.init_autofarm = nil
      	local res = pcall(init_autofarm)
		if not res then
		  Cooldown.init_autofarm = 15
		end
      end
    end
    if _G.InternalConfig.BabyAutoFarm then
      if Cooldown.init_baby_autofarm and Cooldown.init_baby_autofarm <= 0 then
		Cooldown.init_baby_autofarm = nil
      	local res = pcall(init_baby_autofarm)
		if not res then
		  Cooldown.init_baby_autofarm = 15	
		end
      end
    end
  end
  if _G.InternalConfig.AutoGivePotion then
    if Cooldown.init_auto_give_potion and Cooldown.init_auto_give_potion <= 0 then
      Cooldown.init_auto_give_potion = nil
      local res = pcall(init_auto_give_potion)
      if not res then
       Cooldown.init_auto_give_potion = 900
      end
    end
  end
end
local function __init()
  Cooldown.discord_webhook_send_delay = _G.InternalConfig.WebhookSendDelay
  Cooldown.telegram_webhook_send_delay = _G.InternalConfig.WebhookSendDelay
  while task.wait(1) do
	local cd = Cooldown
	cd.init_auto_buy = cd.init_auto_buy and math.max(0, cd.init_auto_buy - 1)
	cd.init_auto_recycle = cd.init_auto_recycle and math.max(0, cd.init_auto_recycle - 1)
	cd.init_auto_trade = cd.init_auto_trade and math.max(0, cd.init_auto_trade - 1)
	cd.init_lurebox_farm = cd.init_lurebox_farm and math.max(0, cd.init_lurebox_farm - 1)
	cd.init_gift_autoopen = cd.init_gift_autoopen and math.max(0, cd.init_gift_autoopen - 1)
	cd.discord_webhook_send_delay = cd.discord_webhook_send_delay and math.max(0, cd.discord_webhook_send_delay - 1)
	cd.telegram_webhook_send_delay = cd.telegram_webhook_send_delay and math.max(0, cd.telegram_webhook_send_delay - 1)
	cd.watchdog = cd.watchdog and math.max(0, cd.watchdog - 1)
	cd.init_autofarm = cd.init_autofarm and math.max(0, cd.init_autofarm - 1)
	cd.init_baby_autofarm = cd.init_baby_autofarm and math.max(0, cd.init_baby_autofarm - 1)
	cd.init_auto_give_potion = cd.init_auto_give_potion and math.max(0, cd.init_auto_give_potion - 1)
	cd.auto_neon = cd.auto_neon and math.max(0, cd.auto_neon - 1)
	cd.auto_mega_neon = cd.auto_mega_neon and math.max(0, cd.auto_mega_neon - 1)
   	cd.Event.marshmallow_autocollect = cd.Event.marshmallow_autocollect and math.max(0, cd.Event.marshmallow_autocollect - 1)
	cd.Event.daily_dice_cooldown = cd.Event.daily_dice_cooldown and math.max(0, cd.Event.daily_dice_cooldown - 1)
	cd.Event.daily_rewards_cooldown = cd.Event.daily_rewards_cooldown and math.max(0, cd.Event.daily_rewards_cooldown - 1)
	cd.Event.try_use_inventory_dices = cd.Event.try_use_inventory_dices and math.max(0, cd.Event.try_use_inventory_dices - 1)
	cd.awaiting_currency_update = cd.awaiting_currency_update and math.max(0, cd.awaiting_currency_update - 1)
	cd.daily_rewards_cooldown = cd.daily_rewards_cooldown and math.max(0, cd.daily_rewards_cooldown - 1)
	cd.Event.play_mochi_stump_minigame = cd.Event.play_mochi_stump_minigame and math.max(0, cd.Event.play_mochi_stump_minigame - 1)
	if _G.CLIENT_HARD_LOCK then continue end
	if _G.InternalConfig.LureboxFarm and cd.init_lurebox_farm == 0 then
	  cd.init_lurebox_farm = nil
	  task.spawn(function()
	  	pcall(init_lurebox_farm)
	  end)
	end
	if _G.InternalConfig.AutoFarmFilter.EggAutoBuy and cd.init_auto_buy == 0 then
	  cd.init_auto_buy = nil
	  task.spawn(function() 
		pcall(init_auto_buy)
	  end)
	end
	if _G.InternalConfig.GiftsAutoOpen and cd.init_gift_autoopen == 0 then
	  cd.init_gift_autoopen = nil
	  task.spawn(function()
		pcall(init_gift_autoopen)
	  end)
    end
	if _G.InternalConfig.AutoRecyclePet and cd.init_auto_recycle == 0 then
	  cd.init_auto_recycle = nil
	  task.spawn(function()   
		pcall(init_auto_recycle)
	  end)
	end
	if _G.InternalConfig.AutoNeon and cd.auto_neon == 0 then
	  cd.auto_neon = nil
	  task.spawn(function() 
	    pcall(init_auto_neon)
	  end)
	end
	if _G.InternalConfig.AutoMegaNeon and cd.auto_mega_neon == 0 then
	  cd.auto_mega_neon = nil
	  task.spawn(function() 
	    pcall(init_auto_mega_neon)
	  end)
	end
	if _G.InternalConfig.PetAutoTrade and cd.init_auto_trade == 0 then
	  cd.init_auto_trade = nil
	  task.spawn(function() 
		pcall(init_auto_trade)
	  end)
	end
    if cd.Event.daily_dice_cooldown == 0 then
      cd.Event.daily_dice_cooldown = nil
      task.spawn(function() 
  	    pcall(Event.get_daily_dice)
      end)
    end
	if cd.Event.daily_rewards_cooldown == 0 then
	  cd.Event.daily_rewards_cooldown = nil
	  task.spawn(function() 
	  	pcall(Event.collect_dailies_rewards)
	  end)
	end
    if Cooldown.Event.try_use_inventory_dices == 0 then
      Cooldown.Event.try_use_inventory_dices = nil
      task.spawn(function() 
     	pcall(Event.try_use_dices)
  		Cooldown.Event.try_use_inventory_dices = 300 -- специально убрал if not res потоучто и так и так кулдаун 300 секунд.
  	  end)
    end
    if cd.Event.marshmallow_autocollect == 0 then
      cd.Event.marshmallow_autocollect = nil
      task.spawn(function()
        pcall(Event.marshmallow_autocollect)
      end)
	end
		if _G.InternalConfig.PlayMochiStumpMinigame and cd.Event.play_mochi_stump_minigame == 0 then
	  cd.Event.play_mochi_stump_minigame = nil
	  task.spawn(function()
	    pcall(Event.play_mochi_stump_minigame)
		if not cd.Event.play_mochi_stump_minigame then
		  cd.Event.play_mochi_stump_minigame = 60
		end
	  end)
	end
	if cd.awaiting_currency_update == 0 then
	  cd.awaiting_currency_update = nil
	  task.spawn(function() 
		pcall(init_looping_currency_update)
	  end)
	end	
	if cd.daily_rewards_cooldown == 0 then
	  cd.daily_rewards_cooldown = nil
	  task.spawn(function()
		pcall(collect_dailies)
	  end)
	end
	if _G.InternalConfig.DiscordWebhookURL and cd.discord_webhook_send_delay == 0 then
	  cd.discord_webhook_send_delay = nil
	  task.spawn(function()
	  	pcall(init_send_webhook_discord)
	  end)
	end
	if _G.InternalConfig.TelegramWebhooksEnabled and cd.telegram_webhook_send_delay == 0 then
	  cd.telegram_webhook_send_delay = nil
	  task.spawn(function()
	  	pcall(init_send_webhook_telegram)
	  end)
	end
	if cd.watchdog == 0 then
	  task.spawn(function() 
		pcall(function() 
		  print("[Watchdog] Lua Memory Usage:", gcinfo()/1024, "Mb")
		  print("[Watchdog] Client Memory Usage:", Stats:GetTotalMemoryUsageMb(), "Mb")
		  cd.watchdog = 60
		end)
	  end)
	end
  end
end 
local function license() 
  if loader("TradeLicenseHelper").player_has_trade_license(LocalPlayer) then
  	print("[📃]:[✅] License found.")
  else
  	print("[📃] License not found, trying to get..")
  	safeFire("SettingsAPI/SetBooleanFlag", "has_talked_to_trade_quest_npc", true)
  	safeFire("TradeAPI/BeginQuiz")
  	task.wait(.2)
  	for _,v in pairs(ClientData.get("trade_license_quiz_manager").quiz) do
      safeFire("TradeAPI/AnswerQuizQuestion", v.answer)
  	end
  	print("[📃]:[✅] License received.")
  end
end
;(function() 
  for k, v in pairs(getupvalue(require(ReplicatedStorage.ClientModules.Core:WaitForChild("RouterClient"):WaitForChild("RouterClient")).init, 7)) do
  	v.Name = k
  end
  print("[+] API dehashed.")
end)()
;(function() 
  local Config = getgenv().Config
  if Config.NEINCRAFT_IS_THE_BEST_MINECRAFT_MOD ~= true then
    LocalPlayer:Kick("NEINCRAFT_IS_THE_BEST_MINECRAFT_MOD must be true!!!")
    error("", 0)
  end
  if type(Config.farm_priority) == "string" then
    _G.InternalConfig.AutoFarmFilter = {}
  	if not Config.farm_priority:match("^%s*$") then 
  	  if Config.farm_priority:lower() == "eggs" or Config.farm_priority:lower() == "pets" then
  	  	_G.InternalConfig.FarmPriority = Config.farm_priority
  	  	if type(Config.auto_farm_filter.pets_to_exclude) == "string" then
  	  	  _G.InternalConfig.AutoFarmFilter.PetsToExclude = {}
  	  	  if not Config.auto_farm_filter.pets_to_exclude:match("^%s*$") then 
			for v in Config.auto_farm_filter.pets_to_exclude:gmatch("([^;]+)") do
			  local found = false
			  local name = v:lower()
			  for id,tab in pairs(InventoryDB.pets) do
			    if tab.name:lower() == name then
				  _G.InternalConfig.AutoFarmFilter.PetsToExclude[id] = true
				  found = true
				  break
				end 
			  end
			  if not found then
			   print(string.format("[!] [auto_farm_filter.pets_to_exclude] Wrong [%s] name.", v))
			  end
			end
  	  	  	if count(_G.InternalConfig.AutoFarmFilter.PetsToExclude) == 0 then
  	  	  	  print("[!] [auto_farm_filter.pets_to_exclude] No valid pet names provided. Option is disabled.")
  	  	  	  _G.InternalConfig.AutoFarmFilter.PetsToExclude = {}
  	  	  	end
  	  	  end
  	  	else
  	  	  LocalPlayer:Kick("[auto_farm_filter.pets_to_exclude] Wrong datatype. Exiting.")
		  error("", 0)
  	  	end
  	  	if type(Config.auto_farm_filter.potion_farm) == "boolean" then 
  	  	  _G.InternalConfig.AutoFarmFilter.PotionFarm = false
  	  	  if Config.auto_farm_filter.potion_farm then	
  	  	  	if _G.InternalConfig.FarmPriority == "pets" then 
  	  	  	  _G.InternalConfig.AutoFarmFilter.PotionFarm = true
  	  	  	end
  	  	  end
  	  	else 
  	  	  LocalPlayer:Kick("[auto_farm_filter.potion_farm] Wrong datatype. Exiting.")
		  error("", 0)
  	  	end
  	  	if type(Config.auto_farm_filter.egg_auto_buy) == "string" then
  	  	  if not (Config.auto_farm_filter.egg_auto_buy):match("^%s*$") then 
			local found = false
			local name = Config.auto_farm_filter.egg_auto_buy:lower()
			for id,tab in pairs(InventoryDB.pets) do
			  if tab.name:lower() == name then
				_G.InternalConfig.AutoFarmFilter.EggAutoBuy = id
				found = true
				break
			  end 
			end
			if not found then
			  _G.InternalConfig.AutoFarmFilter.EggAutoBuy = false
			  print(string.format("[!] [auto_farm_filter.egg_auto_buy] Wrong [%s] name. Option is disabled.", Config.AutoFarmFilter.EggAutoBuy))
			end
		  else
			_G.InternalConfig.AutoFarmFilter.EggAutoBuy = false
		  end
  	  	else
  	  	  LocalPlayer:Kick("[auto_farm_filter.egg_auto_buy] Wrong datatype. Exiting.")
		  error("", 0)
  	  	end
  	  	if type(Config.auto_farm_filter.opposite_farm_enabled) == "boolean" then
  	  	  _G.InternalConfig.AutoFarmFilter.OppositeFarmEnabled = false
  	  	  if _G.InternalConfig.FarmPriority then
  	  	  	_G.InternalConfig.AutoFarmFilter.OppositeFarmEnabled = Config.auto_farm_filter.opposite_farm_enabled
  	  	  end
  	  	else
  	  	  LocalPlayer:Kick("[auto_farm_filter.opposite_farm_enabled] Wrong datatype. Exiting.")
		  error("", 0)
  	  	end
  	  else
  	  	LocalPlayer:Kick("[farm_priority] Wrong value. Exiting.")
		error("", 0)
  	  end
  	else 
  	  _G.InternalConfig.FarmPriority = false
  	end
  else  
  	LocalPlayer:Kick("[farm_priority] Wrong datatype. Exiting.")
	error("", 0)
  end  
  if type(Config.baby_auto_farm) == "boolean" then 
  	_G.InternalConfig.BabyAutoFarm = Config.baby_auto_farm
  else
  	LocalPlayer:Kick("[baby_auto_farm] Wrong datatype. Exiting.")
	error("", 0)
  end
  if type(Config.lurebox_farm) == "boolean" then
  	_G.InternalConfig.LureboxFarm = Config.lurebox_farm
  else
  	LocalPlayer:Kick("[lurebox_farm] Wrong datatype. Exiting.")
	error("", 0)
  end
  if type(Config.gifts_auto_open) == "boolean" then
  	_G.InternalConfig.GiftsAutoOpen = Config.gifts_auto_open
  else
  	LocalPlayer:Kick("[gifts_auto_open] Wrong datatype. Exiting.")
	error("", 0)
  end
  if type(Config.auto_give_potion) == "string" then
  	if not (Config.auto_give_potion):match("^%s*$") then 	
	  if Config.auto_give_potion == "any" then
		_G.InternalConfig.AutoGivePotion = "any"	
	  else
	    _G.InternalConfig.AutoGivePotion = {}
		for v in Config.auto_give_potion:gmatch("([^;]+)") do
		  local found = false
		  local name = v:lower()
		  for id,tab in pairs(InventoryDB.pets) do
		    if tab.name:lower() == name then
			  _G.InternalConfig.AutoGivePotion[id] = true
			  found = true
		 	  break
			end 
		  end
		  if not found then
		   print(string.format("[!] [auto_give_potion] Wrong [%s] name.", v))
		  end
		end
		if count(_G.InternalConfig.AutoGivePotion) == 0 then
		  print("[!] [auto_give_potion] No valid pet names provided. Option is disabled.")
		  _G.InternalConfig.AutoGivePotion = false
		end
	  end
  	else
  	  _G.InternalConfig.AutoGivePotion = false
  	end
  else
  	LocalPlayer:Kick("[auto_give_potion] Wrong datatype. Exiting.")
	error("", 0)
  end
  if type(Config.auto_neon) == "string" then
  	if not (Config.auto_neon):match("^%s*$") then 	
	  _G.InternalConfig.AutoNeon = {}
	  for v in Config.auto_neon:gmatch("([^;]+)") do
	    local found = false
	    local name = v:lower()
	    for id,tab in pairs(InventoryDB.pets) do
	      if tab.name:lower() == name then
	  	    _G.InternalConfig.AutoNeon[id] = {}
	  	    found = true
	   	    break
	  	  end 
	    end
	    if not found then
	      print(string.format("[!] [auto_neon] Wrong [%s] name.", v))
	    end
	  end
	  if count(_G.InternalConfig.AutoNeon) == 0 then
	    print("[!] [auto_neon] No valid pet names provided. Option is disabled.")
	    _G.InternalConfig.AutoNeon = false
	  end  
  	else
  	  _G.InternalConfig.AutoNeon = false
  	end
  else
  	LocalPlayer:Kick("[auto_neon] Wrong datatype. Exiting.")
	error("", 0)
  end
  if type(Config.auto_mega_neon) == "string" then
  	if not (Config.auto_mega_neon):match("^%s*$") then 	
	  _G.InternalConfig.AutoMegaNeon = {}
	  for v in Config.auto_mega_neon:gmatch("([^;]+)") do
	    local found = false
	    local name = v:lower()
	    for id,tab in pairs(InventoryDB.pets) do
	      if tab.name:lower() == name then
	  	    _G.InternalConfig.AutoMegaNeon[id] = {}
	  	    found = true
	   	    break
	  	  end 
	    end
	    if not found then
	      print(string.format("[!] [auto_mega_neon] Wrong [%s] name.", v))
	    end
	  end
	  if count(_G.InternalConfig.AutoNeon) == 0 then
	    print("[!] [auto_mega_neon] No valid pet names provided. Option is disabled.")
	    _G.InternalConfig.AutoMegaNeon = false
	  end  
  	else
  	  _G.InternalConfig.AutoMegaNeon = false
  	end
  else
  	LocalPlayer:Kick("[auto_mega_neon] Wrong datatype. Exiting.")
	error("", 0)
  end
  if type(Config.auto_recycle_pet) == "boolean" then 
  	if Config.auto_recycle_pet then
  	  _G.InternalConfig.AutoRecyclePet = true
  	  if type(Config.pet_exchange_rarity_blacklist) == "string" then 
  	  	if not Config.pet_exchange_rarity_blacklist:match("^%s*$") then 
  	  	  _G.InternalConfig.PetExchangeRarityBlacklist = {}
  	  	  for v in Config.pet_exchange_rarity_blacklist:gmatch("([^;]+)") do
  	  	  	if PetRarities[v:lower()] then
  	  	  	  _G.InternalConfig.PetExchangeRarityBlacklist[v:lower()] = true
  	  	  	else
  	  	  	  print(string.format("[!] [pet_exchange_rarity_blacklist] Wrong [%s] rarity.", v))
  	  	  	end
  	  	  end
  	  	  if count(_G.InternalConfig.PetExchangeRarityBlacklist) == 0 then
  	  	  	print("[!] [pet_exchange_rarity_blacklist] No valid rarities provided. Option is disabled.")
  	  	  	_G.InternalConfig.PetExchangeRarityBlacklist = false
  	  	  end
  	  	else
  	  	  _G.InternalConfig.PetExchangeRarityBlacklist = false
  	  	end
  	  else
  	  	LocalPlayer:Kick("[pet_exchange_rarity_blacklist] Wrong datatype. Exiting.")
		error("", 0)
  	  end
  	  if type(Config.pet_exchange_age_blacklist) == "string" then 
  	  	if not (Config.pet_exchange_age_blacklist):match("^%s*$") then 
  	  	  _G.InternalConfig.PetExchangeAgeBlacklist = {}
  	  	  for v in Config.pet_exchange_age_blacklist:gmatch("([^;]+)") do
  	  	  	if PetAges[v:lower()] then
  	  	  	  _G.InternalConfig.PetExchangeAgeBlacklist[v:lower()] = true
  	  	  	else
  	  	  	  print(string.format("[!] [pet_exchange_age_blacklist] Wrong [%s] age.", v))
  	  	  	end
  	  	  end
  	  	  if count(_G.InternalConfig.PetExchangeAgeBlacklist) == 0 then
  	  	  	print("[!] [pet_exchange_age_blacklist] No valid ages provided. Option is disabled.")
  	  	  	_G.InternalConfig.PetExchangeAgeBlacklist = false
  	  	  end			
  	  	else
  	  	  _G.InternalConfig.PetExchangeAgeBlacklist = false
  	  	end
  	  else
  	  	LocalPlayer:Kick("[pet_exchange_age_blacklist] Wrong datatype. Exiting.")
		error("", 0)
  	  end
  	else 
  	  _G.InternalConfig.AutoRecyclePet = false
  	end
  else
  	LocalPlayer:Kick("[auto_recycle_pet] Wrong datatype. Exiting.")
	error("", 0)
  end
  if type(Config.discord_webhook_url) == "string" then 
  	if not (Config.discord_webhook_url):match("^%s*$") then 
  	  local res, _ = pcall(function() 
  	  	request({
  	  	  Url = Config.discord_webhook_url,
  	  	  Method = "GET"
  	  	})
  	  end)
  	  if res then
  	  	_G.InternalConfig.DiscordWebhookURL = Config.discord_webhook_url
  	  else
  	  	_G.InternalConfig.DiscordWebhookURL = false
  	  end
  	else 
  	  _G.InternalConfig.DiscordWebhookURL = false
  	end
  else
  	LocalPlayer:Kick("[discord_webhook_url] Wrong datatype. Exiting.")
	error("", 0)
  end
  if type(Config.pet_auto_trade) == "boolean" then
  	_G.InternalConfig.AutoTradeFilter = {}
  	_G.InternalConfig.AutoTradeFilter.Blacklist = {}
  	if Config.pet_auto_trade then 
  	  _G.InternalConfig.PetAutoTrade = true	
  	  if type(Config.auto_trade_filter.player_trade_with) == "string" then 
  	  	if not Config.auto_trade_filter.player_trade_with:match("^%s*$") then 
  	  	  _G.InternalConfig.AutoTradeFilter.PlayerTradeWith = Config.auto_trade_filter.player_trade_with
  	  	  if type(Config.auto_trade_filter.trade_priority) == "string" then
  	  	  	if not Config.auto_trade_filter.trade_priority:match("^%s*$") then 
  	  	  	  local str = Config.auto_trade_filter.trade_priority
  	  	  	  if str == "pets" or str == "eggs" or str == "any" then
  	  	  	  	_G.InternalConfig.AutoTradeFilter.TradePriority = Config.auto_trade_filter.trade_priority
  	  	  	  else
  	  	  	  	LocalPlayer:Kick("[auto_trade_filter.trade_priority] Wrong value. Exiting.")
				error("", 0)
  	  	  	  end
  	  	  	else
  	  	  	  print("[!] [auto_trade_filter.trade_priority] is not specified. PetAutoTrade won't work.")
  	  	  	  _G.InternalConfig.PetAutoTrade = false
  	  	  	end
  	  	  else
  	  	  	LocalPlayer:Kick("[auto_trade_filter.trade_priority] Wrong datatype. Exiting.")
			error("", 0)
  	  	  end
  	  	  if type(Config.auto_trade_filter.trade_farmed) == "boolean" then
  	  	  	_G.InternalConfig.AutoTradeFilter.TradeFarmed = Config.auto_trade_filter.trade_farmed
  	  	  else
  	  	  	LocalPlayer:Kick("[auto_trade_filter.trade_farmed] Wrong datatype. Exiting.")
			error("", 0)
  	  	  end
  	  	  if type(Config.auto_trade_filter.webhook_enabled) == "boolean" then
  	  	  	_G.InternalConfig.AutoTradeFilter.WebhookEnabled = false
  	  	  	if Config.auto_trade_filter.webhook_enabled then
  	  	  	  if _G.InternalConfig.DiscordWebhookURL then
  	  	  	    _G.InternalConfig.AutoTradeFilter.WebhookEnabled = true
  	  	  	  end
  	  	  	end
  	  	  else
  	  	  	LocalPlayer:Kick("[auto_trade_filter.webhook_enabled] Wrong datatype. Exiting.")
			error("", 0)
  	  	  end
  	  	  if type(Config.auto_trade_filter.trade_delay) == "number" then
  	  	  	if Config.auto_trade_filter.trade_delay >= 1 then
  	  	  	  _G.InternalConfig.AutoTradeFilter.TradeDelay = Config.auto_trade_filter.trade_delay
  	  	  	else
  	  	  	  _G.InternalConfig.AutoTradeFilter.TradeDelay = 40 
  	  	      print("[!] [auto_trade_filter.trade_delay] Value of TradeDelay can't be lower than 1. Reseting to 40.")
  	  	  	end
  	  	  else 
  	  	  	LocalPlayer:Kick("[auto_trade_filter.trade_delay] Wrong datatype. Exiting.")
			error("", 0)
  	  	  end
  	  	  if type(Config.auto_trade_filter.blacklist.rarity) == "string" then
  	  	  	if not Config.auto_trade_filter.blacklist.rarity:match("^%s*$") then 
  	  	  	  _G.InternalConfig.AutoTradeFilter.Blacklist.Rarity = {}
  	  	  	  for v in Config.auto_trade_filter.blacklist.rarity:gmatch("([^;]+)") do
  	  	  	  	if PetRarities[v:lower()] then
  	  	  	  	  _G.InternalConfig.AutoTradeFilter.Blacklist.Rarity[v:lower()] = true
  	  	  	  	else
                  print(string.format("[!] [auto_trade_filter.blacklist.rarity] Wrong [%s] rarity.", v))
  	  	  	  	end
  	  	  	  end
  	  	  	  if count(_G.InternalConfig.AutoTradeFilter.Blacklist.Rarity) == 0 then
  	  	  	  	print("[!] [auto_trade_filter.blacklist.rarity] No valid rarities provided. Option is disabled.")
  	  	  	  	_G.InternalConfig.AutoTradeFilter.Blacklist.Rarity = false
  	  	  	  end
  	  	  	else	
  	  	  	  _G.InternalConfig.AutoTradeFilter.Blacklist.Rarity = false
  	  	  	end
  	  	  else
  	  	  	LocalPlayer:Kick("[auto_trade_filter.blacklist.rarity] Wrong datatype. Exiting.")
			error("", 0)
  	  	  end
  	  	  if type(Config.auto_trade_filter.blacklist.age) == "string" then
  	  	  	if not Config.auto_trade_filter.blacklist.age:match("^%s*$") then 
  	  	  	  _G.InternalConfig.AutoTradeFilter.Blacklist.Age = {}
  	  	  	  for v in Config.auto_trade_filter.blacklist.age:gmatch("([^;]+)") do
  	  	  	  	if PetAges[v:lower()] then
  	  	  	  	  _G.InternalConfig.AutoTradeFilter.Blacklist.Age[v:lower()] = true
  	  	  	  	else
                  print(string.format("[!] [auto_trade_filter.blacklist.age] Wrong [%s] age.", v))
  	  	  	  	end
  	  	  	  end
  	  	  	  if count(_G.InternalConfig.AutoTradeFilter.Blacklist.Age) == 0 then
  	  	  	  	print("[!] [auto_trade_filter.blacklist.age] No valid ages provided. Option is disabled.")
  	  	  	  	_G.InternalConfig.AutoTradeFilter.Blacklist.Age = false
  	  	  	  end
  	  	  	else	
  	  	  	  _G.InternalConfig.AutoTradeFilter.Blacklist.Age = false
  	  	  	end
  	  	  else
  	  	  	LocalPlayer:Kick("[auto_trade_filter.blacklist.age] Wrong datatype. Exiting.")
			error("", 0)
  	  	  end
  	  	  if type(Config.auto_trade_filter.blacklist.property) == "string" then
  	  	  	if not Config.auto_trade_filter.blacklist.property:match("^%s*$") then 
  	  	  	  _G.InternalConfig.AutoTradeFilter.Blacklist.Property = {}
  	  	  	  local l = Config.auto_trade_filter.blacklist.property:lower()
  	  	  	  if l:match("n") then
  	  	  	  	_G.InternalConfig.AutoTradeFilter.Blacklist.Property["n"] = true
  	  	  	  end
  	  	  	  if l:match("m") then
  	  	  	  	_G.InternalConfig.AutoTradeFilter.Blacklist.Property["m"] = true
  	  	  	  end
  	  	  	  if l:match("r") then
  	  	  	  	_G.InternalConfig.AutoTradeFilter.Blacklist.Property["r"] = true
  	  	  	  end
  	  	  	  if l:match("f") then
  	  	  	  	_G.InternalConfig.AutoTradeFilter.Blacklist.Property["f"] = true
  	  	  	  end
  	  	  	else
  	  	  	  _G.InternalConfig.AutoTradeFilter.Blacklist.Property = false
  	  	  	end
  	  	  else
  	  	  	LocalPlayer:Kick("[auto_trade_filter.blacklist.property] Wrong datatype. Exiting.")
			error("", 0)
  	  	  end
  	  	  if type(Config.auto_trade_filter.blacklist.friendly) == "boolean" then
  	  	  	_G.InternalConfig.AutoTradeFilter.Blacklist.Friendly = Config.auto_trade_filter.blacklist.friendly
  	  	  else
  	  	  	LocalPlayer:Kick("[auto_trade_filter.blacklist.friendly] Wrong datatype. Exiting.")
			error("", 0)
  	  	  end
  	  	  if type(Config.auto_trade_filter.blacklist.pets) == "string" then
  	  	  	if not Config.auto_trade_filter.blacklist.pets:match("^%s*$") then 
			  _G.InternalConfig.AutoTradeFilter.Blacklist.Pets = {}
			  for v in Config.auto_trade_filter.blacklist.pets:gmatch("([^;]+)") do
			    local found = false
				local name = v:lower()
				for id,tab in pairs(InventoryDB.pets) do
			      if tab.name:lower() == name then
				    _G.InternalConfig.AutoTradeFilter.Blacklist.Pets[id] = true
				    found = true
				    break
				  end 
				end
				if not found then
				  print(string.format("[!] [auto_trade_filter.blacklist.pets] Wrong [%s] name.", v))
				end
			  end
  	  	  	  if count(_G.InternalConfig.AutoTradeFilter.Blacklist.Pets) == 0 then
  	  	  	  	print("[!] [auto_trade_filter.blacklist.pets] No valid pet names provided. Option is disabled.")
  	  	  	  	_G.InternalConfig.AutoTradeFilter.Blacklist.Pets = false
  	  	  	  end
  	  	  	else
  	  	  	  _G.InternalConfig.AutoTradeFilter.Blacklist.Pets = false
  	  	  	end
  	  	  else
  	  	  	print("[auto_trade_filter.blacklist.pets] Wrong datatype. Exiting.")
  	  	  end	
  	  	else 
  	  	  print("[!] [auto_trade_filter.player_trade_with] is not specified. PetAutoTrade won't work.")
  	  	  _G.InternalConfig.PetAutoTrade = false
  	  	end
  	  else
  	  	LocalPlayer:Kick("[auto_trade_filter.player_trade_with] Wrong datatype. Exiting.")
		error("", 0)
  	  end
  	else
  		_G.InternalConfig.PetAutoTrade = false
  	end
  else
  	LocalPlayer:Kick("[pet_auto_trade] Wrong datatype. Exiting.")
	error("", 0)
  end
  if type(Config.telegram_webhooks_enabled) == "boolean" then
	_G.InternalConfig.TelegramWebhooksEnabled = Config.telegram_webhooks_enabled 
	if _G.InternalConfig.TelegramWebhooksEnabled then
	  if type(Config.telegram_bot_api_key) == "string" then
		local ok, res = pcall(function()
          return request({
            Url = "https://api.telegram.org/bot"..Config.telegram_bot_api_key.."/getMe",
            Method = "POST",
            Headers = { ["Content-Type"] = "application/json" }
          })
        end)
		if not ok then
		  print("[-] Telegram HTTP error while checking bot API. Telegram webhooks wont work.")
		  _G.InternalConfig.TelegramWebhooksEnabled = false
		end
		local body = res.Body
		local data
		pcall(function() 
		  data = HttpService:JSONDecode(body)
		end)
		if not data or data.ok ~= true then
		  local desc = "Unknown Error."
		  if data and data.description then
			desc = data.description
		  end
   		  print("[-] Invalid bot API key: " .. desc .. ". Telegram webhooks wont work.")
		 _G.InternalConfig.TelegramWebhooksEnabled = false
		else
		  _G.InternalConfig.TelegramBotApiKey = Config.telegram_bot_api_key
		  print('[+] Telegram bot API key is valid.')
		  if type(Config.telegram_chat_id) == "string" then
			print("[INFO] Trying to send message through telegram bot to check chat id..")
		    local ok, res = pcall(function()
			  return request({
            	  Url = "https://api.telegram.org/bot" .. _G.InternalConfig.TelegramBotApiKey .. "/sendMessage",
				  Method = "POST",
				  Headers = { ["Content-Type"] = "application/json" },
				  Body = HttpService:JSONEncode({
					chat_id = Config.telegram_chat_id,
					text = "test"
				  })
			    })
			end)
			if not ok then
			  print("[-] Telegram HTTP error while trying to send message to chat. Telegram webhooks wont work.")
			  _G.InternalConfig.TelegramWebhooksEnabled = false
			end
			local data
			pcall(function() 
			  data = HttpService:JSONDecode(res.Body)
			end)
			if data.ok == true then
			  print("[+] Telegram chat id is valid.")
			  _G.InternalConfig.TelegramChatId = Config.telegram_chat_id
			end
			if data.ok ~= true then
			  print("[-] Error while trying to send message to chat: " .. data.description or "Unknown telegram error")
			  _G.InternalConfig.TelegramWebhooksEnabled = false
			end
		  else
			LocalPlayer:Kick("[telegram_chat_id] wrong datatype. Exiting.")
			error("", 0)	
		  end
		end
	  else
		LocalPlayer:Kick("[telegram_bot_api_key] Wrong datatype. Exiting.")
		error("", 0)
	  end
	end
  else
	LocalPlayer:Kick("[telegram_webhooks_enabled] Wrong datatype. Exiting.")
	error("", 0)
  end
  if type(Config.webhook_send_delay) == "number" then
  	if Config.webhook_send_delay >= 5 then
  	  _G.InternalConfig.WebhookSendDelay = Config.webhook_send_delay
  	else
  	  _G.InternalConfig.WebhookSendDelay = 3600
  	  print("[!] Value of webhook_send_delay can't be lower than 5. Reseting to 3600.")
  	end
  else
  	LocalPlayer:Kick("[webhook_send_delay] Wrong datatype. Exiting.")
	error("", 0)
  end
  if type(Config.disable_3d_rendering) == "boolean" then
  	_G.InternalConfig.Disable3DRendering = Config.disable_3d_rendering
  else
  	LocalPlayer:Kick("[disable_3d_rendering] Wrong datatype. Exiting.")
	error("", 0)
  end
end)()
local function __CONN_CLEANUP(player)
  if player == LocalPlayer then
  	for _, v in pairs(CONNECTIONS) do
  	  v:Disconnect()
  	end
	for _, v in pairs(_G.Looping) do
		v:Disconnect()
	end 
  end
end
local function __INSTANCE_CLEANUP(player)
  if player == LocalPlayer then
    for _, v in pairs(CLEANUP_INSTANCES) do
  	  v:Destroy()
	end
  end
end
addConnection("ConnectionCleanup", game.Players.PlayerRemoving:Connect(__CONN_CLEANUP))
addConnection("InstanceCleanup", game.Players.PlayerRemoving:Connect(__INSTANCE_CLEANUP))
local function check_internet()
  local ok, res = pcall(function()
  	return request({
  	  Url = "https://google.com",
  	  Method = "GET"
  	})
  end)
  if ok and res and res.Success then
  	return true
  end
  return false
end
local function on_child_removed()
  while not check_internet() do
	print("No internet. Waiting..")
	task.wait(5)
  end
  _G.EXEC = 0
  TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
end
if not _G.Looping["NetworkHook"] then
  _G.Looping.NetworkHook = NetworkClient.ChildRemoved:Connect(on_child_removed)
end
addConnection("AntiAFK", LocalPlayer.Idled:Connect(function() 
  task.spawn(function() 
	VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
	task.wait(1)
	VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
  end)
end))
;(function() 
  init_part("main", parts["main"])
  init_part("_camp", parts["_camp"])
  init_part("_playground", parts["_playground"])
  init_part("_beach", parts["_beach"])
end)()
;(function()
  safeFire("SettingsAPI/SetSetting", "tutorial_completed", true)
  safeFire("SettingsAPI/SetSetting", "pet_radial_menu", true)
  safeFire("SettingsAPI/SetSetting", "use_ailments_monitor", true)
  safeFire("SettingsAPI/SetSetting", "pet_can_auto_exit_furniture", true)
  safeFire("SettingsAPI/SetSetting", "family_requests", 3)
  safeFire("SettingsAPI/SetSetting", "party_requests", 3)
  safeFire("SettingsAPI/SetSetting", "trade_requests", 3)
  safeFire("SettingsAPI/SetSetting", "background_music_volume", 0)
  if LocalPlayer.Character then 
	safeInvoke("DailyLoginAPI/ClaimDailyReward")
    UIManager.set_app_visibility("DailyLoginApp", false)
    safeFire("PayAPI/DisablePopups")
    return 
  end
  repeat 
  	task.wait(1)
  until not LocalPlayer.PlayerGui.AssetLoadUI.Enabled
  safeInvoke("TeamAPI/ChooseTeam", "Parents", { source_for_logging="intro_sequence" })
  task.wait(1)
  UIManager.set_app_visibility("MainMenuApp", false)
  UIManager.set_app_visibility("NewsApp", false)
  UIManager.set_app_visibility("DialogApp", false)
  task.wait(3)
  safeInvoke("DailyLoginAPI/ClaimDailyReward")
  UIManager.set_app_visibility("DailyLoginApp", false)
  safeFire("PayAPI/DisablePopups")
  repeat 
  	task.wait(.3) 
  until LocalPlayer.Character and 
  LocalPlayer.Character.HumanoidRootPart and 
  LocalPlayer.Character.Humanoid and 
  LocalPlayer.PlayerGui
  task.wait(1)
end)()
task.spawn(function() 
  local hui = gethui()
  if hui:FindFirstChild("StatsOverlay")then
	return 
  end
  local gui = Instance.new("ScreenGui") 
  local frame = Instance.new("Frame")
  gui.Name = "StatsOverlay" 
  gui.ResetOnSpawn = false 
  gui.Parent = hui
  frame.Name = "StatsFrame"
  frame.Size = UDim2.new(0, 250, 0, 285)
  frame.Position = UDim2.new(0, 5, 0, 5)
  frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
  frame.BackgroundTransparency = 0.3
  frame.Parent = gui
  local function createLabel(name, text, order, flag)
  	local label = Instance.new("TextLabel")
  	label.Name = name
  	label.Size = UDim2.new(1, 0, 0, 20)
  	label.Position = UDim2.new(0, 0, 0, order * 22)
  	label.BackgroundTransparency = 1
  	label.TextYAlignment = Enum.TextYAlignment.Center
  	label.TextColor3 = Color3.fromRGB(255, 255, 255)
  	label.Font = Enum.Font.SourceSans
  	label.TextSize = 18
  	label.TextXAlignment = Enum.TextXAlignment.Left
	if not flag then
  	  label.Text = text .. ": 0"
	else
	  label.Text = text 
	end
  	label.Parent = frame
  	return label
  end
  createLabel("bucks", "💸 Bucks earned", 0)
  createLabel("fullgrown", "📈 Pets full-grown", 1)
  createLabel("pet_needs", "🐶 Pet needs completed", 2)
  createLabel("potions", "🧪 Potions farmed", 3)
  createLabel("friendship", "🧸 Friendship levels farmed", 4)
  createLabel("baby_needs", "👶 Baby needs completed", 5)
  createLabel("eggs", "🥚 Eggs hatched", 6)
  createLabel("event_currency", "🍬 Candy eggs", 7)
  createLabel("_", "---------------------------------------", 8, true)
  createLabel("total_bucks", "💸 Total bucks", 9)
  createLabel("total_event_currency", "🍬 Total candy eggs", 10)
  createLabel("__", "---------------------------------------", 11, true)
  createLabel("timer", "⏰ Runtime", 12)
end) 
if not _G.InternalConfig.FarmPriority and 
not _G.InternalConfig.BabyAutoFarm and
not _G.InternalConfig.LureboxFarm then 
else
  if not HouseClient.is_door_locked() then
  	HouseClient.lock_door()
  	print("[🚪] Door locked!")
  end
  init_furniture()
  print("[📜] Script injected.")
end	
task.spawn(Avatar)
license()
;(function() 
  if _G.InternalConfig.BabyAutoFarm then
  	if ClientData.get("team") ~= "Babies" then
  	  safeInvoke("TeamAPI/ChooseTeam",
  	  	"Babies",
  	  	{
  	  	  dont_respawn = true,
  	  	  source_for_logging = "avatar_editor"
  	  	}
  	  )
  	end	
  end
end)()
if _G.InternalConfig.FarmPriority or _G.InternalConfig.BabyAutoFarm or _G.InternalConfig.AutoGivePotion then 
  task.spawn(__init_babypet_autofarm)	
end
task.spawn(function() 
  while task.wait(1) do
	farmed.time += 1.
	update_gui("timer", format_time(farmed.time))
  end
end)
task.spawn(__init)
if _G.InternalConfig.Disable3DRendering then
	RunService:Set3dRenderingEnabled(false)
end 
