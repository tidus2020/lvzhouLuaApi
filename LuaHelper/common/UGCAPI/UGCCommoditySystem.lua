---@class UGCCommoditySystem @商业化库
UGCCommoditySystem = {}

---@class EProductType @商品类型
EProductType = {
	---货币
	Currency = nil,
	---物品
	Item = nil
}

---@class ECurrencyType @购买商品所需货币类型
ECurrencyType = {
	---绿洲币
	OasisCoin = nil,
	---启元币
	ActivityCoin = nil,
	---其他货币
	OtherCoin = nil
}

---@class EAvailableForSale @商品售卖状态
EAvailableForSale = {
	---不售卖
	NotForSale = nil,
	---永久售卖
	PermanentSale = nil,
	---限时售卖
	LimitedTimeSale = nil
}

---@class ELimitType @商品限购状态
ELimitType = {
	---不限购
	NotLimited = nil,
	---每日限购
	DailyLimit = nil,
	---每周限购
	WeeklyLimit = nil,
	---永久限购
	PermanentLimit = nil
}

---@class EStoreId @商品售卖的商城种类
EStoreId = {
	---战斗内
	InGame = nil,
	---玩法详情页
	Lobby = nil
}

---玩家购买商品后广播
---生效范围：服务器&客户端
UGCCommoditySystem.BuyUGCCommodityResultDelegate = nil

---如果本次游戏对局的商品数据跟上一局结算时的物品数据有差异，那么服务端会在 PlayerController:Server_OnUGCCommodityPlayerDataReady() 之前广播此 Delegate
---生效范围：服务器&客户端
---@param PlayerKey int @玩家PlayerKey
---@param UID int @玩家UID
---@param CommodityID int @商品ID
---@param Count int @商品数量
UGCCommoditySystem.BuyUGCCommodityResultBetweenGamesDelegate = nil

---物品使用时广播
---生效范围：服务器&客户端
UGCCommoditySystem.UseUGCCommodityResultDelegate = nil

---在商品列表发生变化时广播
---生效范围：服务器&客户端
UGCCommoditySystem.UGCProductsChangedDelegate = nil

---在UGCCommoditySystem.GetAllPlayerUGCCommodityList() 和 UGCCommoditySystem.GetUGCCommodityList()返回值发生改变时广播
---生效范围：服务器&客户端
UGCCommoditySystem.UGCCommodityPlayerDataChangedDelegate = nil

---获取玩家货币(绿洲币/灰度币)
---生效范围：服务器&客户端
---@param PlayerKey int @玩家PlayerKey，服务器调用必传
---@return uint64 @玩家货币
function UGCCommoditySystem.GetTicket(PlayerKey)
end

---获取启元币
---生效范围：服务器&客户端
---@param PlayerKey int @玩家PlayerKey，服务器调用必传
---@return uint64 @启元币
function UGCCommoditySystem.GetActiveCoin(PlayerKey)
end

---购买绿洲商品
---生效范围：客户端
---@param BuyCommodityCMD string @购买协议，参考：EUGCCommodityCommandType
---@param Name string @物品的名称
---@param Icon string @物品图标
---@param Desc string @物品的描述
---@param Count int @单次购买的数量
---@param Cost int @单个物品的价格 Cost 必须传入 UGCCommoditySystem.GetSellingPriceAfterDiscount 的返回值
---@return PromiseFuture @二次确认弹窗界面对象实例的 PromiseFuture 对象
function UGCCommoditySystem.BuyUGCCommodity(BuyCommodityCMD, Name, Icon, Desc, Count, Cost)
end

---购买绿洲特权商品
---生效范围：客户端
---@param BuyCommodityCMD string @购买协议，参考：EUGCCommodityCommandType
---@param Name string @物品的名称
---@param Icon string @物品图标
---@param Desc string @物品的描述
---@param Count int @单次购买的数量
---@param Cost int @单个物品的价格 Cost 必须传入 UGCCommoditySystem.GetSellingPriceAfterDiscount 的返回值
---@return PromiseFuture @二次确认弹窗界面对象实例的 PromiseFuture 对象
function UGCCommoditySystem.BuyUGCPrivilegeCommodity(BuyCommodityCMD, Name, Icon, Desc, Count, Cost)
end

---购买绿洲商品
---生效范围：客户端
---@param ProductID int @商品 ID
---@param Icon string @物品图标
---@param Desc string @物品的描述
---@param Count int @单次购买的数量
---@return PromiseFuture @二次确认弹窗界面对象实例的 PromiseFuture 对象
function UGCCommoditySystem.BuyUGCCommodity2(ProductID, Icon, Desc, Count)
end

