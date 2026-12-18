local VERS = "1.4.1"
local Link = "https://gist.githubusercontent.com/dansi31/45690d009730a61a309b86f81b0502dc/raw/943e9cd9822f82475f901e9f918d31b89389c1a3/gistfile1.txt"

return function(v, z, x, c)
	local Num = v ~= nil and 5 or 0.01
	local VERSION = VERS .. tostring(v)

	if getgenv()[VERSION] == true then
		task.wait(Num)
		getgenv()[VERSION] = false
		return
	end

	getgenv()[VERSION] = true

	if v == "CN" then
		loadstring(game:HttpGet(Link))().CN()
	elseif v == "DN" then
		loadstring(game:HttpGet(Link))().DN()
	elseif v == "GET" then
		return Link
	else
		loadstring(game:HttpGet(Link))().Throw(z, x or 134341920489415, c)
	end
end
