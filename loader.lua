repeat wait() until game:IsLoaded()

if LPH_OBFUSCATED == nil then
	LPH_NO_VIRTUALIZE = function(...) return (...) end
	LPH_ENCSTR = function(...) return (...) end
	LRM_SANITIZE = function(...) return ... end
end

local cloneref = cloneref or function(o) return o end
local TweenService = cloneref(game:GetService("TweenService"))
local UserInputService = cloneref(game:GetService("UserInputService"))
local Players = cloneref(game:GetService("Players"))
local TextService = cloneref(game:GetService("TextService"))
local HttpService = cloneref(game:GetService("HttpService"))
local Lighting = cloneref(game:GetService("Lighting"))
local StarterGui = cloneref(game:GetService("StarterGui"))
local Workspace = cloneref(game:GetService("Workspace"))

local LocalPlayer = cloneref(Players.LocalPlayer)

local IsMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled and not UserInputService.MouseEnabled

if identifyexecutor and identifyexecutor() == "Wave" then
	getgenv().gethui = function()
		return game:GetService("CoreGui")
	end
end

local Folder_Configs = {
	Directory = "sportsclub",
	Images = "sportsclub/Images",
}

if type(isfolder) == "function" and type(makefolder) == "function" then
	if not isfolder(Folder_Configs.Directory) then
		makefolder(Folder_Configs.Directory)
	end
	if not isfolder(Folder_Configs.Images) then
		makefolder(Folder_Configs.Images)
	end
end

local ProjectId = "22cad4542e792a9c"
local SdkUrl = "https://api.polsec.net/sdk"
local LoaderBase = "https://api.polsec.net/loader"

local function StealAnEggBypass()
	if getgenv().sportsclub_steal_an_egg_ac_bypassed then
		return
	end
	if type(filtergc) ~= "function" or type(debug) ~= "table" or type(debug.getupvalues) ~= "function" or type(setrawmetatable) ~= "function" then
		return
	end
	local Tamper = filtergc("function", { Constants = { "gmatch", "GetFullName" } }, true)
	if Tamper then
		local Upvalues = debug.getupvalues(Tamper)
		for Index = 1, #Upvalues do
			if type(Upvalues[Index]) == "table" then
				setrawmetatable(Upvalues[Index], { __newindex = function() end })
			end
		end
	end
	getgenv().sportsclub_steal_an_egg_ac_bypassed = true
end

local Config = {
	File = "sportsclub/license_key.json",
	Settings = "sportsclub/loader_settings.json",
	KeyLink = "https://sportsclub.fun/adsystem",
	Shop = "https://sportsclub.fun/#store",
	Discord = "https://discord.gg/gUbZegrB6g",
	AnalyticsProject = "proj_sportsclub",
	AnalyticsVersion = "3.0.0",
	AnalyticsClient = "https://loader.sportsclub.fun/clientv3.lua",
	Sniper = 7264587281,
	Bypasses = {
		[7264587281] = "https://loader.sportsclub.fun/sniperduels_bypass.luau",
		[9908641400] = "https://loader.sportsclub.fun/ff3_bypass.luau",
		[10770504297] = "https://loader.sportsclub.fun/revolverarena_bypass.luau",
		[6726637224] = "https://pastebin.com/raw/nDTMkYuc",
		[10563114921] = StealAnEggBypass,
	},
}

local function StartRunAnalytics()
	local RunProjectId = Config.AnalyticsProject
	local Recording = rawget(getgenv(), "_scRunsRecording")
	if type(Recording) ~= "table" then
		Recording = {}
		getgenv()._scRunsRecording = Recording
	end
	if Recording[RunProjectId] then
		return
	end
	Recording[RunProjectId] = true
	task.spawn(function()
		pcall(function()
			getgenv()._scRunsConfig = {
				project = Config.AnalyticsProject,
				version = Config.AnalyticsVersion,
			}
			local Src = game:HttpGet(Config.AnalyticsClient)
			if type(Src) ~= "string" or #Src < 32 then
				return
			end
			local Fn = loadstring(Src)
			if type(Fn) == "function" then
				Fn()
			end
		end)
	end)
end