---购买绿洲特权商品
---生效范围：客户端
---@param ProductID int @商品 ID
---@param Icon string @物品图标
---@param Desc string @物品的描述
---@param Count int @单次购买的数量
---@return PromiseFuture @二次确认弹窗界面对象实例的 PromiseFuture 对象
function UGCCommoditySystem.BuyUGCPrivilegeCommodity2(ProductID, Icon, Desc, Count)
end

---使用绿洲物品
---生效范围：客户端
---@param UseCommodityCMD string @使用协议，参考：EUGCCommodityCommandType
---@param CommodityID int @物品ID
---@param Name string @物品的名称
---@param Icon string @物品图标
---@param Desc string @物品的描述
---@param Count int @单次消耗的数量
---@param bShowDialog bool @是否二次确认
---@return PromiseFuture @bShowDialog 为 true 的情况下，返回二次确认弹窗界面对象实例的 PromiseFuture 对象
function UGCCommoditySystem.UseUGCCommodity(UseCommodityCMD, CommodityID, Name, Icon, Desc, Count, bShowDialog)
end

---使用绿洲物品
---生效范围：服务器&客户端
---@param PlayerController PlayerController @玩家控制器 在 DS 端调用的话 PlayerController 必须传，客户端可传 nil，否则调用无效
---@param ObjectID int @物品ID
---@param Icon string @物品图标，填 nil 则使用 UGCObject.ItemSmallIcon（UGCObject 表格中的 ItemSmallIcon（小icon） 字段）
---@param Desc string @物品的描述，填 nil 则使用 UGCObject.ItemDesc（UGCObject 表格中的 ItemDesc（物品描述） 字段）
---@param Count int @单次消耗的数量 
---@param bShowDialog bool @bShowDialog 在 DS 忽略
---@return PromiseFuture @ bShowDialog 为 true 的情况下，返回二次确认弹窗界面对象实例的 PromiseFuture 对象(仅客户端调用)
function UGCCommoditySystem.UseUGCCommodity2(PlayerController, ObjectID, Icon, Desc, Count, bShowDialog)
end

---注册商品购买协议
---生效范围：服务器
---@param BuyCommodityCMD string @购买协议，参考：EUGCCommodityCommandType
---@param ProductID int @商品的ID
---@param Count int @单次购买的数量
function UGCCommoditySystem.RegBuyCMD(BuyCommodityCMD, ProductID, Count)
end

---注册使用物品协议
---生效范围：服务器
---@param UseCommodityCMD string @使用商品协议，参考：EUGCCommodityCommandType
---@param CommodityID int @物品的ID
---@param Count int @单次消耗的数量
function UGCCommoditySystem.RegUseCMD(UseCommodityCMD, CommodityID, Count)
end

---获取所有玩家的物品数据
---生效范围：服务器
---@return table @战斗服务器中所有玩家的物品数据列表
function UGCCommoditySystem.GetAllPlayerUGCCommodityList()
end

---获取主控端物品数据
---生效范围：服务器&客户端
---@param PlayerKey int @玩家PlayerKey，服务器调用必传
---@return table @客户端所属玩家的物品数据列表
function UGCCommoditySystem.GetUGCCommodityList(PlayerKey)
end

---获取所有玩家的绿洲商品限购数据
---生效范围：服务器
---@return table @战斗服务器中所有玩家的商品限购数据列表
function UGCCommoditySystem.GetAllPlayerUGCProductList()
end

---获取所有玩家的绿洲商品限购数据
---生效范围：客户端
---@return table @主控端玩家的商品限购数据列表
function UGCCommoditySystem.GetUGCProductList()
end

---清空所有已购买物品
---生效范围：客户端
function UGCCommoditySystem.ClearCommodity()
end

---获取折扣后商品价格 
---生效范围：服务器&客户端
---@param BuyCommodityCMDOrProductID string|int @购买商品协议 或者 商品ID
---@return int @如果参数无效返回 nil 如果存在折扣返回折扣后的商品售价，否则返回商品表配置的售卖价格（SellingPrice）
function UGCCommoditySystem.GetSellingPriceAfterDiscount(BuyCommodityCMDOrProductID)
end

---显示绿洲币充值界面
---生效范围：客户端
---@return PromiseFuture @绿洲币充值界面对象实例的PromiseFuture对象
function UGCCommoditySystem.ShowRechargeEntryUI()
end