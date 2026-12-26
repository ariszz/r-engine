-- r-interface compare --viewport 1500x1100 --time 0.5 --background 30,30,40
-- UIListLayout: cross-axis flex (SpaceBetween, SpaceAround, SpaceEvenly) with every ItemLineAlignment and cross alignment
return function(Target)
	local function New(Class, Name, Props, Parent)
		local I = Instance.new(Class)
		I.Name = Name
		if I:IsA("GuiObject") then I.BorderSizePixel = 0 end
		for K, V in Props do (I :: any)[K] = V end
		I.Parent = Parent
		return I
	end
	local At, Hue = UDim2.fromOffset, Color3.fromHSV
	local Index = 0
	for _, Direction in { "Horizontal", "Vertical" } do
		for _, Mode in { "None", "Fill", "SpaceAround", "SpaceBetween", "SpaceEvenly" } do
			for _, Line in { "Automatic", "Start", "Center", "End", "Stretch" } do
				for _, Kind in { "Start", "Center", "End", "Wrap" } do
					local C = New("Frame", `{Direction}_{Mode}_{Line}_{Kind}`, { Position = At(5 + Index % 20 * 74, 5 + Index // 20 * 100), Size = At(70, 90), BackgroundColor3 = Color3.fromRGB(60, 60, 75) }, Target)
					Index += 1
					local Side = Direction == "Horizontal"
					New("UIListLayout", "List", {
						FillDirection = Direction, Padding = UDim.new(0, 3), Wraps = Kind == "Wrap", SortOrder = "LayoutOrder", ItemLineAlignment = Line,
						[if Side then "VerticalFlex" else "HorizontalFlex"] = Mode,
						VerticalAlignment = if not Side or Kind == "Wrap" then "Top" elseif Kind == "Start" then "Top" elseif Kind == "Center" then "Center" else "Bottom",
						HorizontalAlignment = if Side or Kind == "Wrap" then "Left" elseif Kind == "Start" then "Left" elseif Kind == "Center" then "Center" else "Right",
					}, C)
					for K, Size in { { 18, 12 }, { 12, 26 }, { 23, 9 }, { 15, 17 } } do
						if Kind ~= "Wrap" and K == 4 then break end
						New("Frame", `I{K}`, { Size = if Side then At(Size[1], Size[2]) else At(Size[2], Size[1]), BackgroundColor3 = Hue(K / 5, 0.6, 1) }, C)
					end
				end
			end
		end
	end
end
