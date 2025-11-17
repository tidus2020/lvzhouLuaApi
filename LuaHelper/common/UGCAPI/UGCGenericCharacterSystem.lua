---Experimental
---@class UGCGenericCharacterSystem @怪物系统接口库
_G.UGCGenericCharacterSystem = {}

---Experimental
---强制杀死怪物
---生效范围：服务器
---@param GenericCharacter AUGCGenericCharacter @怪物
function UGCGenericCharacterSystem.KillGenericCharacter(GenericCharacter)
end

---Experimental
---小怪是否存活
---生效范围：服务器&客户端
---@param GenericCharacter AUGCGenericCharacter @怪物
---@return bool @小怪是否存活
function UGCGenericCharacterSystem.IsAlive(GenericCharacter)
end

---Experimental
---目标是否为小怪
---生效范围：服务器&客户端
---@param Target AActor @目标
---@return bool @是否为小怪
function UGCGenericCharacterSystem.IsGenericCharacter(Target)
end

---Experimental
---获取小怪血量
---生效范围：服务器&客户端
---@param GenericCharacter AUGCGenericCharacter @怪物
---@return number @血量
function UGCGenericCharacterSystem.GetHealth(GenericCharacter)
end

---Experimental
---获取小怪血量上限
---生效范围：服务器&客户端
---@param GenericCharacter AUGCGenericCharacter @怪物
---@return number @血量上限
function UGCGenericCharacterSystem.GetHealthMax(GenericCharacter)
end

---Experimental
---设置小怪血量
---生效范围：服务器
---@param GenericCharacter AUGCGenericCharacter @怪物
---@param Health float @血量
function UGCGenericCharacterSystem.SetHealth(GenericCharacter, Health)
end

---Experimental
---设置小怪血量上限
---生效范围：服务器
---@param GenericCharacter AUGCGenericCharacter @怪物
---@param HealthMax float @血量上限
function UGCGenericCharacterSystem.SetHealthMax(GenericCharacter, HealthMax)
end

---Experimental
---启动移动能力
---生效范围：服务器
---@param GenericCharacter AUGCGenericCharacter @怪物
function UGCGenericCharacterSystem.EnableMovement(GenericCharacter)
end

---Experimental
---关闭移动能力
---生效范围：服务器
---@param GenericCharacter AUGCGenericCharacter @怪物
function UGCGenericCharacterSystem.DisableMovement(GenericCharacter)
end

---Experimental
---设置避障组
---生效范围：服务器
---@param GenericCharacter AUGCGenericCharacter @怪物
---@param AvoidanceGroup EGenericAvoidanceGroup @避障组
function UGCGenericCharacterSystem.SetAvoidanceGroup(GenericCharacter, AvoidanceGroup)
end

---Experimental
---移动到目标位置(注意不要和行为树移动冲突)
---生效范围：服务器
---@param GenericCharacter AUGCGenericCharacter @怪物
---@param InDestination FVector @目的地
---@param InStopRadius float @停止距离
function UGCGenericCharacterSystem.MoveTo(GenericCharacter, InDestination, InStopRadius)
end

---Experimental
---停止移动(注意不要和行为树移动冲突)
---生效范围：服务器
---@param GenericCharacter AUGCGenericCharacter @怪物
function UGCGenericCharacterSystem.StopMove(GenericCharacter)
end

---Experimental
---获取当前怪物动量
---生效范围：服务器/客户端
---@param GenericCharacter AUGCGenericCharacter @怪物
---@return FVector @当前动量
function UGCGenericCharacterSystem.GetCurrentVelocity(GenericCharacter)
end

---Experimental
---设置最大移动速度
---生效范围：服务器
---@param GenericCharacter AUGCGenericCharacter @怪物
---@param InSpeed float @速度
---@param Resaon int @原因
function UGCGenericCharacterSystem.SetMaxSpeed(GenericCharacter, InSpeed, Resaon)
end

---Experimental
---获取最大移动速度
---生效范围：服务器
---@param GenericCharacter AUGCGenericCharacter @怪物
---@return float @最大移动速度
function UGCGenericCharacterSystem.GetMaxSpeed(GenericCharacter)
end

---Experimental
---获取默认最大移动速度
---生效范围：服务器
---@param GenericCharacter AUGCGenericCharacter @怪物
---@return float @默认最大移动速度
function UGCGenericCharacterSystem.GetDefaultMaxSpeed(GenericCharacter)
end

---Experimental
---获取当前仇恨目标
---生效范围：服务器
---@param GenericCharacter AUGCGenericCharacter @怪物
---@return AActor @当前仇恨对象
function UGCGenericCharacterSystem.GetTargetEnemy(GenericCharacter)
end

