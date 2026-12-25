-- An EditableImage that only a Content, an ImageLabel or a Decal holds, once Luau has collected its own references. Run in the
-- command bar of an empty place.
local AssetService = game:GetService("AssetService")
local function Make()
	local Image = AssetService:CreateEditableImage({ Size = Vector2.new(4, 4) })
	Image:DrawRectangle(Vector2.zero, Image.Size, Color3.new(1, 0, 0), 0, Enum.ImageCombineType.Overwrite)
	return Image
end
local function First(Image) return table.concat({ buffer.tostring(Image:ReadPixelsBuffer(Vector2.zero, Vector2.new(1, 1))):byte(1, -1) }, " ") end
local Alive = setmetatable({}, { __mode = "v" })
local Kept = (function() local Image = Make() Alive.Image = Image return Content.fromObject(Image) end)()
local Folder = Instance.new("Folder")
Folder.Parent = game:GetService("ServerStorage")
;(function()
	local Label = Instance.new("ImageLabel")
	Label.Name, Label.ImageContent, Label.Parent = "L", Content.fromObject(Make()), Folder
	local Decal = Instance.new("Decal")
	Decal.Name, Decal.TextureContent, Decal.Parent = "D", Content.fromObject(Make()), Folder
	Alive.Decal, Alive.Label = Decal, Label
end)()
for _ = 1, 60 do
	for _ = 1, 5e4 do local _ = table.create(64, 0) end
	task.wait(0.05)
	if not next(Alive) then break end
end
print("references left", next(Alive) ~= nil)
print("content", First(Kept.Object))
print("label", First(Folder.L.ImageContent.Object))
print("decal", First(Folder.D.TextureContent.Object))
Folder:Destroy()
