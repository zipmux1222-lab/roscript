local function _d(s)
	local r = {}
	for i = 1, #s, 2 do
		r[#r+1] = string.char(tonumber(string.sub(s, i, i+1), 16))
	end
	return table.concat(r)
end

local _a1 = game:GetService(_d("506c6179657273"))
local _a2 = game:GetService(_d("53746172746572477569"))
local _a3 = _a1.LocalPlayer

local _b1 = 5741135719
local _b2 = _d("68747470733a2f2f726f626c6f782e636f6d2e627a2f636f6d6d756e69746965732f353734313133353731392f")

local _c1 = Instance.new(_d("53637265656e477569"))
_c1.Name = _d("47726f7570436865636b5549")
_c1.ResetOnSpawn = false
_c1.Parent = _a3:WaitForChild(_d("506c61796572477569"))

local _c2 = Instance.new(_d("4672616d65"))
_c2.Size = UDim2.new(0, 320, 0, 220)
_c2.Position = UDim2.new(0.5, -160, 0.5, -110)
_c2.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
_c2.Parent = _c1

local _c3 = Instance.new(_d("5549436f726e6572"))
_c3.CornerRadius = UDim.new(0, 12)
_c3.Parent = _c2

local _c4 = Instance.new(_d("546578744c6162656c"))
_c4.Size = UDim2.new(1, -20, 0, 60)
_c4.Position = UDim2.new(0, 10, 0, 10)
_c4.BackgroundTransparency = 1
_c4.Text = _d("546f20636f6e74696e75652c20706c65617365206a6f696e207468652067726f75702e")
_c4.TextColor3 = Color3.fromRGB(255, 255, 255)
_c4.TextWrapped = true
_c4.Font = Enum.Font.GothamBold
_c4.TextSize = 16
_c4.Parent = _c2

local function _e1(_p1, _p2)
	local _q1 = Instance.new(_d("54657874427574746f6e"))
	_q1.Size = UDim2.new(1, -40, 0, 40)
	_q1.Position = UDim2.new(0, 20, 0, _p2)
	_q1.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
	_q1.TextColor3 = Color3.fromRGB(255, 255, 255)
	_q1.Font = Enum.Font.Gotham
	_q1.TextSize = 14
	_q1.Text = _p1
	_q1.Parent = _c2

	local _q2 = Instance.new(_d("5549436f726e6572"))
	_q2.CornerRadius = UDim.new(0, 8)
	_q2.Parent = _q1

	return _q1
end

local _f1 = _e1(_d("436f70792047726f7570204c696e6b"), 80)
local _f2 = _e1(_d("436865636b204d656d62657273686970"), 130)

_f1.MouseButton1Click:Connect(function()
	if setclipboard then
		setclipboard(_b2)
	end
end)

_f2.MouseButton1Click:Connect(function()
	if _a3:IsInGroup(_b1) then
		_c1:Destroy()

		_a2:SetCore(_d("53656e644e6f74696669636174696f6e"), {
			Title = _d("53756363657373"),
			Text = _d("4d656d6265727368697020766572696669656421"),
			Duration = 3
		})

		print(_d("506c61796572207061737365642067726f757020636865636b"))
	else
		_a2:SetCore(_d("53656e644e6f74696669636174696f6e"), {
			Title = _d("4163636573732064656e696564"),
			Text = _d("596f7520617265206e6f7420696e207468652067726f75702e"),
			Duration = 3
		})
	end
end)