---Experimental
---运行指定行为树
---生效范围：服务器
---@param GenericCharacter AUGCGenericCharacter @怪物
---@param BehaviorTreePath string @行为树路径
function UGCGenericCharacterSystem.RunBehavior(GenericCharacter, BehaviorTreePath)
end

---Experimental
---停止当前行为树
---生效范围：服务器
---@param GenericCharacter AUGCGenericCharacter @怪物
---@param Reason string @原因
function UGCGenericCharacterSystem.StopBehavior(GenericCharacter, Reason)
end

---Experimental
---暂停当前行为树
---生效范围：服务器
---@param GenericCharacter AUGCGenericCharacter @怪物
---@param Reason string @原因
function UGCGenericCharacterSystem.PauseBehavior(GenericCharacter, Reason)
end

---Experimental
---继续当前行为树
---生效范围：服务器
---@param GenericCharacter AUGCGenericCharacter @怪物
---@param Reason string @原因
function UGCGenericCharacterSystem.ResumeBehavior(GenericCharacter, Reason)
end

---Experimental
---播放蒙太奇动画
---生效范围：客户端
---@param GenericCharacter AUGCGenericCharacter @怪物
---@param AnimMontage UAnimMontage @蒙太奇动画
---@param InPlayRate float @播放速率
function UGCGenericCharacterSystem.PlayAnimMontage(GenericCharacter, AnimMontage, InPlayRate)
end

---Experimental
---通过Tag播放蒙太奇动画
---生效范围：客户端
---@param GenericCharacter AUGCGenericCharacter @怪物
---@param AnimGameplayTag FGameplayTag @蒙太奇动画Tag
---@param InPlayRate float @播放速率
function UGCGenericCharacterSystem.PlayAnimMontageByTag(GenericCharacter, AnimGameplayTag, InPlayRate)
end

---Experimental
---覆盖指定Tag的动画资源
---生效范围：客户端
---@param GenericCharacter AUGCGenericCharacter @怪物
---@param Data FGenericCharacterAnimOverrideData @覆写数据
---@param BlendTime float @混合时间
function UGCGenericCharacterSystem.AddOverrideAnimAsset(GenericCharacter, Data, BlendTime)
end

---Experimental
---移除覆盖指定Tag的动画资源
---生效范围：客户端
---@param GenericCharacter AUGCGenericCharacter @怪物
---@param Data FGenericCharacterAnimOverrideData @覆写数据
---@param BlendTime float @混合时间
function UGCGenericCharacterSystem.RemoveOverrideAnimAsset(GenericCharacter, Data, BlendTime)
end

---Experimental
---是否启用LogicPart
---生效范围：服务器
---@param GenericCharacter AUGCGenericCharacter @怪物
---@param InLogicPartTag FGameplayTag @LogicPart Tag
---@return bool @是否启用
function UGCGenericCharacterSystem.IsEnableLogicPart(GenericCharacter, InLogicPartTag)
end

---Experimental
---在目标位置刷一个怪
---生效范围：服务器
---@param WorldContextObject UObject @世界上下文对象
---@param GenericCharacterClass UClass @怪物的类
---@param Location FVector @刷怪的位置
---@param Rotation FRotator @刷出怪物的朝向
---@return AActor @刷出的怪物
function UGCGenericCharacterSystem.SpawnGenericCharacter(WorldContextObject, GenericCharacterClass, Location, Rotation)
end

---Experimental
---在目标位置根据怪物组表中的ID刷一个怪
---生效范围：服务器
---@param WorldContextObject UObject @世界上下文对象
---@param GroupID int32 @怪物组表中的ID
---@param Location FVector @刷怪的位置
---@param Rotation FRotator @刷出怪物的朝向
---@return AActor @刷出的怪物
function UGCGenericCharacterSystem.SpawnGenericCharacterByGroup(WorldContextObject, GroupID, Location, Rotation)
end

---Experimental
---在指定位置的圆形范围中寻找合适的地面刷出指定数量的怪
---生效范围：服务器
---@param WorldContextObject UObject @世界上下文对象
---@param GenericCharacterClass UClass @怪物的类
---@param Location FVector @刷怪范围的中心位置
---@param Rotation FRotator @刷出怪物的朝向
---@param Range float @刷怪圆形范围的半径
---@param HeightRange float @怪物刷出位置与中心位置的最大高度差
---@param Count int32 @刷出怪物的数量
---@return table @刷出怪物的列表
function UGCGenericCharacterSystem.RangeSpawnGenericCharacters(WorldContextObject, GenericCharacterClass, Location, Rotation, Range, HeightRange, Count)
end

