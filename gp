local MarketplaceService = game:GetService("MarketplaceService")

local name = "Unknown Game"
pcall(function()
    name = MarketplaceService:GetProductInfo(game.PlaceId).Name
end)

local text = string.format(
    "{%q,%d,%d,1},",
    name, game.GameId, game.PlaceId
)

if setclipboard then
    setclipboard(text)
    print("Disalin ke clipboard:", text)
else
    warn("Clipboard tidak tersedia. Teks:", text)
end