local GameList = {
	[66654135] = "009ff4a78983f850",
	[73885730] = "c1383e4dbc04c894",
	[111958650] = "241356b729bc3c97",
	[113491250] = "c4d3ef0c29176832",
	[184199275] = "3b7bd9142a45d559",
	[372226183] = "6bf87ae2d1b86339",
	[383310974] = "c3114c8b9a6def3c",
	[903807016] = "9296174679a6bdef",
	[1054526971] = "68a89638f9889f79",
	[1202096104] = "2dd81ba179bd7207",
	[1281592938] = "0732241cbbdc2e49",
	[2459091562] = "75fba2f42d4b54f3",
	[2765784373] = "1b340b6b8731af94",
	[3508322461] = "0beee9623f5ab493",
	[3734304510] = "773f91220f0d056e",
	[3808081382] = "291745bd2e71fd95",
	[4263576532] = "e9315b02edb40fc4",
	[4293374620] = "0f10cc5ff028f81e",
	[4730278139] = "fa8f91a1fc10377a",
	[4750561026] = "dc950db6094e699b",
	[4777817887] = "8a66fc1161d29f0e",
	[4931927012] = "1231151b59c9dcf8",
	[4949420752] = "cc50c53a4adb4571",
	[4987856151] = "34f3553489891d5d",
	[5091490171] = "f30b089bcccf364f",
	[5244979723] = "8668b9cb4de3de71",
	[5595353122] = "f941ecf9c2893c84",
	[5750914919] = "c7a474f479dc6208",
	[5995470825] = "c9da2143136ce8d5",
	[6035872082] = "c8a45ca0b25139a3",
	[6061766680] = "d52ba1c5c0dc5c11",
	[6216285188] = "e8147fe214540335",
	[6260656796] = "b0d2c57249d2ec06",
	[6331902150] = "ade0e0dfb65b8dab",
	[6505338302] = "f26436215d550df4",
	[6583326485] = "9863090b6e126971",
	[6701277882] = "627133e584d49661",
	[6726637224] = "bf1f1aa1d5bec70f",
	[6739698191] = "30bd8f3b21d19783",
	[6765805766] = "ccdc75b37f2e8282",
	[6858584271] = "d557a54a440a1153",
	[6931042565] = "98c663b5cac918d2",
	[6945584306] = "065f946d0bafef58",
	[7094518649] = "ea549e345bb6bc5c",
	[7108384194] = "a25ea6b8888984e3",
	[7264587281] = "5f0b619a6d027235",
	[7529591378] = "4d0ca5884a850f48",
	[7585140258] = "db37f21dad9c7ac1",
	[7633926880] = "981acf63e98b3571",
	[7849427635] = "9025b3ed041b9d9c",
	[7883776681] = "ecfb28ceae344a4e",
	[7884563721] = "137bb216d0fdab55",
	[7996365376] = "7e52ef54881d0706",
	[8172250815] = "42861800f2be522b",
	[8307114974] = "32a3f9f1781977ef",
	[8558141897] = "1051e085a0b50cca",
	[8795154789] = "931dcf7ba70b7dc5",
	[9112256336] = "34a15184cb6a7ee4",
	[9167377564] = "82f7f927a73f1de1",
	[9294074907] = "31655f9162e3aa8f",
	[9534705677] = "e2fabbf7654aed38",
	[9561553764] = "e823cdbf57675025",
	[9641502068] = "d65fbd7db286df7d",
	[9753494457] = "e3e9abb8f447d92d",
	[9891453691] = "453ab37c3d9ba802",
	[9893475671] = "8c562c93ddf3135d",
	[9908641400] = "e648818e624401de",
	[9925603818] = "2e79cb4841902c70",
	[9931749389] = "858f757ed4641d2b",
	[10031562156] = "e930337182b904f9",
	[10057403337] = "b92fa39292be5ddc",
	[10090256806] = "808914e011fba663",
	[10112019404] = "d9b1c362b91f2754",
	[10124403207] = "5acd8eb266a78674",
	[10144280947] = "31696135af052840",
	[10155360168] = "f135c2d3a0febabf",
	[10230942274] = "dc478626c0c0f9de",
	[10411998017] = "eb65140a55385512",
	[10476380360] = "67b2e03a3469e076",
	[10539411000] = "308fe2805126001d",
	[10563114921] = "ebcff09f785a4a30",
	[10648640958] = "24b4a31160224f3c",
	[10685282333] = "79c21acef0e4edfe",
	[10737656087] = "335eac11248ccc9f",
	[10759337137] = "e5b0b60cae97900f",
	[10764627709] = "e4ebf4d7aeb01c1c",
	[10766364164] = "e7518b41b5326498",
	[10766644024] = "d669c6b5d53731f9",
	[10766921988] = "d8db551c2dfeea72",
	[10767012496] = "2ccff20e9a3d4b4e",
	[10767588229] = "bed105b31d15b189",
	[10767975875] = "cb54d4745c28f0a7",
	[10768498581] = "42a50da1b719c521",
	[10768944292] = "faad167e37181281",
	[10768971634] = "e8b4a7d5cbdf5e24",
	[10769293184] = "703984855bec9519",
	[10769552054] = "e576767cbd93c7cb",
	[10769580813] = "f3081a6c78d955f5",
	[10769704026] = "6953307d53ccaf6b",
	[10769832216] = "5a9d3323562a86a1",
	[10769857262] = "856856015c483840",
	[10769902948] = "cb0b9f947d5c5946",
	[10770467707] = "cbc380de5b968abc",
	[10770504297] = "95224fd47c812a55",
	[10770730129] = "25844bd9c15ba0fc",
	[10771684661] = "d86d04ffd308b586",
	[10772490127] = "a70bc6f94de71804",
	[10772655994] = "fc23f74a94a9ceea",
	[10772806181] = "f05367184ef29972",
	[10773229738] = "d1f915be9de20ce7",
	[10773416193] = "313c7200de815dfb",
	[10773727786] = "0c2586c1f748dff6",
	[10774204862] = "6364292cae1b6971",
	[10774810800] = "d35b241b15f5a318",
	[10776176370] = "5a7a1694b8d58b11",
	[10776692342] = "7d5fa81b7483dcde",
	[10777723704] = "0ec773842100d3c6",
}