---Experimental
---在指定位置的圆形范围中寻找合适的地面刷出指定数量的怪，怪物类型由怪物组表ID指定
---生效范围：服务器
---@param WorldContextObject UObject @世界上下文对象
---@param GroupID int32 @怪物组表中的ID
---@param Location FVector @刷怪范围的中心位置
---@param Rotation FRotator @刷出怪物的朝向
---@param Range float @刷怪圆形范围的半径
---@param HeightRange float @怪物刷出位置与中心位置的最大高度差
---@param Count int32 @刷出怪物的数量
---@return table @刷出怪物的列表
function UGCGenericCharacterSystem.RangeSpawnGenericCharactersByGroup(WorldContextObject, GroupID, Location, Rotation, Range, HeightRange, Count)
end

---Experimental
---在指定位置的圆形范围中每隔一定时间寻找合适的地面刷出一定数量的怪
---生效范围：服务器
---@param WorldContextObject UObject @世界上下文对象
---@param GenericCharacterClass UClass @怪物类
---@param Location FVector @刷怪范围的中心位置
---@param Rotation FRotator @刷出怪物的朝向
---@param Range float @刷怪圆形范围的半径
---@param HeightRange float @怪物刷出位置与中心位置的最大高度差
---@param MinSpawnCountPerLoop int32 @每次刷怪的最小数量
---@param MaxSpawnCountPerLoop int32 @每次刷怪的最大数量
---@param LoopTimes int32 @总的刷怪轮数
---@param IntervalMinTime float @刷怪轮次间的最小时间间隔
---@param IntervalMaxTime float @刷怪轮次间的最大时间间隔
---@param FirstDelayTime float @从接口调用到首次刷怪的延迟时间
---@param Callback function @回调函数
---@param CallbackSelf table @回调函数的调用主体，静态函数时留空
function UGCGenericCharacterSystem.RangeSpawnGenericCharactersOnTime(WorldContextObject, GenericCharacterClass, Location, Rotation, Range, HeightRange, MinSpawnCountPerLoop, MaxSpawnCountPerLoop, LoopTimes, IntervalMinTime, IntervalMaxTime, FirstDelayTime, Callback, CallbackSelf)
end

---Experimental
---在指定位置的圆形范围中每个一定时间寻找合适的地面刷出一定数量的怪
---生效范围：服务器
---@param WorldContextObject UObject @世界上下文对象
---@param GroupID int32 @怪物组表中的ID
---@param Location FVector @刷怪范围的中心位置
---@param Rotation FRotator @刷出怪物的朝向
---@param Range float @刷怪圆形范围的半径
---@param HeightRange float @怪物刷出位置与中心位置的最大高度差
---@param MinSpawnCountPerLoop int32 @每次刷怪的最小数量
---@param MaxSpawnCountPerLoop int32 @每次刷怪的最大数量
---@param LoopTimes int32 @总的刷怪轮数
---@param IntervalMinTime float @刷怪轮次间的最小时间间隔
---@param IntervalMaxTime float @刷怪轮次间的最大时间间隔
---@param FirstDelayTime float @从接口调用到首次刷怪的延迟时间
---@param Callback function @回调函数
---@param CallbackSelf table @回调函数的调用主体，静态函数时留空
function UGCGenericCharacterSystem.RangeSpawnGenericCharactersByGroupOnTime(WorldContextObject, GroupID, Location, Rotation, Range, HeightRange, MinSpawnCountPerLoop, MaxSpawnCountPerLoop, LoopTimes, IntervalMinTime, IntervalMaxTime, FirstDelayTime, Callback, CallbackSelf)
end

---Experimental
---获取角色骨骼里所有的PartTypeSocket
---生效范围：服务器&客户端
---@param Character ACharacter @角色
---@return UPartTypeSocket[] @PartTypeSocket列表
function UGCGenericCharacterSystem.GetPartTypeSockets(Character)
end

UGCGenericCharacterSystem.GenericPawnState = {}
UGCGenericCharacterSystem.GenericPawnState.Idle = nil
UGCGenericCharacterSystem.GenericPawnState.Move = nil
UGCGenericCharacterSystem.GenericPawnState.Battle = nil
UGCGenericCharacterSystem.GenericPawnState.Turning = nil
UGCGenericCharacterSystem.GenericPawnState.Dead = nil
UGCGenericCharacterSystem.GenericPawnState.HitFly = nil
UGCGenericCharacterSystem.GenericPawnState.Stun = nil

UGCGenericCharacterSystem.LogicPartTags = {}
UGCGenericCharacterSystem.LogicPartTags.FollowWaypoint = nil
UGCGenericCharacterSystem.LogicPartTags.ChooseEnemy = nil
UGCGenericCharacterSystem.LogicPartTags.MapCellControl = nil
UGCGenericCharacterSystem.LogicPartTags.CallForHelp = nil
