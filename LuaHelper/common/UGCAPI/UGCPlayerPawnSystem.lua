---Experimental
---@class UGCPlayerPawnSystem @角色系统接口库
_G.UGCPlayerPawnSystem = {}

---Experimental
--- 0
None = nil

---Experimental
--- 1 << 0
OasisPrivilege = nil

---Experimental
---是否在指定状态下
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@param PawnState EPawnState @角色状态
---@return bool
function UGCPlayerPawnSystem.HasPawnState(PlayerPawn, PawnState)
end

---Experimental
---是否允许进入指定状态
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@param PawnState EPawnState @角色状态
---@return bool
function UGCPlayerPawnSystem.AllowPawnState(PlayerPawn, PawnState)
end

---Experimental
---切换 Pose 状态
---生效范围：客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@param PoseState ESTEPoseState @角色状态
---@return bool
function UGCPlayerPawnSystem.SwitchPoseState(PlayerPawn, PoseState)
end

---Experimental
---进入指定状态
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@param PawnState EPawnState @角色状态
---@return bool
function UGCPlayerPawnSystem.EnterPawnState(PlayerPawn, PawnState)
end

---Experimental
---离开指定状态
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@param PawnState EPawnState @角色状态
---@return bool
function UGCPlayerPawnSystem.LeavePawnState(PlayerPawn, PawnState)
end

---Experimental
---禁用指定状态
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@param PawnState EPawnState @角色状态
---@param IsDisabled bool @是否禁用
function UGCPlayerPawnSystem.DisabledPawnState(PlayerPawn, PawnState, IsDisabled)
end

---Experimental
---获取是否第一人称视角
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn
---@return bool @是不是 FPP 模式
function UGCPlayerPawnSystem.GetIsFPP(PlayerPawn)
end

---Experimental
---设置是否第一人称视角
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@param IsFPP bool @是否第一人称
---@param bForce bool @强制设置人称
---@return bool @设置是否成功
function UGCPlayerPawnSystem.SetIsFPP(PlayerPawn, IsFPP, bForce)
end

---Experimental
---获取是否第三人称视角
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn
---@return bool @是否第三人称
function UGCPlayerPawnSystem.GetIsTPP(PlayerPawn)
end

---Experimental
---设置是否第三人称视角
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@param IsTPP bool @是否第三人称
---@param bForce bool @强制设置 TPP 模式
---@return bool @设置是否成功
function UGCPlayerPawnSystem.SetIsTPP(PlayerPawn, IsTPP, bForce)
end

---Experimental
---获取是否无敌
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return bool @是否无敌
function UGCPlayerPawnSystem.GetIsInvincible(PlayerPawn)
end

---Experimental
---设置是否无敌
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@param IsInvincible bool @是否无敌
function UGCPlayerPawnSystem.SetIsInvincible(PlayerPawn, IsInvincible)
end

---Experimental
---尝试进入跳伞状态
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@param CheckPawnState EPawnState[] @不允许进入跳伞的角色状态
---@param CanOpenParachuteHeight float @允许开伞高度
---@param ForceOpenParachuteHeight float @强制开伞高度
---@param CloseParachuteHeight float @关伞高度
---@param bParachuteAvatarNotShown bool @是否不显示伞包
function UGCPlayerPawnSystem.TryEnterParachuteState(PlayerPawn, CheckPawnState, CanOpenParachuteHeight, ForceOpenParachuteHeight, CloseParachuteHeight, bParachuteAvatarNotShown)
end

---Experimental
---退出跳伞状态
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
function UGCPlayerPawnSystem.ExitParachuteState(PlayerPawn)
end

---Experimental
---根据玩家角色的骨骼名称修改骨骼的显隐性
---生效范围：客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@param BoneName FName @骨骼名称
---@param bHide bool @true隐藏，false显示
function UGCPlayerPawnSystem.HideBoneByBoneName(PlayerPawn, BoneName, bHide)
end

---Experimental
---切换玩家角色使用的全身骨骼体
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@param SkeletalMeshPath string @全身骨骼体路径
function UGCPlayerPawnSystem.ChangeAvatarMesh(PlayerPawn, SkeletalMeshPath)
end

---Experimental
---恢复玩家角色使用的全身骨骼体
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
function UGCPlayerPawnSystem.RecoverAvatarMesh(PlayerPawn)
end

---Experimental
---玩家死亡取消生成盒子
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@param bIsSkip bool @玩家是否取消生成死亡盒子
function UGCPlayerPawnSystem.SkipSpawnDeadTombBox(PlayerPawn, bIsSkip)
end

---Experimental
---获取角色骨骼里所有的PartTypeSocket
---生效范围：服务器&客户端
---@param Character ACharacter @角色
---@return UPartTypeSocket[] @PartTypeSocket列表
function UGCPlayerPawnSystem.GetPartTypeSockets(Character)
end

---Experimental
---设置玩家的默认复活方式
---生效范围：服务器
---@param Method EUGCPlayerRespawnPointSelectionMethod @复活方式
---@param RespawnMethodInfo FVector @指定复活位置（仅选择复活方式为指定复活点生效）
function UGCPlayerPawnSystem.SetDefaultPlayerRespawnPointSelectionMethod(Method, RespawnMethodInfo)
end

