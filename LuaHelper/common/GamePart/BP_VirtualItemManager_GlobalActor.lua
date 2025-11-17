---@class VirtualItemManager:AUGCGamePartGlobalActor @UGC虚拟物品全局管理器
local VirtualItemManager = {}

---生效范围：客户端
---虚拟物品数量发生变化时触发
VirtualItemManager.OnVirtualItemNumUpdatedDelegate = nil

---生效范围：客户端
---物品数量（包括背包物品）发生变化时触发
VirtualItemManager.OnItemNumUpdatedDelegate = nil

---虚拟物品添加物品结果
---@class VirtualItemAddItemResult
---@field bSucceeded bool @是否添加成功
---@field PlayerKey int @添加玩家的PlayerKey
---@field ItemList table @添加的物品列表，以[ItemID]=Number为形式的table
---@field RequestMark string @发起添加物品请求的标记，可以用去区分发起方
local VirtualItemAddItemResult = {}

---虚拟物品移除物品结果
---@class VirtualItemRemoveItemResult
---@field bSucceeded bool @是否添加成功
---@field PlayerKey int @添加玩家的PlayerKey
---@field ItemID int @移除物品的物品ID
---@field Num int @移除物品的数量
local VirtualItemRemoveItemResult = {}

---生效范围：客户端&&服务器
---添加物品后触发
---@param Result VirtualItemAddItemResult @添加结果
VirtualItemManager.AddItemResultDelegate = nil

---生效范围：客户端&&服务器
---移除物品后触发
---@param Result VirtualItemRemoveItemResult @移除结果
VirtualItemManager.RemoveItemResultDelegate = nil

---生效范围：客户端&&服务器
---表格配置数据加载好时触发
VirtualItemManager.TableDataReadyDelegate = nil

---添加多种虚拟物品
---生效范围：服务端
---@param PlayerController UUGCPlayerController @玩家控制器
---@param ItemList table @物品列表，key为物品ID，value为数量
---@param RequestMark string @发起请求标记。会传回AddItemResultDelegate的Result中，可以省略
---@return bool @是否添加成功
function VirtualItemManager:AddVirtualItems(PlayerController, ItemList, RequestMark)
end

---添加虚拟物品 
---生效范围：服务端
---@param PlayerController UUGCPlayerController @玩家控制器
---@param ItemID int @虚拟物品ID
---@param Num int @添加的物品数量
---@param RequestMark string @发起请求标记。会传回AddItemResultDelegate的Result中，可以省略
---@return bool @是否添加成功
function VirtualItemManager:AddVirtualItem(PlayerController, ItemID, Num, RequestMark)
end

---移除虚拟物品 
---生效范围：服务端
---@param PlayerController UUGCPlayerController @玩家控制器
---@param ItemID int @虚拟物品ID
---@param Num int @移除的物品数量
---@param Callback Delegate @回调，可不传参
function VirtualItemManager:RemoveVirtualItem(PlayerController, ItemID, Num, Callback)
end

---移除物品 (包括已映射到背包的物品)
---生效范围：服务端
---@param PlayerController UUGCPlayerController @玩家控制器
---@param ItemID int @虚拟物品ID
---@param Num int @移除的物品数量
---@param Callback Delegate @回调，可不传参
function VirtualItemManager:RemoveItem(PlayerController, ItemID, Num, Callback)
end

--- 获取虚拟物品数量
--- 生效范围：客户端&&服务器
---@param ItemID int @物品ID
---@param PlayerController UUGCPlayerController @玩家控制器，客户端调用可以不传参，即默认主控玩家控制器
---@return int
function VirtualItemManager:GetVirtualItemNum(ItemID, PlayerController)
end

--- 获取物品数量（包括已映射到背包的经典物品）
--- 生效范围：客户端&&服务器
---@param ItemID int @物品ID
---@param PlayerController UUGCPlayerController @玩家控制器，客户端调用可以不传参，即默认主控玩家控制器
---@return int
function VirtualItemManager:GetItemNum(ItemID, PlayerController)
end

--- 获取非绿洲币购买的物品数量
--- 生效范围：客户端&&服务器
---@param ItemID int @物品ID
---@param PlayerController UUGCPlayerController @玩家控制器，客户端调用可以不传参，即默认主控玩家控制器
---@return int
function VirtualItemManager:GetFreeItemNum(ItemID, PlayerController)
end

--- 获取绿洲币购买的物品数量
--- 生效范围：客户端&&服务器
---@param ItemID int @物品ID
---@param PlayerController UUGCPlayerController @玩家控制器，客户端调用可以不传参，即默认主控玩家控制器
---@return int
function VirtualItemManager:GetOasisItemNum(ItemID, PlayerController)
end

--- 获取已映射到背包的物品数量
--- 生效范围：客户端&&服务器
---@param ItemID int @物品ID
---@param PlayerController UUGCPlayerController @玩家控制器，客户端调用可以不传参，即默认主控玩家控制器
---@return int
function VirtualItemManager:GetMappedItemNum(ItemID, PlayerController)
end

--- 将虚拟物品转移到背包（需配置映射表UGCObjectMapping）
--- 生效范围：服务器
---@param PlayerController PlayerController @玩家控制器
---@param ItemID int @物品ID
---@param ItemNum int @数量
---@return bool @是否转换成功
function VirtualItemManager:MapItemToClassic(PlayerController, ItemID, ItemNum)
end

--- 获取所有虚拟物品ID的信息
--- 生效范围：客户端&&服务器
---@return table
function VirtualItemManager:GetItemDatas()
end

--- 获取虚拟物品ID的信息
--- 生效范围：客户端&&服务器
---@param ItemID int
---@return table @如果没有对应的值则返回nil
function VirtualItemManager:GetItemData(ItemID)
end

--- 获取经典物品ID
--- 生效范围：客户端&&服务器
---@param ItemID int @虚拟物品ID
---@return int @如果没有对应的值则返回nil
function VirtualItemManager:GetClassicItemID(ItemID)
end

--- 获取所有经典物品ID到虚拟物品ID映射数据
--- 生效范围：客户端&&服务器
---@return table
function VirtualItemManager:GetReverseMappingDatas()
end

--- 获取是否已启用虚拟物品到背包物品的映射
--- 生效范围：客户端&&服务器
---@return bool
function VirtualItemManager:GetIsEnableMappingItem()
end

--- 获取虚拟物品ID
--- 生效范围：客户端&&服务器
---@param ClassicItemID int @经典物品ID
---@return int @如果没有对应的值则返回nil
function VirtualItemManager:GetVirtualItemID(ClassicItemID)
end

--- 获取所有已持有的虚拟物品
--- 生效范围：客户端&&服务器
---@param PlayerController UUGCPlayerController @玩家控制器，客户端调用可以不传参，即默认主控玩家控制器
---@return table
function VirtualItemManager:GetOwnedVirtualItems(PlayerController)
end

--- 获取所有已持有的物品（包括已映射到背包的经典物品）
--- 生效范围：客户端&&服务器
---@param PlayerController UUGCPlayerController @玩家控制器，客户端调用可以不传参，即默认主控玩家控制器
---@return table
function VirtualItemManager:GetOwnedItems(PlayerController)
end