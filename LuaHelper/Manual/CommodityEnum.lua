---@class EProductType 商品类型
EProductType = 
{
    ---货币
    Currency = EProductType.Currency,
    ---物品
    Item = EProductType.Item
}

---@class ECurrencyType 购买商品所需货币类型
ECurrencyType = 
{
    ---绿洲币
    OasisCoin = ECurrencyType.OasisCoin,
    ---启元币
    ActivityCoin = ECurrencyType.ActivityCoin,
    ---其他货币
    OtherCoin = ECurrencyType.OtherCoin
}

---@class EAvailableForSale 商品售卖状态
EAvailableForSale = 
{
    ---不售卖
    NotForSale = EAvailableForSale.NotForSale,
    ---永久售卖
    PermanentSale = EAvailableForSale.PermanentSale,
    ---限时售卖
    LimitedTimeSale = EAvailableForSale.LimitedTimeSale
}

---@class ELimitType 商品限购状态
ELimitType = 
{
    ---不限购
    NotLimited = ELimitType.NotLimited,
    ---每日限购
    DailyLimit = ELimitType.DailyLimit,
    ---每周限购
    WeeklyLimit = ELimitType.WeeklyLimit,
    ---永久限购
    PermanentLimit = ELimitType.PermanentLimit
}

---@class EStoreId 商品售卖的商城种类
EStoreId = 
{
    ---战斗内
    InGame = EStoreId.InGame,
    ---玩法详情页
    Lobby = EStoreId.Lobby
}