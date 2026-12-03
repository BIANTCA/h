local MarketplaceService = game:GetService("MarketplaceService")

local name = "Unknown Game"
pcall(function()
    name = MarketplaceService:GetProductInfo(game.PlaceId).Name
end)

local text = string.format(
    "{Name = %q, GameId = %d, PlaceId = %d, FrameworkUrl = \"\", Version = 1},",
    name, game.GameId, game.PlaceId
)

if setclipboard then
    setclipboard(text)
    print("Disalin ke clipboard:", text)
else
    warn("Clipboard tidak tersedia. Teks:", text)
end