local ScriptId = GameList[game.GameId]

if type(ScriptId) ~= "string" or ScriptId == "" then
	StarterGui:SetCore("SendNotification", {
		Title = "sportsclub",
		Text = "This game is not supported.",
	})
	return
end

local function ReadJson(Path)
	if not isfile or not readfile or not isfile(Path) then
		return nil
	end
	local Ok, Raw = pcall(readfile, Path)
	if not Ok or type(Raw) ~= "string" or Raw == "" then
		return nil
	end
	local Decoded, Data = pcall(HttpService.JSONDecode, HttpService, Raw)
	if not Decoded or type(Data) ~= "table" then
		return nil
	end
	return Data
end

local function LoadSettings()
	local Data = ReadJson(Config.Settings)
	if not Data then
		return {
			discord_join_disabled = false,
			discord_prompt_answered = false,
		}
	end
	return {
		discord_join_disabled = Data.discord_join_disabled == true,
		discord_prompt_answered = Data.discord_prompt_answered == true,
	}
end

local function InstallDiscordGuard()
	if getgenv().sportsclub_discord_join_guard_installed == true then
		return
	end
	getgenv().sportsclub_discord_join_guard_installed = true
	getgenv().sportsclub_discord_join_disabled = true
	if type(hookfunction) ~= "function" then
		return
	end

	local function Hook(Target)
		if type(Target) ~= "function" then
			return
		end
		local Original
		local Ok, Result = pcall(hookfunction, Target, function(Opts)
			local Url = type(Opts) == "table" and (Opts.Url or Opts.url)
			local Body = type(Opts) == "table" and (Opts.Body or Opts.body)
			local Headers = type(Opts) == "table" and (Opts.Headers or Opts.headers)
			if type(Headers) == "table" and Headers["X-Sportsclub-Join"] == "1" then
				return Original(Opts)
			end
			if type(Url) == "string" and string.find(Url, "127.0.0.1:6463", 1, true) and type(Body) == "string" and string.find(Body, "INVITE_BROWSER", 1, true) then
				return { StatusCode = 200, Body = "{}" }
			end
			return Original(Opts)
		end)
		if Ok and type(Result) == "function" then
			Original = Result
		end
	end

	Hook(request)
	if type(syn) == "table" then
		Hook(syn.request)
	end
	Hook(http_request)
	if type(http) == "table" then
		Hook(http.request)
	end