---Experimental
---设置玩家默认的出生方式
---生效范围：服务器
---@param Method EUGCPlayerSpawnPointSelectionMethod @出生方式
---@param SpawnMethodInfo FVector|uint8 @出生点类型
---@param PlayerStartInfo bool @是否随机出生点ID
function UGCPlayerPawnSystem.SetDefaultPlayerSpawnPointSelectionMethod(Method, SpawnMethodInfo, PlayerStartInfo)
end

---Experimental
---复活单个角色
---生效范围：服务器
---@param PlayerKey int32 @PlayerKey
---@param RespawnDelayTime float @复活延时时间，默认为0
---@param IsDestoryAlivePawn bool @是否销毁当前未死亡的角色
---@param DestroyDelayTime float @销毁未死亡角色的延时时间，默认为0.01，销毁时间不能设为零
function UGCPlayerPawnSystem.RespawnPlayer(PlayerKey, RespawnDelayTime, IsDestoryAlivePawn, DestroyDelayTime)
end

---Experimental
---复活所有角色
---生效范围：服务器
---@param RespawnDelayTime float @复活延时时间，默认为0
---@param IsDestroyAlivePawn bool @是否销毁当前未死亡的角色
---@param DestroyDelayTime float @销毁未死亡角色的延时时间，默认为0
function UGCPlayerPawnSystem.RespawnAllPlayers(RespawnDelayTime, IsDestroyAlivePawn, DestroyDelayTime)
end

---Experimental
---设置救援队友是否能被打断
---生效范围：服务器
---@param InPawn PlayerPawn @角色
---@param bCanBeInterrupt bool @是否能被打断
---@param CanBeInterruptWhenOverRadius float @施救者可以移动的范围半径(传入的bCanBeInterrupt为true时这个变量才生效)
function UGCPlayerPawnSystem.SetRescueInterruptable(InPawn, bCanBeInterrupt, CanBeInterruptWhenOverRadius)
end

---Experimental
---设置救援队友的时长
---生效范围：服务器
---@param InPawn PlayerPawn @角色
---@param RescueOtherDuration float @救援队友的时长
function UGCPlayerPawnSystem.SetRescueOtherDuration(InPawn, RescueOtherDuration)
end

---Experimental
---设置自救的冷却时间
---生效范围：服务器
---@param InPawn PlayerPawn @角色
---@param RescuingSelfCDTime float @救援队友的冷却时间
function UGCPlayerPawnSystem.SetRescuingSelfCDTime(InPawn, RescuingSelfCDTime)
end

---Experimental
---确认救援队友
---生效范围：服务器
---@param InPawn PlayerPawn @角色
---@param InTargetPawn PlayerPawn @救援对象
function UGCPlayerPawnSystem.ConfirmRescueOther(InPawn, InTargetPawn)
end

---Experimental
---确认救援队友并将队友立即救起
---生效范围：服务器
---@param InPawn PlayerPawn @角色
---@param InTargetPawn PlayerPawn @救援对象
function UGCPlayerPawnSystem.ConfirmRescueOtherImmediately(InPawn, InTargetPawn)
end

---Experimental
---设置玩家倒地后立即死亡
---生效范围：服务器
---@param InPawn PlayerPawn @角色
---@param bIsDirectlyDie bool @是否倒地后立即死亡
function UGCPlayerPawnSystem.SetIsDirectlyDie(InPawn, bIsDirectlyDie)
end

---Experimental
---设置玩家描边
---生效范围：客户端
---@param InPawn PlayerPawn @角色
---@param bIsDrawOutline bool @是否描边
---@param OutlineThickness float @描边粗细
---@param OutlineColor FLinearColor @描边颜色
function UGCPlayerPawnSystem.DrawOutline(InPawn, bIsDrawOutline, OutlineThickness, OutlineColor)
end

---Experimental
---添加透视效果
---生效范围：客户端
---@param TargetCharacter ACharacter @被透视的角色或怪
---@param Causer AActor @透视的发起方
---@param Type EPEBuffOcclusionHighlightType @透视类型(仅Causer透视/Causer及其队友透视/所有人)
---@param Color FLinearColor @透视颜色
---@return int @透视ID，用于移除透视效果,<=0为无效值
function UGCPlayerPawnSystem.AddOcclusionHighlight(TargetCharacter, Causer, Type, Color)
end

---Experimental
---移除透视效果
---生效范围：客户端
---@param WorldContextObject UObject @世界上下文对象
---@param OcclusionID int @透视ID，AddOcclusionHighlight函数的返回值, <=0为无效值
function UGCPlayerPawnSystem.RemoveOcclusionHighlight(WorldContextObject, OcclusionID)
end

---Experimental
---修改角色发出的声音音量
---生效范围：客户端
---@param InPawn PlayerPawn @角色
---@param Volume float @音量大小
function UGCPlayerPawnSystem.SetOutputBusVolume(InPawn, Volume)
end