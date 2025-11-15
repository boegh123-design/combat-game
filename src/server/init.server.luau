-- src/Server/ServerInit.server.lua
-- Server Bootstrap Script

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local _ServerStorage = game:GetService("ServerStorage")

print("[SERVER] Initializing server...")

-- Get shared modules
local _Shared = ReplicatedStorage:WaitForChild("Shared")

-- Initialize Services
local Services = script.Parent:WaitForChild("Services")

local servicesList = {}

-- Load all service modules
for _, module in ipairs(Services:GetChildren()) do
	if module:IsA("ModuleScript") then
		local success, service = pcall(require, module)
		if success then
			table.insert(servicesList, {
				Name = module.Name,
				Module = service
			})
			print("[SERVER] Loaded service:", module.Name)
		else
			warn("[SERVER] Failed to load service:", module.Name, service)
		end
	end
end

-- Initialize all services
for _, serviceData in ipairs(servicesList) do
	if serviceData.Module.Init then
		local success, err = pcall(serviceData.Module.Init)
		if not success then
			warn("[SERVER] Failed to initialize service:", serviceData.Name, err)
		end
	end
end

-- Start all services
for _, serviceData in ipairs(servicesList) do
	if serviceData.Module.Start then
		task.spawn(function()
			local success, err = pcall(serviceData.Module.Start)
			if not success then
				warn("[SERVER] Failed to start service:", serviceData.Name, err)
			end
		end)
	end
end

print("[SERVER] Server initialized successfully!")