end

local function TryDiscordAutoJoin()
	local Settings = LoadSettings()
	if Settings.discord_join_disabled then
		InstallDiscordGuard()
		return
	end
	local Invite = Config.Discord
	local Code = string.match(Invite, "discord%.gg/([%w%-]+)") or "gUbZegrB6g"
	task.spawn(function()
		local RequestFn = (typeof(request) == "function" and request)
			or (type(syn) == "table" and type(syn.request) == "function" and syn.request)
			or (typeof(http_request) == "function" and http_request)
			or (type(http) == "table" and type(http.request) == "function" and http.request)
		if RequestFn then
			local Success, Response = pcall(function()
				return RequestFn({
					Url = "http://127.0.0.1:6463/rpc?v=1",
					Method = "POST",
					Headers = { ["Content-Type"] = "application/json", ["Origin"] = "https://discord.com" },
					Body = HttpService:JSONEncode({
						cmd = "INVITE_BROWSER",
						args = { code = Code },
						nonce = HttpService:GenerateGUID(false),
					}),
				})
			end)
			if Success and Response and Response.StatusCode == 200 then
				return
			end
		end
		if setclipboard then
			pcall(setclipboard, Invite)
		elseif toclipboard then
			pcall(toclipboard, Invite)
		end
	end)
end

TryDiscordAutoJoin()

local function EnsureSniper()
	if game.GameId ~= Config.Sniper then
		return
	end
	local Link = Config.Bypasses[game.GameId]
	if type(Link) ~= "string" then
		return
	end
	local Existing = getgenv().sportsclub_sniper_duels_ac_bypass
	if getgenv().sportsclub_sniper_duels_ac_bypassed and type(Existing) == "table" and Existing.ready == true then
		return
	end
	pcall(function()
		loadstring(game:HttpGet(Link))()
	end)
	local Started = os.clock()
	while os.clock() - Started < 15 do
		local Api = getgenv().sportsclub_sniper_duels_ac_bypass
		if type(Api) == "table" and Api.ready == true then
			return
		end
		local Moderation = game:FindFirstChild("ModerationService")
		if Moderation and (Moderation:GetAttribute("SD_SOFT_READY") == true or Moderation:GetAttribute("SD_FULL_READY") == true) then
			return
		end
		task.wait(0.1)
	end
end

local AssetHosts = { "https://getsportsclub.com", "https://sportsclub.sportsclub.workers.dev" }

local function ResolveAssetHost()
	local Current = getgenv().SPORTSCLUB_ASSET_HOST
	if type(Current) == "string" and Current ~= "" then
		return
	end
	local Fn = (typeof(request) == "function" and request)
		or (typeof(http_request) == "function" and http_request)
		or (typeof(syn) == "table" and typeof(syn.request) == "function" and syn.request)
	if not Fn then
		return
	end
	local Nonce = string.format("%08x%08x%08x%08x", math.random(0, 0x7fffffff), math.random(0, 0x7fffffff), math.random(0, 0x7fffffff), math.random(0, 0x7fffffff))
	for Index = 1, #AssetHosts do
		local Ok, Res = pcall(Fn, { Url = AssetHosts[Index] .. "/handshake?nonce=" .. Nonce .. "&script_key=", Method = "GET" })
		if Ok and type(Res) == "table" and (tonumber(Res.StatusCode) or tonumber(Res.Status) or tonumber(Res.status_code) or 0) == 200 then
			getgenv().SPORTSCLUB_ASSET_HOST = AssetHosts[Index]
			return
		end
	end
end

local function LoadGame()
	getgenv().polsec_script_id = ScriptId
	StartRunAnalytics()
	ResolveAssetHost()
	local Bypass = Config.Bypasses[game.GameId]
	if game.GameId ~= Config.Sniper then
		if type(Bypass) == "string" then
			loadstring(game:HttpGet(Bypass))()
		elseif type(Bypass) == "function" then
			Bypass()
		end
	end
	loadstring(game:HttpGet(LoaderBase .. "/" .. ProjectId .. "/" .. ScriptId))()
end

EnsureSniper()
LoadGame()
