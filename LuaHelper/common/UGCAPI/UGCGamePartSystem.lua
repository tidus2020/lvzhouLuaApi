---Experimental
---@class UGCGamePartSystem @GamePart系统接口库
_G.UGCGamePartSystem = {}

---Experimental
---获取指定GamePart的Config
---生效范围：服务器&客户端
---@param GamePartName string @GamePart名称
---@return UUGCGamePartConfig @指定GamePart的Config
function UGCGamePartSystem.GetGamePartConfig(GamePartName)
end

---Experimental
---获取指定GamePart的GlobalActor
---生效范围：服务器&客户端
---@param GamePartName string @GamePart名称
---@return AActor @指定GamePart的GlobalActor
function UGCGamePartSystem.GetGamePartGlobalActor(GamePartName)
end

---Experimental
---获取指定GamePart的指定玩家的指定PlayerComponent
---@param GamePartName string @GamePart名称
---@param PC PlayerController @玩家控制器
---@param PlayerComponentName string @PlayerComponent名称
---@return UActorComponent @指定的PlayerComponent
function UGCGamePartSystem.GetGamePartPlayerComponent(GamePartName, PC, PlayerComponentName)
end

---Experimental
---获取指定GamePart是否已加载
---@param GamePartName string @GamePart名称
---@return bool @GamePart是否已加载
function UGCGamePartSystem.IsGamePartLoaded(GamePartName)
end

---Experimental
---获取所有已加载的GamePart
---@return string[] @所有已加载的GamePart列表
function UGCGamePartSystem.GetAllLoadedGameParts()
end

UGCGamePartSystem.CircleManager = {}

---获取毒圈管理GamePart是否已加载
---@return bool @毒圈管理GamePart是否已加载
function UGCGamePartSystem.CircleManager.IsLoaded()
end

---获取毒圈管理Config
---@return GP_CircleManager_C @毒圈管理Config
function UGCGamePartSystem.CircleManager.GetConfig()
end

UGCGamePartSystem.AirDropManager = {}

---获取空投管理GamePart是否已加载
---@return bool @空投管理GamePart是否已加载
function UGCGamePartSystem.AirDropManager.IsLoaded()
end

---获取空投管理Config
---@return GP_AirDropManager_C @空投管理Config
function UGCGamePartSystem.AirDropManager.GetConfig()
end

UGCGamePartSystem.BackpackV2 = {}

---获取新背包GamePart是否已加载
---@return bool @新背包GamePart是否已加载
function UGCGamePartSystem.BackpackV2.IsLoaded()
end

---获取新背包Config
---@return GP_BackpackV2_C @新背包Config
function UGCGamePartSystem.BackpackV2.GetConfig()
end

---获取新背包内核PlayerComponent
---@param PC PlayerController @玩家控制器
---@return BP_BackpackComponentV2_C @新背包内核PlayerComponent
function UGCGamePartSystem.BackpackV2.GetPlayerComponent_BackpackV2_Core(PC)
end

---获取新背包UIPlayerComponent
---@param PC PlayerController @玩家控制器
---@return BP_BackpackUIComponentV2_C @新背包UIPlayerComponent
function UGCGamePartSystem.BackpackV2.GetPlayerComponent_BackpackV2_UI(PC)
end

UGCGamePartSystem.VirtualItemManager = {}

---获取虚拟物品管理GamePart是否已加载
---@return bool @虚拟物品管理GamePart是否已加载
function UGCGamePartSystem.VirtualItemManager.IsLoaded()
end

---获取虚拟物品管理Config
---@return GP_VirtualItemManager_C @虚拟物品管理Config
function UGCGamePartSystem.VirtualItemManager.GetConfig()
end

---获取虚拟物品管理GlobalActor
---@return VirtualItemManager @虚拟物品管理GlobalActor
function UGCGamePartSystem.VirtualItemManager.GetGlobalActor()
end

UGCGamePartSystem.CommodityOperationManager = {}

---获取商业化操作管理GamePart是否已加载
---@return bool @商业化操作管理GamePart是否已加载
function UGCGamePartSystem.CommodityOperationManager.IsLoaded()
end

---获取商业化操作管理Config
---@return GP_CommodityOperationManager_C @商业化操作管理Config
function UGCGamePartSystem.CommodityOperationManager.GetConfig()
end

---获取商业化操作管理GlobalActor
---@return CommodityOperationManager @商业化操作管理GlobalActor
function UGCGamePartSystem.CommodityOperationManager.GetGlobalActor()
end

UGCGamePartSystem.RankingListManager = {}

---获取排行榜管理GamePart是否已加载
---@return bool @排行榜管理GamePart是否已加载
function UGCGamePartSystem.RankingListManager.IsLoaded()
end

---获取排行榜管理Config
---@return GP_RankingListManager_C @排行榜管理Config
function UGCGamePartSystem.RankingListManager.GetConfig()
end

---获取排行榜管理GlobalActor
---@return RankingListManager @排行榜管理GlobalActor
function UGCGamePartSystem.RankingListManager.GetGlobalActor()
end

---获取排行榜管理PlayerComponent
---@param PC PlayerController @玩家控制器
---@return RankingListPlayerComponent @排行榜管理PlayerComponent
function UGCGamePartSystem.RankingListManager.GetPlayerComponent_RankingList(PC)
end

UGCGamePartSystem.TaskManager = {}

---获取任务管理GamePart是否已加载
---@return bool @任务管理GamePart是否已加载
function UGCGamePartSystem.TaskManager.IsLoaded()
end

---获取任务管理Config
---@return GP_TaskManager_C @任务管理Config
function UGCGamePartSystem.TaskManager.GetConfig()
end

---获取任务管理GlobalActor
---@return TaskManager @任务管理GlobalActor
function UGCGamePartSystem.TaskManager.GetGlobalActor()
end

---获取任务管理PlayerComponent
---@param PC PlayerController @玩家控制器
---@return TaskPlayerComponent @任务管理PlayerComponent
function UGCGamePartSystem.TaskManager.GetPlayerComponent_Task(PC)
end

