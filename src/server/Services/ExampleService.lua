-- src/Server/Services/ExampleService.lua
-- Template for creating services

local ExampleService = {}

-- Called first, use this to set up references and connections
function ExampleService.Init()
	print("[ExampleService] Initializing...")
	-- Setup code here
end

-- Called after all services are initialized
function ExampleService.Start()
	print("[ExampleService] Starting...")
	-- Main service logic here
end

return ExampleService