_G._UGC = {}


--- UGCAchievementSystem.lua ---

---累积徽章进度
---计数为覆盖累计，单场内多次调用不会累加计数，需自行计算累计总数单次调用
---详细使用流程参考wiki (https://developer.gp.qq.com/wiki/#/lvzhou_huizhang.html)
---生效范围：服务器
---@param PlayerKey int @玩家PlayerKey
---@param AchievementID int @徽章ID
---@param Count int @徽章计数
---@see UGCAchievementSystem#AddAchievementProgress
_G._UGC.AddAchievementProgress = function(PlayerKey, AchievementID, Count) end


--- UGCActorComponentUtility.lua ---

---在游戏世界中生成指定类型的 Actor
---生效范围：服务器&客户端
---@param WorldContextObject UObject @世界上下文对象
---@param ActorClass UClass @要生成的 Actor 类型，需通过 UGCObjectUtility.LoadClass 加载类引用
---@param Location Vector @生成位置坐标，推荐使用 {X=1,Y=1,Z=1} 构造
---@param Rotation Rotator @生成旋转角度，推荐使用 {X=0,Y=0,Z=0} 构造
---@param Scale3D Vector @可生成缩放比例，推荐使用 {X=1,Y=1,Z=1} 构造，默认值: Vector(0,0,0)，建议使用Vector(1,1,1)保持原始比例
---@param Owner Actor @新生成 Actor 的所属对象
---@return Actor @新生成的 Actor 实例
---@see UGCActorComponentUtility#SpawnActor
_G._UGC.SpawnActor = function(WorldContextObject, ActorClass, Location, Rotation, Scale3D, Owner) end

---销毁Actor
---生效范围：服务器&客户端
---@param InActor AActor @Actor
---@see UGCActorComponentUtility#DestroyActor
_G._UGC.DestroyActor = function(InActor) end

---获取Actor的ToString
---生效范围：客户端&服务器
---@param InActor AActor @Actor
---@return string @ToString
---@see UGCActorComponentUtility#ToString
_G._UGC.ToString = function(InActor) end

---获取Actor的Owner
---生效范围：客户端&服务器
---@param InActor AActor @Actor
---@return AActor @Owner
---@see UGCActorComponentUtility#GetOwner
_G._UGC.GetOwner = function(InActor) end

---设置Actor的Owner
---生效范围：服务器
---@param InActor AActor @Actor
---@param InOwner AActor @Owner
---@see UGCActorComponentUtility#SetOwner
_G._UGC.SetOwner = function(InActor, InOwner) end

---附着到Actor上
---生效范围：服务器
---@param InActor AActor @Actor
---@param InAttachTo AActor @需要附着到的Actor
---@param LocationRule EAttachmentRule @附着位置规则
---@param RotationRule EAttachmentRule @附着旋转规则
---@param ScaleRule EAttachmentRule @附着缩放规则
---@param InSocketName string @需要附着到的SocketName
---@see UGCActorComponentUtility#AttachToActor
_G._UGC.AttachToActor = function(InActor, InAttachTo, LocationRule, RotationRule, ScaleRule, InSocketName) end

---附着到Component上
---生效范围：服务器
---@param InActor AActor @Actor
---@param InAttachTo USceneComponent @需要附着到的Actor
---@param LocationRule EAttachmentRule @附着位置规则
---@param RotationRule EAttachmentRule @附着旋转规则
---@param ScaleRule EAttachmentRule @附着缩放规则
---@param InSocketName string @需要附着到的SocketName
---@param bWeldSimulatedBodies bool @是否保持相对位置不变/是否焊接为模拟刚体
---@see UGCActorComponentUtility#AttachToComponent
_G._UGC.AttachToComponent = function(InActor, InAttachTo, LocationRule, RotationRule, ScaleRule, InSocketName, bWeldSimulatedBodies) end

---将Component从父Actor上拆离
---生效范围：服务器
---@param InComponent USceneComponent @Actor
---@param bMaintainWorldPosition bool @是否保持位置不变
---@param bCallModify bool @是否调用Modify
---@see UGCActorComponentUtility#DetachFromParent
_G._UGC.DetachFromParent = function(InComponent, bMaintainWorldPosition, bCallModify) end

---获取根组件
---生效范围：客户端&服务器
---@param InActor AActor @Actor
---@return USceneComponent @根组件
---@see UGCActorComponentUtility#GetRootComponent
_G._UGC.GetRootComponent = function(InActor) end

---获取Actor上的所有Component
---生效范围：客户端&服务器
---@param InActor AActor @Actor
---@return UActorComponent[] @Actor上的所有Component
---@see UGCActorComponentUtility#GetComponentsByOwner
_G._UGC.GetComponentsByOwner = function(InActor) end

---获取Actor上指定类的Component
---生效范围：客户端&服务器
---@param InActor AActor @Actor
---@param InComonentClass UClass @指定Component的Class
---@return UActorComponent[] @Actor上特定类型的Components
---@see UGCActorComponentUtility#GetComponentsByClass
_G._UGC.GetComponentsByClass = function(InActor, InComonentClass) end

---获取Actor上指定Tag的Component
---生效范围：客户端&服务器
---@param InActor AActor @Actor
---@param InComonentClass UClass @ComponentClass
---@param Tag string @Tag
---@return UActorComponent[] @Components
---@see UGCActorComponentUtility#GetComponentsByTag
_G._UGC.GetComponentsByTag = function(InActor, InComonentClass, Tag) end

---获取指定Class在场景里的所有Actor
---生效范围：客户端&服务器
---@param WorldContextObject UObject @WorldContextObject
---@param ActorClass UClass @ActorClass
---@return AActor[] @Actor列表
---@see UGCActorComponentUtility#GetAllActorsOfClass
_G._UGC.GetAllActorsOfClass = function(WorldContextObject, ActorClass) end

---获取指定Tag在场景里的所有Actor
---生效范围：客户端&服务器
---@param WorldContextObject UObject @WorldContextObject
---@param Tag string @Tag
---@return AActor[] @Actor列表
---@see UGCActorComponentUtility#GetAllActorsWithTag
_G._UGC.GetAllActorsWithTag = function(WorldContextObject, Tag) end

---获取Actor的Transform
---生效范围：客户端&服务器
---@param InActor AActor @Actor
---@return FTransform @Transform
---@see UGCActorComponentUtility#GetActorTransform
_G._UGC.GetActorTransform = function(InActor) end

---设置Actor的Transform
---生效范围：服务器
---@param InActor AActor @Actor
---@param InTransform FTransform @Transform
---@see UGCActorComponentUtility#SetActorTransform
_G._UGC.SetActorTransform = function(InActor, InTransform) end

---判断是否为权威端
---生效范围：客户端&服务器
---@param InActor AActor @Actor
---@return boolean @当前端是否为权威端
---@see UGCActorComponentUtility#HasAuthority
_G._UGC.HasAuthority = function(InActor) end

---创建并注册组件
---生效范围：服务器
---@param InComponentClass UClass @要创建组件对应的Class
---@param InOuter UObject @Outer
---@param InComponentName string @要创建组件对应的Class对应的ObjectName
---@see UGCActorComponentUtility#CreateAndRegisterComponent
_G._UGC.CreateAndRegisterComponent = function(InComponentClass, InOuter, InComponentName) end

---销毁组件
---生效范围：服务器
---@param InActor AActor @Actor
---@param InComponent UActorComponent @要销毁的组件
---@see UGCActorComponentUtility#DestroyComponent
_G._UGC.DestroyComponent = function(InActor, InComponent) end


--- UGCAirDropManagerSystem.lua ---

---生成指定ID空投
---生效范围：服务器
---@param ID int32 @空投配置ID
---@param DroppingLocation FVector @掉落位置 结构Vector={X=0,Y=0,Z=0}
---@param DroppingSpeed float @掉落速度
---@return bool, int32 @是否生成成功, 实例ID
---@see UGCAirDropManagerSystem#GenerateAirDrop
_G._UGC.GenerateAirDrop = function(ID, DroppingLocation, DroppingSpeed) end

---获得所有空投配置
---生效范围：服务器
---@param ID int32 @空投配置ID
---@return OneAirDrop[] @空投配置
---@see UGCAirDropManagerSystem#GetAllAirDropConfigs
_G._UGC.GetAllAirDropConfigs = function(ID) end

---销毁指定实例ID空投
---生效范围：服务器
---@param InsID int32 @指定实例ID的空投 0.1s 后销毁
---@return bool @是否销毁成功
---@see UGCAirDropManagerSystem#DestroyAirDrop
_G._UGC.DestroyAirDrop = function(InsID) end

---获取指定实例ID空投的物品列表
---生效范围：服务器
---@param InsID int32 @空投实例InsID
---@return FPickUpItemData[] @空投的物品列表
---@see UGCAirDropManagerSystem#GetAirDropItemList
_G._UGC.GetAirDropItemList = function(InsID) end

---获取当前场景内所有的实例ID
---生效范围：服务器
---@return int32[] @空投实例ID列表
---@see UGCAirDropManagerSystem#GetAllAirDropInstanceIDs
_G._UGC.GetAllAirDropInstanceIDs = function() end


--- UGCAsyncUtility.lua ---

---创建一个新的 PromiseFuture 实例
--- - 创建实例: 使用 PromiseFuture.New() 创建新的 PromiseFuture 实例。
--- - 设置回调: 使用 Then 和 Else 方法设置成功和失败的回调函数。
--- - 执行逻辑: 使用 Set 方法定义 PromiseFuture 的执行逻辑，可以在其中使用 Yield 暂停执行。
--- - 前置条件: 可以将其他 PromiseFuture 实例作为前置条件，确保在执行当前 PromiseFuture 之前，所有前置条件都已完成。
--- - 自动恢复: 可以设置自动恢复功能，监控对象的状态并在需要时自动恢复执行。
---@param Prerequisite UGCPromiseFuture @可选的前置条件 PromiseFuture 实例
---@vararg any @vararg any @其他可选的前置条件
---@return UGCPromiseFuture @新创建的 PromiseFuture 实例
---@see UGCAsyncUtility#CreatePromiseFuture
_G._UGC.CreatePromiseFuture = function(Prerequisite, ...) end

---新建一个保序列表，并返回ListHandle用于操作
---@return UGCAsyncSequenceHandle @返回的ListHandle
---@see UGCAsyncUtility#NewSequenceList
_G._UGC.NewSequenceList = function() end

---往List里添加变量和函数。激活后时序逻辑为：轮询变量是否为空或者函数是否返回true，当变量不为空的时候，执行对应的函数，所以每次Insert一组变量和函数，就相当于添加一个时序逻辑。
---@param ListHandle UGCAsyncSequenceHandle @保序列表的索引
---@param ParamIndex number @参数插入保序列表的位置，如果是0，则是插入到列表的尾部
---@param InConditionFunction any @可执行的Function或变量
---@param InConditionTable table @轮询变量或函数所在的Table
---@param InFunction function @ 当条件为true时执行的函数
---@param InFunctionTable table @当条件为true时执行函数的Table
---@vararg any @vararg any @可变参数，当条件为true时执行的函数参数
---@see UGCAsyncUtility#InsertItemIntoSequenceList
_G._UGC.InsertItemIntoSequenceList = function(ListHandle, ParamIndex, InConditionFunction, InConditionTable, InFunction, InFunctionTable, ...) end

---激活保序列表
---@param Index number @保序列表的索引
---@param Interval number @自动恢复的间隔，单位为秒
---@param Timeout number @自动恢复的超时时间，单位为秒
---@see UGCAsyncUtility#ActivateSequenceList
_G._UGC.ActivateSequenceList = function(Index, Interval, Timeout) end

---支持并行初始化的通用有序异步加载器
---@param AsyncFun function @需要调用的异步函数（格式：func(LoadPath, CallBack, CallBack_Self)）
---@param ParamTables UGCAsyncSequenceParamTable[] @参数表数组
---@param onCompleteCallback function @最终回调(loadedObjects)
---@return table @loadedObjects
---@see UGCAsyncUtility#AsyncLoadSomething
_G._UGC.AsyncLoadSomething = function(AsyncFun, ParamTables, onCompleteCallback) end


--- UGCAttributeSystem.lua ---

---获取指定属性数值
---生效范围：服务器&客户端
---@param AttributeOwner AActor @操作属性的对象  （如玩家，枪械等，暂不支持带属性组件的普通Actor）
---@param AttributeType UGCNativeGameAttributeType | UGCCustomGameAttributeType @操作属性的枚举  
---@return float @目标数值
---@see UGCAttributeSystem#GetGameAttributeValue
_G._UGC.GetGameAttributeValue = function(AttributeOwner, AttributeType) end

---设置指定属性数值（自动同步到客户端）
---生效范围：服务器
---@param AttributeOwner AActor @操作属性的对象  （如玩家，枪械等，暂不支持带属性组件的普通Actor）
---@param AttributeType UGCNativeGameAttributeType | UGCCustomGameAttributeType @操作属性的枚举  
---@param Value float @操作数值
---@see UGCAttributeSystem#SetGameAttributeValue
_G._UGC.SetGameAttributeValue = function(AttributeOwner, AttributeType, Value) end

---获取指定属性数值的最大值
---生效范围：服务器&客户端
---@param AttributeOwner AActor @操作属性的对象  （如玩家，枪械等，暂不支持带属性组件的普通Actor）
---@param AttributeType UGCNativeGameAttributeType | UGCCustomGameAttributeType @操作属性的枚举  
---@return float @目标数值
---@see UGCAttributeSystem#GetGameAttributeValueMax
_G._UGC.GetGameAttributeValueMax = function(AttributeOwner, AttributeType) end

---获取指定属性数值的最小值
---生效范围：服务器&客户端
---@param AttributeOwner AActor @操作属性的对象  （如玩家，枪械等，暂不支持带属性组件的普通Actor）
---@param AttributeType UGCNativeGameAttributeType | UGCCustomGameAttributeType @操作属性的枚举  
---@return float @目标数值
---@see UGCAttributeSystem#GetGameAttributeValueMin
_G._UGC.GetGameAttributeValueMin = function(AttributeOwner, AttributeType) end

---服务端添加指定属性数值（自动同步到客户端）
---生效范围：服务器
---@param AttributeOwner AActor @操作属性的对象  （如玩家，枪械等，暂不支持带属性组件的普通Actor）
---@param AttributeType UGCNativeGameAttributeType | UGCCustomGameAttributeType @操作属性的枚举  
---@param Value float @操作数值
---@see UGCAttributeSystem#AddGameAttributeValue
_G._UGC.AddGameAttributeValue = function(AttributeOwner, AttributeType, Value) end

---对指定属性添加数值修改操作
---生效范围：服务器
---@param AttributeOwner AActor @操作属性的对象  （如玩家，枪械等，暂不支持带属性组件的普通Actor）
---@param AttributeType UGCNativeGameAttributeType | UGCCustomGameAttributeType @操作属性的枚举  
---@param OperateType EAttrOperator @操作类型
---@param Value float @操作数值
---@return string @操作完成的唯一ID
---@see UGCAttributeSystem#AddGameAttributeOperation
_G._UGC.AddGameAttributeOperation = function(AttributeOwner, AttributeType, OperateType, Value) end

---对指定属性移除特定的数值修改操作
---生效范围：服务器
---@param AttributeOwner AActor @操作属性的对象  （如玩家，枪械等，暂不支持带属性组件的普通Actor）
---@param OperateUniqueID string @操作属性时返回的唯一ID
---@see UGCAttributeSystem#RemoveGameAttributeOperation
_G._UGC.RemoveGameAttributeOperation = function(AttributeOwner, OperateUniqueID) end

---注册指定属性变化时的回调函数
---生效范围：服务器&客户端
---@param AttributeOwner AActor @操作属性的对象  （如玩家，枪械等，暂不支持带属性组件的普通Actor）
---@param AttributeType UGCNativeGameAttributeType | UGCCustomGameAttributeType @操作属性的枚举
---@param CallbackFunction function @此属性变化时的回调函数  函数形式: function(AttributeOwner, AttrName, CurValue) end
---@return Delegate @属性变化的代理
---@see UGCAttributeSystem#AddGameAttributeChangedDelegate
_G._UGC.AddGameAttributeChangedDelegate = function(AttributeOwner, AttributeType, CallbackFunction) end

---清除指定属性变化时的回调函数
---生效范围：服务器&客户端
---@param AttributeOwner AActor @操作属性的对象  （如玩家，枪械等，暂不支持带属性组件的普通Actor）
---@param AttributeType UGCNativeGameAttributeType | UGCCustomGameAttributeType @操作属性的枚举
---@param ChangedDelegate Delegate @注册回调函数时返回的代理
---@see UGCAttributeSystem#RemoveGameAttributeChangedDelegate
_G._UGC.RemoveGameAttributeChangedDelegate = function(AttributeOwner, AttributeType, ChangedDelegate) end

---获取伤害事件上下文中的原对象
---生效范围：服务器
---@param Context FGameMagnitudeContext @伤害事件上下文
---@return UObject @原对象
---@see UGCAttributeSystem#GetSourceObjectFromContext
_G._UGC.GetSourceObjectFromContext = function(Context) end

---获取伤害事件上下文中的受害者
---生效范围：服务器
---@param Context FGameMagnitudeContext @伤害事件上下文
---@return AActor @受害者
---@see UGCAttributeSystem#GetVictimFromContext
_G._UGC.GetVictimFromContext = function(Context) end

---获取伤害事件上下文中的攻击者
---生效范围：服务器
---@param Context FGameMagnitudeContext @伤害事件上下文
---@return AActor @攻击者(如玩家，怪物, 枪械等)
---@see UGCAttributeSystem#GetCauserFromContext
_G._UGC.GetCauserFromContext = function(Context) end

---获取伤害事件上下文中的攻击者Controller
---生效范围：服务器
---@param Context FGameMagnitudeContext @伤害事件上下文
---@return AController @攻击者Controller(如玩家PlayerController，怪物AIController, 枪械所属角色的Controller等)
---@see UGCAttributeSystem#GetInstigatorFromContext
_G._UGC.GetInstigatorFromContext = function(Context) end

---获取伤害事件上下文中的原伤害数值
---生效范围：服务器
---@param Context FGameMagnitudeContext @伤害事件上下文
---@return float @伤害数值
---@see UGCAttributeSystem#GetSourceMagnitudeFromContext
_G._UGC.GetSourceMagnitudeFromContext = function(Context) end

---获取伤害事件上下文中的伤害类型
---生效范围：服务器
---@param Context FGameMagnitudeContext @伤害事件上下文
---@return ERestrictedDamageType @伤害类型
---@see UGCAttributeSystem#GetDamageTypeFromContext
_G._UGC.GetDamageTypeFromContext = function(Context) end

---获取伤害事件上下文中的伤害Tags
---生效范围：服务器
---@param Context FGameMagnitudeContext @伤害事件上下文
---@return FName[] @伤害Tags
---@see UGCAttributeSystem#GetDamageTagsFromContext
_G._UGC.GetDamageTagsFromContext = function(Context) end


--- UGCBackPackSystem.lua ---

---获取背包组件(客户端仅能获取到自己的）
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return UBackpackComponent @背包组件
---@see UGCBackPackSystem#GetBackpackComponent
_G._UGC.GetBackpackComponent = function(PlayerPawn) end

---添加道具
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@param ItemID int @物品ID
---@param Count int @数量
---@return bool
---@see UGCBackPackSystem#AddItem
_G._UGC.AddItem = function(PlayerPawn, ItemID, Count) end

---掉落道具（入参为ItemID，不关心具体哪个道具）
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@param ItemID int @物品ID
---@param Count int @数量
---@param IsDestroy bool @是否直接销毁，不掉落地面
---@return bool
---@see UGCBackPackSystem#DropItem
_G._UGC.DropItem = function(PlayerPawn, ItemID, Count, IsDestroy) end

---使用道具（入参为ItemID，不关心具体哪个道具）
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@param ItemID int @物品ID
---@return bool
---@see UGCBackPackSystem#UseItem
_G._UGC.UseItem = function(PlayerPawn, ItemID) end

---停止使用物品（入参为ItemID，默认选择同ID第一个，仅对物资编辑器生成的绷带，饮料类物资生效）
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@param ItemID int @物品ID
---@return bool
---@see UGCBackPackSystem#DisuseItem
_G._UGC.DisuseItem = function(PlayerPawn, ItemID) end

---根据InstanceID（物品实例ID）掉落道具
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@param InstanceID int @物品实例ID（唯一）
---@param Count int @数量
---@param IsDestroy bool @是否直接销毁，不掉落地面
---@return bool
---@see UGCBackPackSystem#DropItemByInstanceID
_G._UGC.DropItemByInstanceID = function(PlayerPawn, InstanceID, Count, IsDestroy) end

---根据InstanceID（物品实例ID）使用道具
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@param InstanceID int @物品实例ID（唯一）
---@return bool
---@see UGCBackPackSystem#UseItemByInstanceID
_G._UGC.UseItemByInstanceID = function(PlayerPawn, InstanceID) end

---根据InstanceID（物品实例ID）停止使用道具（仅对物资编辑器生成的绷带，饮料类物资生效）
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@param InstanceID int @物品实例ID（唯一）
---@return bool
---@see UGCBackPackSystem#DisuseItemByInstanceID
_G._UGC.DisuseItemByInstanceID = function(PlayerPawn, InstanceID) end

---获取道具数量
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@param ItemID int @物品ID
---@return int @背包内物品数量
---@see UGCBackPackSystem#GetItemCount
_G._UGC.GetItemCount = function(PlayerPawn, ItemID) end

---获取背包里所有道具数据
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return table @LuaTable<ItemData>, ItemData结构：ItemID,InstanceID,Count,Type,SubType,IsAvatar
---@see UGCBackPackSystem#GetAllItemData
_G._UGC.GetAllItemData = function(PlayerPawn) end

---获取ItemData列表
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@param ItemID int @物品ID
---@return table @LuaTable<FBattleItemData>
---@see UGCBackPackSystem#GetAllItemDataByItemID
_G._UGC.GetAllItemDataByItemID = function(PlayerPawn, ItemID) end

---根据InstanceID（物品实例ID）获取ItemData
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@param InstanceID int @物品实例ID（唯一）
---@return FBattleItemData @战斗物品数据
---@see UGCBackPackSystem#GetItemDataByInstanceID
_G._UGC.GetItemDataByInstanceID = function(PlayerPawn, InstanceID) end

---获取背包剩余容量
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return float @剩余容量
---@see UGCBackPackSystem#GetCapacity
_G._UGC.GetCapacity = function(PlayerPawn) end

---获取背包最大剩余容量
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return float @最大剩余容量
---@see UGCBackPackSystem#GetMaxCapacity
_G._UGC.GetMaxCapacity = function(PlayerPawn) end

---是否拥有某类物品
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@param ItemSubType int @道具字类型
---@return bool
---@see UGCBackPackSystem#HasItemBySubType
_G._UGC.HasItemBySubType = function(PlayerPawn, ItemSubType) end

---获取背包中的武器
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return table @FBattleItemData
---@see UGCBackPackSystem#GetWeaponsInBackpack
_G._UGC.GetWeaponsInBackpack = function(PlayerPawn) end

---	获取背包中的武器配件
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return table @FBattleItemData
---@see UGCBackPackSystem#GetWeaponAttachmentsInBackpack
_G._UGC.GetWeaponAttachmentsInBackpack = function(PlayerPawn) end

---获取当前防弹衣
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return FBattleItemData @物品数据
---@see UGCBackPackSystem#GetArmorInBackpack
_G._UGC.GetArmorInBackpack = function(PlayerPawn) end

---获取当前头盔
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return FBattleItemData @物品数据
---@see UGCBackPackSystem#GetHelmatInBackpack
_G._UGC.GetHelmatInBackpack = function(PlayerPawn) end

---获取背包中的所有消耗品
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return table @FBattleItemData
---@see UGCBackPackSystem#GetConsumablesInBackpack
_G._UGC.GetConsumablesInBackpack = function(PlayerPawn) end

---通过传入物品ID判断是否拥有某类物品，例：可传入AKM的物品ID，判断是否拥有枪械
---生效范围：服务器&客户端
---@param ItemID int @物品ID
---@return bool
---@see UGCBackPackSystem#IsAttachItemType
_G._UGC.IsAttachItemType = function(ItemID) end

---传入物品ID判断是否为枪械
---生效范围：服务器&客户端
---@param ItemID int @物品ID
---@return bool
---@see UGCBackPackSystem#IsGunItemType
_G._UGC.IsGunItemType = function(ItemID) end

---获取PickupWrapperClass路径
---生效范围：服务器&客户端
---@param ItemID int @物品ID
---@return FString
---@see UGCBackPackSystem#GetPickupWrapperClassPath
_G._UGC.GetPickupWrapperClassPath = function(ItemID) end

---获取背包内所有枪械配件DefineID
---生效范围：服务端
---@param PlayerPawn PlayerPawn @玩家角色
---@return table @AttachmentDefineID列表 LuaTable<ItemDefineID>
---@see UGCBackPackSystem#GetAllAttachmentDefineIDInBackpack
_G._UGC.GetAllAttachmentDefineIDInBackpack = function(PlayerPawn) end

---获取背包内所有未装备的枪械配件DefineID
---生效范围：服务端
---@param PlayerPawn PlayerPawn @玩家角色
---@return table @AttachmentDefineID列表 LuaTable<ItemDefineID>
---@see UGCBackPackSystem#GetAllUnEquipedAttachmentDefineIDInBackpack
_G._UGC.GetAllUnEquipedAttachmentDefineIDInBackpack = function(PlayerPawn) end


--- UGCBackpackSystemV2.lua ---

---获取背包组件(客户端仅能获取到自己的）
---生效范围：服务器&客户端
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@return UBackpackComponentV2 @UGC V2背包组件
---@see UGCBackpackSystemV2#GetBackpackComponentV2
_G._UGC.GetBackpackComponentV2 = function(Player) end

---凭空添加物品
---生效范围：服务器
---None
---使用 ItemID（配置ID）创建物品。创建的物品会自动尝试合并到已有堆叠上。堆叠时，如果超过最大堆叠数，将进行分堆。
---函数返回会返回成功添加的物品数量，和所有新创建的分堆的实例ID（只有产生新的分堆，才会返回实例ID）。
---如果有多个已有的的分堆，将会尽量尝试将所有分堆都填充到最大堆叠数，才开辟新的分堆。
---新物品不会合并到拥有实例化数据的物品分堆。
---None
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@param ItemID int @物品ID
---@param Count int @数量
---@return int, ItemDefineID[] @已成功添加的物品数量，成功添加的物品实例列表
---@see UGCBackpackSystemV2#AddItemV2
_G._UGC.AddItemV2 = function(Player, ItemID, Count) end

---指定 ItemDefineID(实例ID) 添加物品
---生效范围：服务器
---None
---这个是高级版的添加物品接口，简单需求建议使用“UGCBackpackSystemV2.AddItemV2”。
---由于 ItemDefineID 需要保证唯一，因此需要使用全新的 ItemDefineID 创建物品（UGCItemSystemV2.GetItemDefineID）。
---如果使用另一物品的 ItemDefineID 创建物品，将导致 ID 混乱。
---接口最多创建一个新堆叠，此堆叠的实例ID即函数传入的实例ID。如果此堆叠无法容纳所有需要创建的物品数量，将有一部分物品创建失败。
---接受的实例ID可以提前塞入实例化数据。
---此功能可以用于创建一些随机属性的装备，然后添加进入背包（当然也可以发挥创意，实现其它趣味功能）。
---None
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@param DefineID ItemDefineID @物品 DefineID
---@param Count int @数量
---@param AllowMerge bool @是否允许合并到已有堆叠(默认true)
---@return int @已成功添加的物品数量
---@see UGCBackpackSystemV2#AddItemByDefineIDV2
_G._UGC.AddItemByDefineIDV2 = function(Player, DefineID, Count, AllowMerge) end

---指定ItemID(配置ID)移除物品
---不生成可拾取物
---生效范围：服务器&客户端
---None
---移除时背包将只关注数量，不关注具体是哪个实例。一般适用于不同实例物品都等价的情况。
---由于是由服务器实际执行移除操作，客户端调用后无法立刻获得实际移除的物品数量。且在服务器执行完毕并将结果同步到客户端之前，客户端本地数据不会立刻改变。
---None
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@param ItemID int @物品 ID
---@param Count int @数量
---@return int @服务器:实际移除的物品数量 | 客户端:返回 0
---@see UGCBackpackSystemV2#RemoveItemV2
_G._UGC.RemoveItemV2 = function(Player, ItemID, Count) end

---移除指定物品实例
---不生成可拾取物
---生效范围：服务器&客户端
---None
---只会移除指定的物品实例，不会波及到其它物品实例。
---由于是由服务器实际执行移除操作，客户端调用后无法立刻获得实际移除的物品数量。且在服务器执行完毕并将结果同步到客户端之前，客户端本地数据不会立刻改变。
---None
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@param ItemDefineID ItemDefineID @物品 DefineID
---@param Count int @数量
---@return int @服务器:实际移除的物品数量 | 客户端:返回 0
---@see UGCBackpackSystemV2#RemoveItemByDefineIDV2
_G._UGC.RemoveItemByDefineIDV2 = function(Player, ItemDefineID, Count) end

---指定ItemID(配置ID)丢弃物品
---生成可拾取物
---生效范围：服务器&客户端
---None
---丢弃时背包将只关注数量，不关注具体是哪个实例。一般适用于不同实例物品都等价的情况。
---由于是由服务器实际执行丢弃操作，客户端调用后无法立刻获得实际丢弃的物品数量。且在服务器执行完毕并将结果同步到客户端之前，客户端本地数据不会立刻改变。
---None
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@param ItemID int @物品 ID
---@param Count int @数量
---@return int @服务器:实际丢弃的物品数量 | 客户端:返回 0
---@see UGCBackpackSystemV2#DropItemV2
_G._UGC.DropItemV2 = function(Player, ItemID, Count) end

---丢弃指定物品实例
---生成可拾取物
---生效范围：服务器&客户端
---None
---只会丢弃指定的物品实例，不会波及到其它物品实例。
---丢弃后生成的可拾取物（PickupWrapper）对应的实例ID与丢弃时指定的实例ID并不相同。
---可拾取物将获得一个全新的实例ID，新实例ID依然具有原始实例物品的所有实例化数据。
---由于是由服务器实际执行丢弃操作，客户端调用后无法立刻获得实际丢弃的物品数量。且在服务器执行完毕并将结果同步到客户端之前，客户端本地数据不会立刻改变。
---None
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@param ItemDefineID ItemDefineID @物品 DefineID
---@param Count int @数量
---@return int @服务器:实际丢弃的物品数量 | 客户端:返回 0
---@see UGCBackpackSystemV2#DropItemByDefineIDV2
_G._UGC.DropItemByDefineIDV2 = function(Player, ItemDefineID, Count) end

---尝试整理物品
---尝试将背包中的物品整理整齐(将可堆叠的物品尽量堆叠起来)
---生效范围：服务器&客户端
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@see UGCBackpackSystemV2#TrySortOutItemV2
_G._UGC.TrySortOutItemV2 = function(Player) end

---背包内的物品是否可以使用
---生效范围：服务器&客户端
---None
---默认情况下，返回值等同于物编中物品的"是否可使用"配置
---若在背包组件上重写了CanUseItemV2，将调用重写后的函数并返回
---None
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@param ItemDefineID ItemDefineID @物品 DefineID
---@return bool @物品是否可以使用
---@see UGCBackpackSystemV2#CanUseItemV2
_G._UGC.CanUseItemV2 = function(Player, ItemDefineID) end

---背包内的物品是否可以移除
---生效范围：服务器&客户端
---None
---默认情况下，若物编中物品"是否可移除"配置为true，要移除多少就返回多少，否则返回0
---若在背包组件上重写了CanRemoveItemV2，将调用重写后的函数并返回
---None
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@param ItemDefineID ItemDefineID @物品 DefineID
---@param Count int32 @要移除的数量
---@return int32 @物品可移除的数量
---@see UGCBackpackSystemV2#CanRemoveItemV2
_G._UGC.CanRemoveItemV2 = function(Player, ItemDefineID, Count) end

---背包内的物品是否可以丢弃
---生效范围：服务器&客户端
---None
---默认情况下，若物编中物品"是否可丢弃"配置为true，要移除多少就返回多少，否则返回0
---若在背包组件上重写了CanDropItemV2，将调用重写后的函数并返回
---None
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@param ItemDefineID ItemDefineID @物品 DefineID
---@param Count int32 @要丢弃的数量
---@return int32 @物品可丢弃数量
---@see UGCBackpackSystemV2#CanDropItemV2
_G._UGC.CanDropItemV2 = function(Player, ItemDefineID, Count) end

---使用指定物品
---生效范围：服务器&客户端
---None
---只会使用指定的物品实例，不会波及到其它物品实例。
---由于是由服务器实际执行使用操作，客户端调用后无法立刻获得实际使用物品的结果。且在服务器执行完毕并将结果同步到客户端之前，客户端本地数据不会立刻改变。
---None
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@param ItemDefineID ItemDefineID @物品 DefineID
---@return bool @服务器:是否使用成功 | 客户端:不管成功失败都返回 true
---@see UGCBackpackSystemV2#UseItemV2
_G._UGC.UseItemV2 = function(Player, ItemDefineID) end

---取消使用指定物品
---与 UseItem 对应，用于清理状态
---永远成功，没有失败条件
---支持多次调用，不产生额外副作用，移除物品时自动调用清理
---生效范围：服务器&客户端
---None
---在和平的设计中，物品没有维护"使用中"的状态，因此 Disuse 和 Use 并非是完全对称的概念（和平经典背包与V2背包都遵循这个规则）。物品 Disuse 主要是用于物品清理状态。
---由于是由服务器实际执行取消使用操作，客户端调用后无法立刻获得实际取消使用物品的结果。且在服务器执行完毕并将结果同步到客户端之前，客户端本地数据不会立刻改变。
---None
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@param ItemDefineID ItemDefineID @物品DefineID
---@see UGCBackpackSystemV2#DisuseItemV2
_G._UGC.DisuseItemV2 = function(Player, ItemDefineID) end

---获取物品数量
---如果有多个实例，将获取它们的总数量
---客户端数据可能稍微滞后
---生效范围：服务器&客户端
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@param ItemID int @物品ID
---@return int @背包内物品数量
---@see UGCBackpackSystemV2#GetItemCountV2
_G._UGC.GetItemCountV2 = function(Player, ItemID) end

---获取物品实例数量
---客户端数据可能稍微滞后
---生效范围：服务器&客户端
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@param ItemDefineID ItemDefineID @物品 DefineID
---@return int @背包内物品实例数量
---@see UGCBackpackSystemV2#GetItemCountByDefineIDV2
_G._UGC.GetItemCountByDefineIDV2 = function(Player, ItemDefineID) end

---通过物品 ID，获取所有此 ID 物品实例
---客户端数据可能稍微滞后
---生效范围：服务器&客户端
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@param ItemID int @物品ID
---@return ItemDefineID[] @满足条件的物品实例 DefineID
---@see UGCBackpackSystemV2#GetItemDefineIDsByIDV2
_G._UGC.GetItemDefineIDsByIDV2 = function(Player, ItemID) end

---通过物品 Tag，获取所有含此 Tag 物品实例
---客户端数据可能稍微滞后
---生效范围：服务器&客户端
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@param ItemTag FName @物品Tag
---@return ItemDefineID[] @满足条件的物品实例 DefineID
---@see UGCBackpackSystemV2#GetItemDefineIDsByTagV2
_G._UGC.GetItemDefineIDsByTagV2 = function(Player, ItemTag) end

---获取所有物品实例
---客户端数据可能稍微滞后
---生效范围：服务器&客户端
---None
---只会获得V2背包支持的物品类型，一般为玩法功能性物品（武器、配件、弹药、药品、装备等）。
---经典背包中的部分特殊物品不在此列（服装、皮肤、表情等）。
---None
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@return ItemDefineID[] @背包内所有物品实例 DefineID
---@see UGCBackpackSystemV2#GetAllItemDefineIDsV2
_G._UGC.GetAllItemDefineIDsV2 = function(Player) end

---获取所有装备槽位名称
---返回装备槽位的顺序与V2背包组件配置顺序一致。
---生效范围：服务器&客户端
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@return FName[] @背包所有装备槽位名称
---@see UGCBackpackSystemV2#GetEquipSlots
_G._UGC.GetEquipSlots = function(Player) end

---获取槽位中文名
---生效范围：服务器&客户端
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@param SlotName FName @槽位名称
---@return FName @槽位中文名
---@see UGCBackpackSystemV2#GetSlotDisplayName
_G._UGC.GetSlotDisplayName = function(Player, SlotName) end

---物品是否能装在槽位上(根据配置信息判断)
---生效范围：服务器&客户端
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@param ItemID int @物品ID
---@param SlotName FName @槽位名称
---@return bool @true:可以装备 false:不可以装备
---@see UGCBackpackSystemV2#ItemCanEquipToSlot
_G._UGC.ItemCanEquipToSlot = function(Player, ItemID, SlotName) end

---获取指定装备槽位所装备的物品
---客户端数据可能稍微滞后
---生效范围：服务器&客户端
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@param SlotName FName @槽位名称
---@return ItemDefineID @槽位所装备的物品
---@see UGCBackpackSystemV2#GetEquippedItemBySlotName
_G._UGC.GetEquippedItemBySlotName = function(Player, SlotName) end

---获取指定物品在背包上装备的槽位
---客户端数据可能稍微滞后
---生效范围：服务器&客户端
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@param DefineID ItemDefineID @物品实例 DefineID
---@return FName @物品在背包上装备的槽位。若为空字符串，则物品未装备在背包槽位上。
---@see UGCBackpackSystemV2#GetItemEquipingSlot
_G._UGC.GetItemEquipingSlot = function(Player, DefineID) end

---将物品装在指定槽位
---生效范围：服务器&客户端
---None
---如果此物品已经装备在某个槽位上，将不再能够再次装备。
---只有从部分模板中创建的物品拥有装备功能。
---如果槽位上配置了类型约束，那将只有对应类型的物品能够装备。
---如果对应槽位已经装备了其它物品，会触发卸下装备，然后再将指定物品装备到此槽位。
---一般物品都会占用背包格子容量，但装备后的物品不再占用背包容量。
---由于是由服务器实际执行装备操作，客户端调用后无法立刻获得实际装备的结果。且在服务器执行完毕并将结果同步到客户端之前，客户端本地数据不会立刻改变。
---None
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@param SlotName FName @槽位名称
---@param DefineID ItemDefineID @物品实例 DefineID
---@return bool @服务器:是否装备成功 | 客户端:不管成功失败都返回 true
---@see UGCBackpackSystemV2#EquipItemV2
_G._UGC.EquipItemV2 = function(Player, SlotName, DefineID) end

---将指定槽位的物品卸下
---生效范围：服务器&客户端
---None
---一般物品都会占用背包格子容量，但装备后的物品不再占用背包容量（参考容量限制功能 ）。
---一般情况下如果背包容量已满，卸下装备将会失败。
---由于是由服务器实际执行卸下装备操作，客户端调用后无法立刻获得实际卸下装备的结果。且在服务器执行完毕并将结果同步到客户端之前，客户端本地数据不会立刻改变。
---None
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@param SlotName FName @槽位名称
---@return bool @服务器:是否卸下成功 | 客户端:不管成功失败都返回 true
---@see UGCBackpackSystemV2#UnEquipItemV2
_G._UGC.UnEquipItemV2 = function(Player, SlotName) end

---将物品装在任意槽位
---生效范围：服务器&客户端
---None
---功能类似 EquipItemV2，但无需指定槽位。
---它将会尽量找到一个可装备的空槽位去尝试装备。
---如果所有可装备的槽位都非空，它会尝试向一个非空槽位装备。此时此槽位的原物品，将被卸下。
---由于是由服务器实际执行装备操作，客户端调用后无法立刻获得实际装备的结果。且在服务器执行完毕并将结果同步到客户端之前，客户端本地数据不会立刻改变。
---None
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@param DefineID ItemDefineID @物品实例 DefineID
---@return bool @服务器:是否装备成功 | 客户端:不管成功失败都返回 true
---@see UGCBackpackSystemV2#EquipItemToAnySlotV2
_G._UGC.EquipItemToAnySlotV2 = function(Player, DefineID) end

---交换两个槽位的装备(若其中一个槽位为空,其意义变为将一个槽位的装备移至另一槽位)
---生效范围：服务器&客户端
---None
---交换功能的效果，并不完全与分别卸下再重新装备相同。
---一方面，卸下时可能受背包容量限制。
---另一方面，装备和卸下将触发物品Handle上对应的事件（OnEquip、OnUnEquip）。
---但交换装备时不触发它们，而是对交换槽位的物品Handle分别触发 OnSwapEquipSlot 。
---由于是由服务器实际执行交换操作，客户端调用后无法立刻获得实际交换的结果。且在服务器执行完毕并将结果同步到客户端之前，客户端本地数据不会立刻改变。
---None
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@param SlotNameA FName @槽位名称A
---@param SlotNameB FName @槽位名称B
---@return bool @服务器:是否交换成功 | 客户端:不管成功失败都返回 true
---@see UGCBackpackSystemV2#SwapEquipSlotV2
_G._UGC.SwapEquipSlotV2 = function(Player, SlotNameA, SlotNameB) end

---将物品A附加到另一个物品B的槽位上
---要求物品A和物品B都在背包中
---生效范围：服务器&客户端
---None
---当某物品A附加到一个已装备在背包槽位上的物品B时，物品A也视为进入装备状态，触发物品Handle的OnEquip事件。
---当某物品A附加到另一物品B后，物品B装备到了背包槽位上。此时A会随B一起，进入装备状态，触发物品Handle的OnEquip事件。
---由于是由服务器实际执行附加操作，客户端调用后无法立刻获得实际附加的结果。且在服务器执行完毕并将结果同步到客户端之前，客户端本地数据不会立刻改变。
---None
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@param Equipment ItemDefineID @物品A
---@param TargetItem ItemDefineID @物品B
---@param SlotName FName @物品B上的目标槽位
---@return bool @服务器:是否附加成功 | 客户端:不管成功失败都返回 true
---@see UGCBackpackSystemV2#AttachEquipmentToTargetItem
_G._UGC.AttachEquipmentToTargetItem = function(Player, Equipment, TargetItem, SlotName) end

---解除附加在物品B槽位上的物品A
---生效范围：服务器&客户端
---None
---当某物品A附加到一个已装备在背包槽位上的物品B时，物品A也视为进入装备状态。此时若A解除对B的附加，将取消A的装备状态，触发物品Handle的OnUnEquip事件。
---由于是由服务器实际执行附加操作，客户端调用后无法立刻获得实际附加的结果。且在服务器执行完毕并将结果同步到客户端之前，客户端本地数据不会立刻改变。
---None
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@param TargetItem ItemDefineID @物品B
---@param SlotName FName @物品B上的目标槽位
---@return bool @服务器:是否解除附加成功 | 客户端:不管成功失败都返回 true
---@see UGCBackpackSystemV2#DetachEquipmentToTargetItem
_G._UGC.DetachEquipmentToTargetItem = function(Player, TargetItem, SlotName) end

---获取仓库物品实例数量
---客户端数据可能稍微滞后
---生效范围：服务器&客户端
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@param ItemDefineID ItemDefineID @物品实例 DefineID
---@return int @仓库内物品实例数量
---@see UGCBackpackSystemV2#GetWarehouseItemCountByDefineID
_G._UGC.GetWarehouseItemCountByDefineID = function(Player, ItemDefineID) end

---获取仓库内所有物品实例
---客户端数据可能稍微滞后
---生效范围：服务器&客户端
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@return ItemDefineID[] @仓库内所有物品实例 DefineID
---@see UGCBackpackSystemV2#GetAllWarehouseItemDefineIDs
_G._UGC.GetAllWarehouseItemDefineIDs = function(Player) end

---将背包物品放入仓库
---请注意，实例ID将被转换，真正进入仓库的实例ID和传入的实例ID有所不同
---生效范围：服务器
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@param ItemDefineID ItemDefineID @放入的物品实例ID
---@param PutOnCount int @放入的物品数量
---@return FUGCItemTransferResult @物品转移结果
---@see UGCBackpackSystemV2#PutInWarehouse
_G._UGC.PutInWarehouse = function(Player, ItemDefineID, PutOnCount) end

---将物品从仓库取出
---请注意，实例ID将被转换，真正回到背包的实例ID和传入的实例ID有所不同
---生效范围：服务器
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@param ItemDefineID ItemDefineID @取出的物品实例ID
---@param TakeOutCount int @取出的物品数量
---@return FUGCItemTransferResult @物品转移结果
---@see UGCBackpackSystemV2#TakeOutWarehouse
_G._UGC.TakeOutWarehouse = function(Player, ItemDefineID, TakeOutCount) end

---尝试整理仓库物品
---尝试将仓库中的物品整理整齐
---整理过程中会将可堆叠的物品尽量堆叠起来
---生效范围：服务器
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@see UGCBackpackSystemV2#TrySortOutWarehouseItem
_G._UGC.TrySortOutWarehouseItem = function(Player) end

---获取物品占据背包格子数
---客户端数据可能稍微滞后
---生效范围：服务器&客户端
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@return int @物品占据背包格子数
---@see UGCBackpackSystemV2#GetCellItemCount
_G._UGC.GetCellItemCount = function(Player) end

---获取背包格子容量
---客户端数据可能稍微滞后
---生效范围：服务器&客户端
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@return int @背包格子容量
---@see UGCBackpackSystemV2#GetCellCapacity
_G._UGC.GetCellCapacity = function(Player) end

---获取背包格子容量上限
---生效范围：服务器&客户端
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@return int @背包格子容量上限
---@see UGCBackpackSystemV2#GetMaxCellCapacity
_G._UGC.GetMaxCellCapacity = function(Player) end

---增加背包格子容量
---生效范围：服务器
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@param AddCount int @要增加的容量数
---@return bool @是否增加成功
---@see UGCBackpackSystemV2#AddCellCapacity
_G._UGC.AddCellCapacity = function(Player, AddCount) end

---增加背包格子容量上限(同时增加解锁格子数)
---生效范围：服务器
---None
---背包物品同款功能，扩充额外的容量
---扩充的容量不会持久化(与背包扩容不同)
---None
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@param AddCount int @要增加的容量数
---@return bool @是否增加成功
---@see UGCBackpackSystemV2#AddMaxCellCapacity
_G._UGC.AddMaxCellCapacity = function(Player, AddCount) end

---减少背包格子容量上限(同时减少解锁格子数)
---生效范围：服务器
---None
---背包物品同款功能，减掉扩充的额外容量
---减扩的容量不会持久化(与背包扩容不同)
---使用此接口后，如果有持久化物品，跨对局后可能因为新对局中容量不足而导致物品超限(超限后默认将自动丢弃超限物品)
---None
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@param RemoveCount int @要减少的容量数
---@return bool @是否减少成功
---@see UGCBackpackSystemV2#RemoveMaxCellCapacity
_G._UGC.RemoveMaxCellCapacity = function(Player, RemoveCount) end

---获取仓库格子容量
---客户端数据可能稍微滞后
---生效范围：服务器&客户端
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@return int @仓库格子容量
---@see UGCBackpackSystemV2#GetWarehouseCellCapacity
_G._UGC.GetWarehouseCellCapacity = function(Player) end

---获取仓库格子容量上限
---生效范围：服务器&客户端
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@return int @仓库格子容量上限
---@see UGCBackpackSystemV2#GetWarehouseMaxCellCapacity
_G._UGC.GetWarehouseMaxCellCapacity = function(Player) end

---增加仓库格子容量
---生效范围：服务器
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@param AddCount int @要增加的容量数
---@return bool @是否增加成功
---@see UGCBackpackSystemV2#AddWarehouseCellCapacity
_G._UGC.AddWarehouseCellCapacity = function(Player, AddCount) end

---获取所有占背包格子的物品实例
---Attach 附加到其它物品上的物品，或装备在背包上的物品，不占用背包格子。
---货币类型不占用背包格子。
---客户端数据可能稍微滞后
---生效范围：服务器&客户端
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@return ItemDefineID[] @所有占背包格子的物品 DefineID
---@see UGCBackpackSystemV2#GetAllCellItemDefineIDsV2
_G._UGC.GetAllCellItemDefineIDsV2 = function(Player) end

---获取所有占仓库格子的物品实例
---客户端数据可能稍微滞后
---生效范围：服务器&客户端
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@return ItemDefineID[] @所有占仓库格子的物品 DefineID
---@see UGCBackpackSystemV2#GetAllCellWarehouseItemDefineIDsV2
_G._UGC.GetAllCellWarehouseItemDefineIDsV2 = function(Player) end

---背包格子是否已满
---客户端数据可能稍微滞后
---生效范围：服务器&客户端
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@return bool @背包格子是否已满
---@see UGCBackpackSystemV2#IsCellCapacityFull
_G._UGC.IsCellCapacityFull = function(Player) end

---获取货币类型的物品ID
---生效范围：服务器&客户端
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@return int[] @所有货币物品ID
---@see UGCBackpackSystemV2#GetCurrencyIDList
_G._UGC.GetCurrencyIDList = function(Player) end

---物品是否为货币
---生效范围：服务器&客户端
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@param ItemID int @物品ID
---@return bool @物品是否为货币
---@see UGCBackpackSystemV2#IsCurrency
_G._UGC.IsCurrency = function(Player, ItemID) end

---打开背包主界面
---生效范围：客户端
---局内局外区分仅分为是否物品可丢弃
---@param Style number @[0:全屏背包, 1:半屏背包]
---@param Mode number @1:背包 + 装备  2:背包 + 仓库  3:背包 + 仓库 + 装备
---@see UGCBackpackSystemV2#OpenBackpackPanelStyle
_G._UGC.OpenBackpackPanelStyle = function(Style, Mode) end

---打开背包主界面
---生效范围：客户端
---@param type 1 @:背包 + 装备 2:背包 + 仓库 3:背包 + 仓库 + 装备 [4-6]同1-3，形式为半屏背包
---@see UGCBackpackSystemV2#OpenBackpackPanel
_G._UGC.OpenBackpackPanel = function(Mode) end

---关闭背包主界面
---生效范围：客户端
---@see UGCBackpackSystemV2#CloseBackpackPanel
_G._UGC.CloseBackpackPanel = function() end

---启用背包槽位
---生效范围：服务端
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@param SlotName FName @槽位名称
---@see UGCBackpackSystemV2#SetEquipSlotEnable
_G._UGC.SetEquipSlotEnable = function(Player, SlotName) end

---获取背包槽位启用状态
---生效范围：服务端&客户端
---@param Player PlayerPawn | PlayerController @玩家角色或者玩家控制器
---@param SlotName FName @槽位名称
---@return bool @槽位是否启用
---@see UGCBackpackSystemV2#GetEquipSlotEnable
_G._UGC.GetEquipSlotEnable = function(Player, SlotName) end


--- UGCBuffSystem.lua ---

---【废弃】请使用 UGCPersistEffectSystem
---获取 Buff 组件
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色。所有的接口里的 PlayerPawn 都可以扩展成任意的 Actor，只要这个 Actor 有一个名字叫 BuffSystemComponent 的 Buff 组件即可。
---@return BuffSystemComponent @USTBaseBuffSystemComponent
---@see UGCBuffSystem#GetBuffSystemComponent
_G._UGC.GetBuffSystemComponent = function(PlayerPawn) end

---【废弃】请使用 UGCPersistEffectSystem
---为玩家添加 Buff
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色。所有的接口里的 PlayerPawn 都可以扩展成任意的 Actor，只要这个 Actor 有一个名字叫 BuffSystemComponent 的 Buff 组件即可。
---@param BuffName string @Buff 名
---@param LayerCount int @层数
---@param BuffCauser Controller @施加 Buff 的玩家或 AI 的控制器
---@param CauserActor Actor @施加 Buff 的 Actor，比如说 PlayerPawn、燃烧瓶 Actor 等等
---@return int @Buff 唯一 ID
---@see UGCBuffSystem#AddBuff
_G._UGC.AddBuff = function(PlayerPawn, BuffName, LayerCount, BuffCauser, CauserActor) end

---【废弃】请使用 UGCPersistEffectSystem
---为玩家移除 Buff,本帧内不即时移除
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@param BuffName string @Buff 名
---@param LayerCount int @层数
---@see UGCBuffSystem#RemoveBuff
_G._UGC.RemoveBuff = function(PlayerPawn, BuffName, LayerCount) end

---【废弃】请使用 UGCPersistEffectSystem
---使用唯一 ID 移除 Buff，本帧内不即时移除
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@param InstanceID int @Buff 唯一 ID
---@param LayerCount int @层数
---@see UGCBuffSystem#RemoveBuffByInstanceID
_G._UGC.RemoveBuffByInstanceID = function(PlayerPawn, InstanceID, LayerCount) end

---【废弃】请使用 UGCPersistEffectSystem
---是否存在该 Buff
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@param BuffName string @Buff 名
---@return bool @是否存在 Buff
---@see UGCBuffSystem#HasBuff
_G._UGC.HasBuff = function(PlayerPawn, BuffName) end

---【废弃】请使用 UGCPersistEffectSystem
---获取 Buff 当前层数
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@param BuffName string @Buff 名
---@return int @层数
---@see UGCBuffSystem#GetCurLayer
_G._UGC.GetCurLayer = function(PlayerPawn, BuffName) end

---【废弃】请使用 UGCPersistEffectSystem
---获取 Buff 最大层数
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@param BuffName string @Buff 名
---@return int @最大层数
---@see UGCBuffSystem#GetMaxLayer
_G._UGC.GetMaxLayer = function(PlayerPawn, BuffName) end

---【废弃】请使用 UGCPersistEffectSystem
---获取 Buff 剩余持续时间
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@param BuffName string @Buff 名
---@return float @剩余持续时间
---@see UGCBuffSystem#GetLeftTime
_G._UGC.GetLeftTime = function(PlayerPawn, BuffName) end

---【废弃】请使用 UGCPersistEffectSystem
---获取 Buff 的施加者
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @Buff
---@param InstanceID int @Buff 唯一 ID
---@return Actor @Buff 施加者（弱引用，需使用 Actor:Get() 获取实际对象）
---@see UGCBuffSystem#GetBuffCauserActor
_G._UGC.GetBuffCauserActor = function(PlayerPawn, InstanceID) end


--- UGCCameraManagerSystem.lua ---

---获得第一人称视角下在载具内的 Pitch 视角限制（最小值）
---生效范围：客户端
---@return float @Pitch 视角限制（最小值）
---@see UGCCameraManagerSystem#GetInVehicleFPPViewPitchLimitMin
_G._UGC.GetInVehicleFPPViewPitchLimitMin = function() end

---设置第一人称视角下在载具内的 Pitch 视角限制（最小值）
---生效范围：客户端
---@param PitchLimit float @Pitch 视角限制（最小值）
---@see UGCCameraManagerSystem#SetInVehicleFPPViewPitchLimitMin
_G._UGC.SetInVehicleFPPViewPitchLimitMin = function(PitchLimit) end

---获得第一人称视角下在载具内的 Yaw 视角限制
---生效范围：客户端
---@return float @Yaw 视角限制
---@see UGCCameraManagerSystem#GetInVehicleFPPViewYawLimit
_G._UGC.GetInVehicleFPPViewYawLimit = function() end

---设置第一人称视角下在载具内的 Yaw 视角限制
---生效范围：客户端
---@param YawLimit float @Yaw 视角限制
---@see UGCCameraManagerSystem#SetInVehicleFPPViewYawLimit
_G._UGC.SetInVehicleFPPViewYawLimit = function(YawLimit) end

---获得在载具内的狭窄座位手雷投掷 Yaw 视角限制
---生效范围：客户端
---@return float @Yaw 视角限制
---@see UGCCameraManagerSystem#GetInVehicleNarrowSeatGrenadesYawLimit
_G._UGC.GetInVehicleNarrowSeatGrenadesYawLimit = function() end

---设置在载具内的狭窄座位手雷投掷 Yaw 视角限制
---生效范围：客户端
---@param YawLimit float @Yaw 视角限制
---@see UGCCameraManagerSystem#SetInVehicleNarrowSeatGrenadesYawLimit
_G._UGC.SetInVehicleNarrowSeatGrenadesYawLimit = function(YawLimit) end


--- UGCCampSystem.lua ---

---增加阵营
---生效范围：服务器
---@param InCampName string @阵营名称
---@return int32 @通过CampName创建的阵营ID，CampName与CampID都是阵营唯一标识符
---@see UGCCampSystem#AddCamp
_G._UGC.AddCamp = function(InCampName) end

---设置非玩家Actor所属阵营，例如设置怪物的阵营
---生效范围：服务器
---@param InActor AActor @AActor
---@param InCampID int32 @阵营ID
---@see UGCCampSystem#SetCampForActor
_G._UGC.SetCampForActor = function(InActor, InCampID) end

---设置队伍所属阵营
---生效范围：服务器
---@param InTeamID int32 @队伍ID
---@param InCampID int32 @阵营ID
---@return bool @设置队伍所属阵营是否成功
---@see UGCCampSystem#SetCampForTeam
_G._UGC.SetCampForTeam = function(InTeamID, InCampID) end

---通过非玩家Actor获取阵营ID，获取失败的时候返回-1
---生效范围：客户端&服务器
---@param InActor AActor @AActor
---@return int32 @阵营ID
---@see UGCCampSystem#GetCampIDByActor
_G._UGC.GetCampIDByActor = function(InActor) end

---通过非玩家Actor获取阵营名称，获取失败的时候返回空字符串
---生效范围：客户端&服务器
---@param InActor AActor @AActor
---@return string @阵营名称
---@see UGCCampSystem#GetCampNameByActor
_G._UGC.GetCampNameByActor = function(InActor) end

---通过队伍ID获取阵营ID，获取失败的时候返回-1
---生效范围：客户端&服务器
---@param InTeamID int32 @队伍ID
---@return int32 @阵营ID
---@see UGCCampSystem#GetCampIDByTeamID
_G._UGC.GetCampIDByTeamID = function(InTeamID) end

---通过队伍ID获取阵营名称，获取失败的时候返回空字符串
---生效范围：客户端&服务器
---@param InTeamID int32 @队伍ID
---@return string @阵营名称
---@see UGCCampSystem#GetCampNameByTeamID
_G._UGC.GetCampNameByTeamID = function(InTeamID) end

---设置默认阵营关系
---生效范围：服务器
---@param InCampRelation ECampRelation @阵营关系,1:友好,2:中立,3:敌对
---@see UGCCampSystem#SetDefaultCampRelation
_G._UGC.SetDefaultCampRelation = function(InCampRelation) end

---设置两个阵营之间的阵营关系
---生效范围：服务器
---@param InCampA_ID int32 @阵营A ID
---@param InCampB_ID int32 @阵营B ID
---@param InCampRelation ECampRelation @阵营关系,0:友好,1:中立,2:敌对
---@see UGCCampSystem#SetCampRelation
_G._UGC.SetCampRelation = function(InCampA_ID, InCampB_ID, InCampRelation) end

---获取两个阵营之间的阵营关系，获取失败默认返回中立
---生效范围：服务器
---@param InCampA_ID int32 @阵营A ID
---@param InCampB_ID int32 @阵营B ID
---@return ECampRelation @阵营关系,1:友好,2:中立,3:敌对
---@see UGCCampSystem#GetCampRelation
_G._UGC.GetCampRelation = function(InCampA_ID, InCampB_ID) end

---获取两个Actor之间的阵营关系，获取失败默认返回中立
---生效范围：服务器&客户端
---@param InActorA AActor @AActor
---@param InActorB AActor @AActor
---@return ECampRelation @阵营关系,1:友好,2:中立,3:敌对
---@see UGCCampSystem#GetCampRelationWithActor
_G._UGC.GetCampRelationWithActor = function(InActorA, InActorB) end

---设置阵营出生方式
---生效范围：服务器
---@param InCampID int32 @阵营ID
---@param SpawnPointSelectionMethod EUGCCampSpawnPointSelectionMethod @阵营出生方式
---@param SpawnMethodInfo FVector|uint8 @指定PlayerStartID或者世界坐标
---@param PlayerStartInfo bool @是否随机出生点ID
---@see UGCCampSystem#SetCampDefaultSpawnMethod
_G._UGC.SetCampDefaultSpawnMethod = function(InCampID, SpawnPointSelectionMethod, SpawnMethodInfo, PlayerStartInfo) end


--- UGCCircleManagerSystem.lua ---

---获取当前蓝圈中心
---生效范围：服务器&客户端
---@return Vector2D @蓝圈中心 {X，Y}
---@see UGCCircleManagerSystem#GetBlueCircleCenter
_G._UGC.GetBlueCircleCenter = function() end

---获取当前白圈中心
---生效范围：服务器&客户端
---@return Vector2D @白圈中心 {X，Y}
---@see UGCCircleManagerSystem#GetWhiteCircleCenter
_G._UGC.GetWhiteCircleCenter = function() end

---获取当前蓝圈半径
---生效范围：服务器&客户端
---@return float @半径
---@see UGCCircleManagerSystem#GetBlueCircleRadius
_G._UGC.GetBlueCircleRadius = function() end

---获取当前白圈半径
---生效范围：服务器&客户端
---@return float @半径
---@see UGCCircleManagerSystem#GetWhiteCircleRadius
_G._UGC.GetWhiteCircleRadius = function() end

---获得当前运行到的信号圈序号
---生效范围：服务器
---@return int @信号圈序号 缩圈结束时，返回最后一个信号圈序号
---@see UGCCircleManagerSystem#GetCurrentCircleIndex
_G._UGC.GetCurrentCircleIndex = function() end

---获得所有信号圈配置
---生效范围：服务器
---@return FCirCleCfg[] @所有信号圈配置
---@see UGCCircleManagerSystem#GetAllCircleConfig
_G._UGC.GetAllCircleConfig = function() end

---获取当前信号圈配置
---生效范围：服务器
---@return FCirCleCfg @当前信号圈配置
---@see UGCCircleManagerSystem#GetCurrentConfigCircle
_G._UGC.GetCurrentConfigCircle = function() end

---获取下一信号圈配置
---生效范围：服务器
---@return FCirCleCfg @下一信号圈配置
---@see UGCCircleManagerSystem#GetNextConfigCircle
_G._UGC.GetNextConfigCircle = function() end

---开启或者关闭信号圈（关闭状态则开启，开启状态则关闭）
---生效范围：服务器
---@return bool @调用后状态为开启或者关闭
---@see UGCCircleManagerSystem#TogglePoisonCircle
_G._UGC.TogglePoisonCircle = function() end

---启用信号圈
---生效范围：服务器
---@see UGCCircleManagerSystem#StartCircle
_G._UGC.StartCircle = function() end

---关闭信号圈
---生效范围：服务器
---@see UGCCircleManagerSystem#StopCircle
_G._UGC.StopCircle = function() end

---暂停信号圈
---生效范围：服务器
---@see UGCCircleManagerSystem#PauseCircle
_G._UGC.PauseCircle = function() end

---恢复暂停信号圈
---生效范围：服务器
---@see UGCCircleManagerSystem#ResumeCircle
_G._UGC.ResumeCircle = function() end


--- UGCCommoditySystem.lua ---

---获取玩家货币(绿洲币/灰度币)
---生效范围：服务器&客户端
---@param PlayerKey int @玩家PlayerKey，服务器调用必传
---@return uint64 @玩家货币
---@see UGCCommoditySystem#GetTicket
_G._UGC.GetTicket = function(PlayerKey) end

---获取启元币
---生效范围：服务器&客户端
---@param PlayerKey int @玩家PlayerKey，服务器调用必传
---@return uint64 @启元币
---@see UGCCommoditySystem#GetActiveCoin
_G._UGC.GetActiveCoin = function(PlayerKey) end

---购买绿洲商品
---生效范围：客户端
---@param BuyCommodityCMD string @购买协议，参考：EUGCCommodityCommandType
---@param Name string @物品的名称
---@param Icon string @物品图标
---@param Desc string @物品的描述
---@param Count int @单次购买的数量
---@param Cost int @单个物品的价格 Cost 必须传入 UGCCommoditySystem.GetSellingPriceAfterDiscount 的返回值
---@return PromiseFuture @二次确认弹窗界面对象实例的 PromiseFuture 对象
---@see UGCCommoditySystem#BuyUGCCommodity
_G._UGC.BuyUGCCommodity = function(BuyCommodityCMD, Name, Icon, Desc, Count, Cost) end

---购买绿洲特权商品
---生效范围：客户端
---@param BuyCommodityCMD string @购买协议，参考：EUGCCommodityCommandType
---@param Name string @物品的名称
---@param Icon string @物品图标
---@param Desc string @物品的描述
---@param Count int @单次购买的数量
---@param Cost int @单个物品的价格 Cost 必须传入 UGCCommoditySystem.GetSellingPriceAfterDiscount 的返回值
---@return PromiseFuture @二次确认弹窗界面对象实例的 PromiseFuture 对象
---@see UGCCommoditySystem#BuyUGCPrivilegeCommodity
_G._UGC.BuyUGCPrivilegeCommodity = function(BuyCommodityCMD, Name, Icon, Desc, Count, Cost) end

---购买绿洲商品
---生效范围：客户端
---@param ProductID int @商品 ID
---@param Icon string @物品图标
---@param Desc string @物品的描述
---@param Count int @单次购买的数量
---@return PromiseFuture @二次确认弹窗界面对象实例的 PromiseFuture 对象
---@see UGCCommoditySystem#BuyUGCCommodity2
_G._UGC.BuyUGCCommodity2 = function(ProductID, Icon, Desc, Count) end

---购买绿洲特权商品
---生效范围：客户端
---@param ProductID int @商品 ID
---@param Icon string @物品图标
---@param Desc string @物品的描述
---@param Count int @单次购买的数量
---@return PromiseFuture @二次确认弹窗界面对象实例的 PromiseFuture 对象
---@see UGCCommoditySystem#BuyUGCPrivilegeCommodity2
_G._UGC.BuyUGCPrivilegeCommodity2 = function(ProductID, Icon, Desc, Count) end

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
---@see UGCCommoditySystem#UseUGCCommodity
_G._UGC.UseUGCCommodity = function(UseCommodityCMD, CommodityID, Name, Icon, Desc, Count, bShowDialog) end

---使用绿洲物品
---生效范围：服务器&客户端
---@param PlayerController PlayerController @玩家控制器 在 DS 端调用的话 PlayerController 必须传，客户端可传 nil，否则调用无效
---@param ObjectID int @物品ID
---@param Icon string @物品图标，填 nil 则使用 UGCObject.ItemSmallIcon（UGCObject 表格中的 ItemSmallIcon（小icon） 字段）
---@param Desc string @物品的描述，填 nil 则使用 UGCObject.ItemDesc（UGCObject 表格中的 ItemDesc（物品描述） 字段）
---@param Count int @单次消耗的数量 
---@param bShowDialog bool @bShowDialog 在 DS 忽略
---@return PromiseFuture @ bShowDialog 为 true 的情况下，返回二次确认弹窗界面对象实例的 PromiseFuture 对象(仅客户端调用)
---@see UGCCommoditySystem#UseUGCCommodity2
_G._UGC.UseUGCCommodity2 = function(PlayerController, ObjectID, Icon, Desc, Count, bShowDialog) end

---注册商品购买协议
---生效范围：服务器
---@param BuyCommodityCMD string @购买协议，参考：EUGCCommodityCommandType
---@param ProductID int @商品的ID
---@param Count int @单次购买的数量
---@see UGCCommoditySystem#RegBuyCMD
_G._UGC.RegBuyCMD = function(BuyCommodityCMD, ProductID, Count) end

---注册使用物品协议
---生效范围：服务器
---@param UseCommodityCMD string @使用商品协议，参考：EUGCCommodityCommandType
---@param CommodityID int @物品的ID
---@param Count int @单次消耗的数量
---@see UGCCommoditySystem#RegUseCMD
_G._UGC.RegUseCMD = function(UseCommodityCMD, CommodityID, Count) end

---获取所有玩家的物品数据
---生效范围：服务器
---@return table @战斗服务器中所有玩家的物品数据列表
---@see UGCCommoditySystem#GetAllPlayerUGCCommodityList
_G._UGC.GetAllPlayerUGCCommodityList = function() end

---获取主控端物品数据
---生效范围：服务器&客户端
---@param PlayerKey int @玩家PlayerKey，服务器调用必传
---@return table @客户端所属玩家的物品数据列表
---@see UGCCommoditySystem#GetUGCCommodityList
_G._UGC.GetUGCCommodityList = function(PlayerKey) end

---获取所有玩家的绿洲商品限购数据
---生效范围：服务器
---@return table @战斗服务器中所有玩家的商品限购数据列表
---@see UGCCommoditySystem#GetAllPlayerUGCProductList
_G._UGC.GetAllPlayerUGCProductList = function() end

---获取所有玩家的绿洲商品限购数据
---生效范围：客户端
---@return table @主控端玩家的商品限购数据列表
---@see UGCCommoditySystem#GetUGCProductList
_G._UGC.GetUGCProductList = function() end

---清空所有已购买物品
---生效范围：客户端
---@see UGCCommoditySystem#ClearCommodity
_G._UGC.ClearCommodity = function() end

---获取折扣后商品价格 
---生效范围：服务器&客户端
---@param BuyCommodityCMDOrProductID string|int @购买商品协议 或者 商品ID
---@return int @如果参数无效返回 nil 如果存在折扣返回折扣后的商品售价，否则返回商品表配置的售卖价格（SellingPrice）
---@see UGCCommoditySystem#GetSellingPriceAfterDiscount
_G._UGC.GetSellingPriceAfterDiscount = function(BuyCommodityCMDOrProductID) end

---显示绿洲币充值界面
---生效范围：客户端
---@return PromiseFuture @绿洲币充值界面对象实例的PromiseFuture对象
---@see UGCCommoditySystem#ShowRechargeEntryUI
_G._UGC.ShowRechargeEntryUI = function() end


--- UGCDebugSystem.lua ---

---屏幕左上角逐行打印字符串
---生效范围：客户端
---@param InString FString @要打印的字符串
---@param Color FLinearColor @缺省为红色; 结构Color={A=1,B=1,G=1,R=1}
---@param Duration float @缺省为0，即每帧调用一次，保持一帧时间
---@see UGCDebugSystem#PrintToScreen
_G._UGC.PrintToScreen = function(InString, Color, Duration) end

---清除屏幕上持续时间未过的字符串
---生效范围：客户端
---@see UGCDebugSystem#FlushOnScreenDebugMessages
_G._UGC.FlushOnScreenDebugMessages = function() end

---绘制直线
---生效范围：客户端
---@param LineStart FVector @结构Vector={X=0,Y=0,Z=0}
---@param LineEnd FVector @结构Vector={X=0,Y=0,Z=0}
---@param Color FLinearColor @缺省为红色; 结构Color={A=1,B=1,G=1,R=1} 
---@param Duration float @缺省为0，即每帧调用一次，保持一帧时间
---@see UGCDebugSystem#DrawDebugLine
_G._UGC.DrawDebugLine = function(LineStart, LineEnd, Color, Duration) end

---绘制点
---生效范围：客户端
---@param Position FVector @结构Vector={X=0,Y=0,Z=0}
---@param Size float @点的大小
---@param Color FLinearColor @缺省为红色; 结构Color={A=1,B=1,G=1,R=1}
---@param Duration float @缺省为0，即每帧调用一次，保持一帧时间
---@see UGCDebugSystem#DrawDebugPoint
_G._UGC.DrawDebugPoint = function(Position, Size, Color, Duration) end

---绘制箭头
---生效范围：客户端
---@param LineStart FVector @结构Vector={X=0,Y=0,Z=0}
---@param LineEnd FVector @结构Vector={X=0,Y=0,Z=0}
---@param Color FLinearColor @缺省为红色; 结构Color={A=1,B=1,G=1,R=1}
---@param Duration float @缺省为0，即每帧调用一次，保持一帧时间
---@see UGCDebugSystem#DrawDebugArrow
_G._UGC.DrawDebugArrow = function(LineStart, LineEnd, Color, Duration) end

---绘制圆
---生效范围：客户端
---@param Center FVector @结构Vector={X=0,Y=0,Z=0}
---@param Radius float @圆的半径
---@param Color FLinearColor @缺省为红色; 结构Color={A=1,B=1,G=1,R=1}
---@param Duration float @缺省为0，即每帧调用一次，保持一帧时间
---@param YAxis FVector @椭圆半长轴方向向量，模长影响缩放; 缺省为{X=0,Y=1,Z=0}; 结构Vector={X=0,Y=0,Z=0}
---@param ZAxis FVector @椭圆半短轴方向向量，模长影响缩放; 缺省为{X=0,Y=0,Z=1}; 结构Vector={X=0,Y=0,Z=0}
---@param bDrawAxis bool @缺省为0
---@see UGCDebugSystem#DrawDebugCircle
_G._UGC.DrawDebugCircle = function(Center, Radius, Color, Duration, YAxis, ZAxis, bDrawAxis) end

---绘制坐标系
---生效范围：客户端
---@param AxisLoc FVector @结构Vector={X=0,Y=0,Z=0}
---@param AxisRot FRotator @结构Rot={Pitch=0,Yaw=0,Roll=0}
---@param Scale float @坐标轴长度; 缺省为100
---@param Duration float @缺省为0，即每帧调用一次，保持一帧时间
---@see UGCDebugSystem#DrawDebugCoordinateSystem
_G._UGC.DrawDebugCoordinateSystem = function(AxisLoc, AxisRot, Scale, Duration) end

---绘制盒子
---生效范围：客户端
---@param Center FVector @结构Vector={X=0,Y=0,Z=0}
---@param Extent FVector @表示盒子中心到各面的距离; 结构Vector={X=0,Y=0,Z=0}
---@param Rotation FRotator @结构Rot={Pitch=0,Yaw=0,Roll=0}
---@param Color FLinearColor @缺省为红色; 结构Color={A=1,B=1,G=1,R=1}
---@param Duration float @缺省为0，即每帧调用一次，保持一帧时间
---@see UGCDebugSystem#DrawDebugBox
_G._UGC.DrawDebugBox = function(Center, Extent, Rotation, Color, Duration) end

---绘制球体
---生效范围：客户端
---@param Center FVector @结构Vector={X=0,Y=0,Z=0}
---@param Radius float @球的半径
---@param Color FLinearColor @缺省为红色; 结构Color={A=1,B=1,G=1,R=1}
---@param Duration float @缺省为0，即每帧调用一次，保持一帧时间
---@see UGCDebugSystem#DrawDebugSphere
_G._UGC.DrawDebugSphere = function(Center, Radius, Color, Duration) end

---绘制圆柱体
---生效范围：客户端
---@param Start FVector @结构Vector={X=0,Y=0,Z=0}
---@param End FVector @结构Vector={X=0,Y=0,Z=0}
---@param Radius float @底面半径
---@param Color FLinearColor @缺省为红色; 结构Color={A=1,B=1,G=1,R=1}
---@param Duration float @缺省为0，即每帧调用一次，保持一帧时间
---@see UGCDebugSystem#DrawDebugCylinder
_G._UGC.DrawDebugCylinder = function(Start, End, Radius, Color, Duration) end

---绘制胶囊
---生效范围：客户端
---@param Center FVector @结构Vector={X=0,Y=0,Z=0}
---@param HalfHeight float @胶囊半高
---@param Radius float @截面圆半径
---@param Rotation FRotator @结构Rot={Pitch=0,Yaw=0,Roll=0};
---@param Color FLinearColor @缺省为红色; 结构Color={A=1,B=1,G=1,R=1}
---@param Duration float @缺省为0，即每帧调用一次，保持一帧时间
---@see UGCDebugSystem#DrawDebugCapsule
_G._UGC.DrawDebugCapsule = function(Center, HalfHeight, Radius, Rotation, Color, Duration) end

---绘制文本
---生效范围：客户端
---@param TextLocation FVector @未绑定Actor时为世界坐标，绑定Actor时为相对Actor的坐标; 结构Vector={X=0,Y=0,Z=0}
---@param Text FString @显示的文本
---@param TestBaseActor AActor @绑定在哪个Actor上
---@param Color FLinearColor @缺省为红色; 结构Color={A=1,B=1,G=1,R=1}
---@param Duration float @缺省为0，即每帧调用一次，保持一帧时间
---@see UGCDebugSystem#DrawDebugString
_G._UGC.DrawDebugString = function(TextLocation, Text, TestBaseActor, Color, Duration) end

---清空场景中持续时间未过的调试文本（不包括UI）
---生效范围：客户端
---@see UGCDebugSystem#FlushDebugStrings
_G._UGC.FlushDebugStrings = function() end

---清空场景中持续时间未过的调试图形
---生效范围：客户端
---@see UGCDebugSystem#FlushDebugLines
_G._UGC.FlushDebugLines = function() end

---绘制Actor名称
---生效范围：客户端
---@param Actor AActor @目标Actor
---@param Offset FVector @结构Vector={X=0,Y=0,Z=0}
---@param Color FLinearColor @缺省为红色; 结构Color={A=1,B=1,G=1,R=1}
---@param Duration float @缺省为0，即每帧调用一次，保持一帧时间
---@see UGCDebugSystem#DrawDebugActorName
_G._UGC.DrawDebugActorName = function(Actor, Offset, Color, Duration) end

---绘制Actor运动轨迹
---生效范围：客户端
---@param Actor AActor @目标Actor
---@param Color FLinearColor @缺省为红色; 结构Color={A=1,B=1,G=1,R=1}
---@param Duration float @缺省为0，此时运动轨迹将持续保留
---@see UGCDebugSystem#DrawDebugActorMoveTrack
_G._UGC.DrawDebugActorMoveTrack = function(Actor, Color, Duration) end

---绘制Self到Target的连线和距离数值
---生效范围：客户端
---@param Self FVector @结构Vector={X=0,Y=0,Z=0}
---@param Target FVector @结构Vector={X=0,Y=0,Z=0}
---@param Color FLinearColor @缺省为红色; 结构Color={A=1,B=1,G=1,R=1}
---@param Duration float @缺省为0，即每帧调用一次，保持一帧时间
---@see UGCDebugSystem#DrawDebugDistance
_G._UGC.DrawDebugDistance = function(Self, Target, Color, Duration) end

---绘制准心瞄准物体名称
---生效范围：客户端
---@param Length float @生效距离，缺省为10000
---@param Duration float @缺省为0，即每帧调用一次，保持一帧时间
---@see UGCDebugSystem#DrawDebugTargetAimedAt
_G._UGC.DrawDebugTargetAimedAt = function(Length, Duration) end

---绘制射线与第一处命中标记
---生效范围：客户端
---@param Start FVector @结构Vector={X=0,Y=0,Z=0}
---@param End FVector @结构Vector={X=0,Y=0,Z=0}
---@param Color FLinearColor @缺省为红色; 结构Color={A=1,B=1,G=1,R=1}
---@param Duration float @缺省为0，即每帧调用一次，保持一帧时间
---@see UGCDebugSystem#DrawDebugLineTraceSingle
_G._UGC.DrawDebugLineTraceSingle = function(Start, End, Color, Duration) end

---绘制射线与全部命中标记
---生效范围：客户端
---@param Start FVector @结构Vector={X=0,Y=0,Z=0}
---@param End FVector @结构Vector={X=0,Y=0,Z=0}
---@param Color FLinearColor @缺省为红色; 结构Color={A=1,B=1,G=1,R=1}
---@param Duration float @缺省为0，即每帧调用一次，保持一帧时间
---@see UGCDebugSystem#DrawDebugLineTraceMulti
_G._UGC.DrawDebugLineTraceMulti = function(Start, End, Color, Duration) end

---绘制沿射线运动的球体轨迹与第一处命中标记
---生效范围：客户端
---@param Start FVector @结构Vector={X=0,Y=0,Z=0}
---@param End FVector @结构Vector={X=0,Y=0,Z=0}
---@param Radius float @球体半径
---@param Color FLinearColor @缺省为红色; 结构Color={A=1,B=1,G=1,R=1}
---@param Duration float @缺省为0，即每帧调用一次，保持一帧时间
---@see UGCDebugSystem#DrawDebugSphereTraceSingle
_G._UGC.DrawDebugSphereTraceSingle = function(Start, End, Radius, Color, Duration) end

---绘制沿射线运动的球体轨迹与全部命中标记
---生效范围：客户端
---@param Start FVector @结构Vector={X=0,Y=0,Z=0}
---@param End FVector @结构Vector={X=0,Y=0,Z=0}
---@param Radius float @球体半径
---@param Color FLinearColor @缺省为红色; 结构Color={A=1,B=1,G=1,R=1}
---@param Duration float @缺省为0，即每帧调用一次，保持一帧时间
---@see UGCDebugSystem#DrawDebugSphereTraceMulti
_G._UGC.DrawDebugSphereTraceMulti = function(Start, End, Radius, Color, Duration) end

---绘制沿射线运动的方盒轨迹与第一处命中标记
---生效范围：客户端
---@param Start FVector @结构Vector={X=0,Y=0,Z=0}
---@param End FVector @结构Vector={X=0,Y=0,Z=0}
---@param HalfSize FVector @结构Vector={X=0,Y=0,Z=0}
---@param Orientation FRotator @结构Rot={Pitch=0,Yaw=0,Roll=0}
---@param Duration float @缺省为0，即每帧调用一次，保持一帧时间
---@see UGCDebugSystem#DrawDebugBoxTraceSingle
_G._UGC.DrawDebugBoxTraceSingle = function(Start, End, HalfSize, Orientation, Duration) end

---绘制沿射线运动的方盒轨迹与全部命中标记
---生效范围：客户端
---@param Start FVector @结构Vector={X=0,Y=0,Z=0}
---@param End FVector @结构Vector={X=0,Y=0,Z=0}
---@param HalfSize FVector @结构Vector={X=0,Y=0,Z=0}
---@param Orientation FRotator @结构Rot={Pitch=0,Yaw=0,Roll=0}
---@param Duration float @缺省为0，即每帧调用一次，保持一帧时间
---@see UGCDebugSystem#DrawDebugBoxTraceMulti
_G._UGC.DrawDebugBoxTraceMulti = function(Start, End, HalfSize, Orientation, Duration) end

---绘制沿射线运动的胶囊轨迹与第一处命中标记
---生效范围：客户端
---@param Start FVector @结构Vector={X=0,Y=0,Z=0}
---@param End FVector @结构Vector={X=0,Y=0,Z=0}
---@param Radius float @胶囊截面圆半径
---@param HalfSize FVector @结构Vector={X=0,Y=0,Z=0}
---@param Duration float @缺省为0，即每帧调用一次，保持一帧时间
---@see UGCDebugSystem#DrawDebugCapsuleTraceSingle
_G._UGC.DrawDebugCapsuleTraceSingle = function(Start, End, Radius, HalfSize, Duration) end

---绘制沿射线运动的胶囊轨迹与全部命中标记
---生效范围：客户端
---@param Start FVector @结构Vector={X=0,Y=0,Z=0}
---@param End FVector @结构Vector={X=0,Y=0,Z=0}
---@param Radius float @胶囊截面圆半径
---@param HalfSize FVector @结构Vector={X=0,Y=0,Z=0}
---@param Duration float @缺省为0，即每帧调用一次，保持一帧时间
---@see UGCDebugSystem#DrawDebugCapsuleTraceMulti
_G._UGC.DrawDebugCapsuleTraceMulti = function(Start, End, Radius, HalfSize, Duration) end

---绘制碰撞盒
---生效范围：客户端
---@param Actor AActor @目标Actor
---@param Color FLinearColor @缺省为红色; 结构Color={A=1,B=1,G=1,R=1}
---@param Duration float @缺省为0，即每帧调用一次，保持一帧时间
---@see UGCDebugSystem#DrawDebugActorCollision
_G._UGC.DrawDebugActorCollision = function(Actor, Color, Duration) end

---绘制包围盒
---生效范围：客户端
---@param Actor AActor @目标Actor
---@param Color FLinearColor @缺省为红色; 结构Color={A=1,B=1,G=1,R=1}
---@param Duration float @缺省为0，即每帧调用一次，保持一帧时间
---@see UGCDebugSystem#DrawDebugActorBounds
_G._UGC.DrawDebugActorBounds = function(Actor, Color, Duration) end


--- UGCDelegateUtility.lua ---

---创建 Lua 委托（纯 Lua 实现）
---@return UGCLuaDelegate @Lua 委托
---@see UGCDelegateUtility#CreateLuaDelegate
_G._UGC.CreateLuaDelegate = function() end

---复制 Lua 委托
---@param Delegate UGCLuaDelegate @被复制的 Lua 委托
---@return UGCLuaDelegate @复制出来的新 Lua 委托
---@see UGCDelegateUtility#CopyLuaDelegate
_G._UGC.CopyLuaDelegate = function(Delegate) end

---创建虚幻兼容单播委托
---@param Outer UObject @Outer 对象（GC 相关）
---@return ULuaSingleDelegate @虚幻兼容单播委托
---@see UGCDelegateUtility#CreateUEDelegate
_G._UGC.CreateUEDelegate = function(Outer) end

---销毁虚幻兼容单播委托
---@param UEDelegate ULuaSingleDelegate @虚幻兼容单播委托
---@see UGCDelegateUtility#DestroyUEDelegate
_G._UGC.DestroyUEDelegate = function(UEDelegate) end


--- UGCDropSystem.lua ---

---根据掉落信息进行物品掉落
---根据权重掉落：每次掉落一个物品
---根据概率掉落：每次根据物品表的物品数量掉落物品
---生效范围：服务器&客户端
---@param DropID int32 @掉落ID
---@return table @掉落结果 {key-物品ID : value-物品数量}
---@see UGCDropSystem#DropItems
_G._UGC.DropItems = function(DropID) end

---根据掉落组信息进行物品掉落
---掉落组配置参考掉落表格配置（DropGroup Table）
---生效范围：服务器&客户端
---@param DropGroupID int32 @掉落组ID
---@return table @掉落结果 {key-物品ID : value-物品数量}
---@see UGCDropSystem#DropItemsByGroup
_G._UGC.DropItemsByGroup = function(DropGroupID) end


--- UGCFakePlayerSystem.lua ---

---生成假人玩家， GameMode 中 DataManager，AIProbe 数据中配置 AIController
---生效范围：服务器
---@param AIPlayerKey int @AIPlayerKey，建议使用 UGCFakePlayerSystem.GetRandomAIPlayerKey 生成
---@param TeamID int @队伍 ID
---@see UGCFakePlayerSystem#SpawnFakePlayer
_G._UGC.SpawnFakePlayer = function(AIPlayerKey, TeamID) end

---生成随机AIPlayerKey，用于UGCFakePlayerSystem.SpawnFakePlayer接口参数
---生效范围：服务器
---@return int @AIPlayerKey
---@see UGCFakePlayerSystem#GetRandomAIPlayerKey
_G._UGC.GetRandomAIPlayerKey = function() end

---销毁假人玩家
---生效范围：服务器
---@param AIPlayerKey int @AIPlayerKey
---@see UGCFakePlayerSystem#DestroyFakePlayer
_G._UGC.DestroyFakePlayer = function(AIPlayerKey) end


--- UGCGamePartSystem.lua ---

---获取指定GamePart的Config
---生效范围：服务器&客户端
---@param GamePartName string @GamePart名称
---@return UUGCGamePartConfig @指定GamePart的Config
---@see UGCGamePartSystem#GetGamePartConfig
_G._UGC.GetGamePartConfig = function(GamePartName) end

---获取指定GamePart的GlobalActor
---生效范围：服务器&客户端
---@param GamePartName string @GamePart名称
---@return AActor @指定GamePart的GlobalActor
---@see UGCGamePartSystem#GetGamePartGlobalActor
_G._UGC.GetGamePartGlobalActor = function(GamePartName) end

---获取指定GamePart的指定玩家的指定PlayerComponent
---@param GamePartName string @GamePart名称
---@param PC PlayerController @玩家控制器
---@param PlayerComponentName string @PlayerComponent名称
---@return UActorComponent @指定的PlayerComponent
---@see UGCGamePartSystem#GetGamePartPlayerComponent
_G._UGC.GetGamePartPlayerComponent = function(GamePartName, PC, PlayerComponentName) end

---获取指定GamePart是否已加载
---@param GamePartName string @GamePart名称
---@return bool @GamePart是否已加载
---@see UGCGamePartSystem#IsGamePartLoaded
_G._UGC.IsGamePartLoaded = function(GamePartName) end

---获取所有已加载的GamePart
---@return string[] @所有已加载的GamePart列表
---@see UGCGamePartSystem#GetAllLoadedGameParts
_G._UGC.GetAllLoadedGameParts = function() end


--- UGCGameplayTagSystem.lua ---

---返回 UGCGamePlayTag 的字符串
---@return string
---@see UGCGameplayTag#__tostring
_G._UGC.__tostring = function() end

---检查当前这个 UGCGameplayTag 是否合法
---@return boolean
---@see UGCGameplayTag#IsValid
_G._UGC.IsValid = function() end

---根据字符串获取FGameplayTag
---生效范围：服务器&客户端
---@param TagString string @Tag的字符串
---@return FGameplayTag @是否为合法的Tag
---@see UGCGameplayTagSystem#RequestGameplayTag
_G._UGC.RequestGameplayTag = function(TagString) end

---检查一个Tag是否合法
---生效范围：服务器&客户端
---@param Tag UGCGameplayTag|string|FGameplayTag @Tag
---@return bool @是否为合法的Tag
---@see UGCGameplayTagSystem#IsValidTag
_G._UGC.IsValidTag = function(Tag) end

---检查一个Tag是否是UGCGameplayTag
---生效范围：服务器&客户端
---@param Tag UGCGameplayTag @UGCGameplayTag的lua对象
---@return bool @是否为UGCGameplayTag
---@see UGCGameplayTagSystem#IsUGCGameplayTag
_G._UGC.IsUGCGameplayTag = function(Tag) end

---检查TagA是否与TagB匹配
---生效范围：服务器&客户端
---@param TagA UGCGameplayTag|string|FGameplayTag @Tag
---@param TagB UGCGameplayTag|string|FGameplayTag @Tag
---@param bExactMatch bool @是否精确匹配
---@return bool @是否匹配
---@see UGCGameplayTagSystem#MatchesTag
_G._UGC.MatchesTag = function(TagA, TagB, bExactMatch) end

---检查TagA是否与TagB相等
---生效范围：服务器&客户端
---@param TagA UGCGameplayTag|string|FGameplayTag @Tag
---@param TagB UGCGameplayTag|string|FGameplayTag @Tag
---@return bool @是否相等
---@see UGCGameplayTagSystem#EqualsTag
_G._UGC.EqualsTag = function(TagA, TagB) end

---创建一个空的FFGameplayTagContainer
---生效范围：服务器&客户端
---@return FGameplayTagContainer @空的FGameplayTagContainer
---@see UGCGameplayTagSystem#CreateGameplayTagContainer
_G._UGC.CreateGameplayTagContainer = function() end

---创建一个包含指定FGameplayTag的FGameplayTagContainer
---生效范围：服务器&客户端
---@param SingleTag UGCGameplayTag|string|FGameplayTag @传入FGameplayTagContainer中的FGameplayTag
---@return FGameplayTagContainer @包含传入FGameplayTag的GameplayTagContainer
---@see UGCGameplayTagSystem#CreateGameplayTagContainerFromTag
_G._UGC.CreateGameplayTagContainerFromTag = function(SingleTag) end

---创建一个包含一组FGameplayTag的FGameplayTagContainer
---生效范围：服务器&客户端
---@param GameplayTags FGameplayTag[] @传入FGameplayTagContainer中的FGameplayTags
---@return FGameplayTagContainer @包含传入FGameplayTags的GameplayTagContainer
---@see UGCGameplayTagSystem#CreateGameplayTagContainerFromArray
_G._UGC.CreateGameplayTagContainerFromArray = function(GameplayTags) end

---将单个FGameplayTag添加到传入的FGameplayTagContainer中
---生效范围：服务器&客户端
---@param TagContainer FGameplayTagContainer @要追加到的FGameplayTagContainer
---@param Tag FGameplayTag @要添加到FGameplayTagContainer中的FGameplayTag
---@see UGCGameplayTagSystem#AddGameplayTagToContainer
_G._UGC.AddGameplayTagToContainer = function(TagContainer, Tag) end

---从传入的FGameplayTagContainer中移除单个FGameplayTag，若找到并移除则返回 true ，否则返回 false
---生效范围：服务器&客户端
---@param TagContainer FGameplayTagContainer @要从中移除的FGameplayTagContainer
---@param Tag FGameplayTag @要从FGameplayTagContainer中移除的FGameplayTag
---@return bool @是否成功移除
---@see UGCGameplayTagSystem#RemoveGameplayTagFromContainer
_G._UGC.RemoveGameplayTagFromContainer = function(TagContainer, Tag) end

---检查FGameplayTagContainer是否包含特定的FGameplayTag
---生效范围：服务器&客户端
---@param TagContainer FGameplayTagContainer @要从中查找指定FGameplayTag的FGameplayTagContainer
---@param Tag FGameplayTag @要从FGameplayTagContainer中检查的FGameplayTag
---@param bExactMatch bool @是否精确匹配
---@return bool @是否包含Tag
---@see UGCGameplayTagSystem#HasTag
_G._UGC.HasTag = function(TagContainer, Tag, bExactMatch) end


--- UGCGameplayTaskSystem.lua ---

---通用通用异步任务：创建SpawnActor异步任务,在指定位置与朝向创建一个指定类型的Actor
---@param TaskOwner UObject @异步任务所有者test
---@param SpawnLocation FVector @生成的位置
---@param SpawnRotation FRotator @生成的朝向
---@param ClassToSpawn string | FSoftClassPath @生成的Actor类型
---@param CallbackOwner any @回调函数的self，可以为nil
---@param SuccessCallback fun(TaskInstance:UGCGameplayTaskInstance, SpawnedActor:AActor) @成功回调
---@param FailedCallback fun(TaskInstance:UGCGameplayTaskInstance, SpawnedActor:AActor) @失败回调
---@return UGCGameplayTaskInstance @异步任务实例
---@see UGCGameplayTaskSystem.General.SpawnActor#NewTask
_G._UGC.NewTask = function(TaskOwner, SpawnLocation, SpawnRotation, ClassToSpawn, CallbackOwner, SuccessCallback, FailedCallback) end

---玩家异步任务：创建AddCustomCameraData异步任务，能够设置相机的位置、Fov、SpringArm的长度等
---生效范围：客户端
---@param TaskOwner UObject @异步任务所有者
---@param Pawn PlayerPawn @相机所观察的Pawn
---@param FadeInSpeed float @相机到达目标参数的渐进速度
---@param Offset FVector @相机相对Pawn的偏移量，可以为nil
---@param AdditiveOffsetFov float @相机Fov的增量，可为nil
---@param SpringArmLengthAdditive float @SpringArm的增量，可为nil
---@param SpringArmRotation FRotator @SpringArm的旋转同时锁定SpringArm只能沿Roll轴旋转，可为nil
---@return UGCGameplayTaskInstance @异步任务实例
---@see UGCGameplayTaskSystem.Player.AddCustomCameraData#NewTask
_G._UGC.NewTask = function(TaskOwner, Pawn, FadeInSpeed, Offset, AdditiveOffsetFov, SpringArmLengthAdditive, SpringArmRotation) end

---玩家异步任务：创建SetEyeRotationMode异步任务，能够设置相机和角色旋转关联的方式
---生效范围：客户端
---@param TaskOwner UObject @异步任务所有者
---@param Pawn PlayerPawn @相机所观察的Pawn
---@param FreeCamera bool @自由相机，即相机不控制角色旋转
---@param LockSwitch bool @锁定视角切换按钮
---@param bSpringInhertRotation bool @SpringArm是否从父组件继承旋转
---@param AutoRevert bool @异步任务结束时是否自动还原
---@return UGCGameplayTaskInstance @异步任务实例
---@see UGCGameplayTaskSystem.Player.SetEyeRotationMode#NewTask
_G._UGC.NewTask = function(TaskOwner, Pawn, FreeCamera, LockSwitch, bSpringInhertRotation, AutoRevert) end

---玩家异步任务：创建RegisterDynamicState异步任务，能够为角色获取一组Tag标识的状态的互斥关系
---生效范围：服务器
---@param TaskOwner UObject @异步任务所有者
---@param Actor AActor @注册这组状态互斥的Actor，其需要拥有UPersistBaseComponent
---@param BlockTagContainer FGameplayTagContainer @TargetActor上阻碍这组Tag生效的Tag
---@param ActiveTagContainer FGameplayTagContainer @注册后给TargetActor加上的Tag
---@param InterruptTagContainer FGameplayTagContainer @注册后TargetActor将被打断的Tag
---@param DisableTagContainer FGameplayTagContainer @注册后TargetActor将被禁用的TagContainer
---@param CallbackOwner any @回调函数的self，可以为nil
---@param FailCallback fun() @注册失败回调
---@param InterruptedCallback fun() @被打断回调
---@return UGCGameplayTaskInstance @异步任务实例
---@see UGCGameplayTaskSystem.Player.RegisterDynamicState#NewTask
_G._UGC.NewTask = function(TaskOwner, Actor, BlockTagContainer, ActiveTagContainer, InterruptTagContainer, DisableTagContainer, CallbackOwner, FailCallback, InterruptedCallback) end

---通用异步任务：创建SelectLocationFromMap异步任务，能够从小地图上选择一个点并在回调中获得选点的坐标
---生效范围：客户端
---@param TaskOwner UObject @异步任务所有者
---@param ExpectedLocations FVector[] @小地图上需要显示的点
---@param MarkIcon string @标记可选点的图标
---@param SelectedIcon string @选中点的图标
---@param CallbackOwner any @回调函数的self，可以为nil
---@param ExpectedLocationSelectedCallback fun(ExpectedLocationIndex:int, NormalLocation:FVector2D) @目标位置选择回调
---@param NormalLocationSelectedCallback fun(ExpectedLocationIndex:int, NormalLocation:FVector2D) @非目标位置选择回调
---@param CanceledCallback fun() @取消选择回调
---@return UGCGameplayTaskInstance @异步任务实例
---@see UGCGameplayTaskSystem.General.SelectLocationFromMap#NewTask
_G._UGC.NewTask = function(TaskOwner, ExpectedLocations, MarkIcon, SelectedIcon, CallbackOwner, ExpectedLocationSelectedCallback, NormalLocationSelectedCallback, CanceledCallback) end

---玩家异步任务：创建SwitchWeapon异步任务，能够实现角色的武器切换
---生效范围：服务器
---@param TaskOwner UObject @异步任务所有者
---@param Pawn PlayerPawn @需要切换武器的Pawn
---@param WeaponSlot ESurviveWeaponPropSlot @需要切换到的武器槽位
---@param SwitchBackWhenFinish bool @是否在异步任务结束后切换回原来的武器
---@param UseAnimation bool @是否播放切换武器动画
---@param ForceFinishPreviousSwitch bool @是否强制完成上一次的切换武器
---@param IgnoreState bool @是否忽略状态互斥
---@return UGCGameplayTaskInstance @异步任务实例
---@see UGCGameplayTaskSystem.Player.SwitchWeapon#NewTask
_G._UGC.NewTask = function(TaskOwner, Pawn, WeaponSlot, SwitchBackWhenFinish, UseAnimation, ForceFinishPreviousSwitch, IgnoreState) end

---玩家异步任务：创建TeleportPawn异步任务，能够将角色传送到目标位置和黑屏预加载
---生效范围：服务器
---@param TaskOwner UObject @异步任务所有者
---@param Pawn PlayerPawn @需要传送的Pawn
---@param TargetLocation FVector @传送到的目标位置
---@param TargetRotation FRotator @传送后的目标朝向
---@param PreloadLevelRadius float @预加载区域半径
---@param PreloadLevelTime float @预加载时间
---@return UGCGameplayTaskInstance @异步任务实例
---@see UGCGameplayTaskSystem.PlayerPawn.TeleportPawn#NewTask
_G._UGC.NewTask = function(TaskOwner, Pawn, TargetLocation, TargetRotation, PreloadLevelRadius, PreloadLevelTime) end

---角色GameplayTask: 创建 Sprint 异步任务, 能够让Pawn进行冲刺，需要客户端和服务器同时调用才能生效
---生效范围：服务器&客户端
---@param TaskOwner UObject @Task所有者
---@param Pawn PlayerPawn @需要进行冲刺的Pawn
---@param SpeedCurve UCurveFloat @冲刺速度曲线
---@param LaunchDuration float @冲刺持续时间
---@param InitDirection FVector @初始冲刺方向
---@param GroundSprintMode EGroundSprintMode @冲刺模式
---@param TurnSpeed float @转向速度, 默认-1表示直接转向
---@param GravityEnable bool @是否启用重力，默认启用
---@param GravityScale float @重力缩放，默认1
---@param bIgnoreSame bool @是否忽略同阵营碰撞，默认false
---@param bIgnoreEnemy bool @是否忽略敌人碰撞，默认false
---@param bIgnoreNeutral bool @是否忽略中立碰撞，默认false
---@param DisableFallingTime float @冲刺过程中落地保护时间，默认10s
---@return UGCGameplayTaskInstance @UGCGameplayTask实例
---@see UGCGameplayTaskSystem.PlayerPawn.Sprint#NewTask
_G._UGC.NewTask = function(TaskOwner, Pawn, SpeedCurve, LaunchDuration, InitDirection, GroundSprintMode, TurnSpeed, GravityEnable, GravityScale, bIgnoreSame, bIgnoreEnemy, bIgnoreNeutral, DisableFallingTime) end

---角色GameplayTask: 创建换材质任务
---生效范围：客户端
---@param TaskOwner UObject @Task所有者
---@param Pawn ASTExtraBaseCharacter @需要进行换材质的Player
---@param Material UMaterialInterface @新材质对象
---@return UGCGameplayTaskInstance @UGCGameplayTask实例
---@see UGCGameplayTaskSystem.PlayerPawn.SetMaterial#NewTask
_G._UGC.NewTask = function(TaskOwner, Pawn, Material) end

---角色GameplayTask: 创建击退任务
---生效范围：DS
---@param TaskOwner UObject @Task所有者
---@param Pawn ACharacter @被击退的Pawn
---@param Direction FVector @被击退的方向
---@param HitBackEffectCfg FOnHurtEffect_HitBack @击退配置
---@return UGCGameplayTaskInstance @UGCGameplayTask实例
---@see UGCGameplayTaskSystem.PlayerPawn.HitBack#NewTask
_G._UGC.NewTask = function(TaskOwner, Pawn, Direction, HitBackEffectCfg) end

---武器异步任务：创建AttachToCharacterScoket异步任务
---生效范围：主端
---@param TaskOwner UObject @异步任务所有者
---@param Target Actor @需要AttachTo 的 Actor
---@param Pawn ASTExtraBaseCharacter @需要AttachTo 的 Pawn
---@param Selector EAvatarDamagePosition|FName @需要AttachTo 的部位
---@return UGCGameplayTaskInstance @异步任务实例
---@see UGCGameplayTaskSystem.PlayerPawn.AttachToCharacterScoket#NewTask
_G._UGC.NewTask = function(TaskOwner, Target, Pawn, Selector) end

---武器异步任务：创建AutoAim异步任务，启用角色的自动瞄准，准星将自动瞄准到最近的敌人胸口
---生效范围：主端
---@param TaskOwner UObject @异步任务所有者
---@param Pawn PlayerPawn @需要进行自动瞄准的Pawn
---@param InnerSpeed float @内圈基础速度
---@param InnerAdsorbMaxRange float @内圈最大吸附距离
---@param InnerAdsorbMinRange float @内圈最小吸附距离
---@param OuterSpeed float @外圈基础速度
---@param OuterAdsorbMaxRange float @外圈最大吸附距离
---@param OuterAdsorbMinRange float @外圈最小吸附距离
---@param AimNPC bool @是否瞄准NPC
---@return UGCGameplayTaskInstance @异步任务实例
---@see UGCGameplayTaskSystem.Weapon.AutoAim#NewTask
_G._UGC.NewTask = function(TaskOwner, Pawn, InnerSpeed, InnerAdsorbMaxRange, InnerAdsorbMinRange, OuterSpeed, OuterAdsorbMaxRange, OuterAdsorbMinRange, AimNPC) end

---武器异步任务：创建LaunchProjectile异步任务，创建一个抛体向指定方向发射
---生效范围：服务器
---@param TaskOwner UObject @异步任务所有者
---@param Instigator Actor @抛体伤害来源
---@param ProjectileClass UClass @所创建的抛体的类
---@param Location Vector @抛体发射的起始位置
---@param Rotation Rotator @抛体发射的初始旋转
---@param Scale Vector @抛体的初始缩放
---@param Speed float @抛体的初始速度
---@param GravityScale float @抛体的重力缩放
---@param Direction Vector @抛体的初始方向
---@param DamageValue float @抛体的伤害值
---@param DamageType ERestrictedDamageType @抛体的伤害类型
---@param CallbackOwner UObject @抛体的回调所属对象
---@param OnProjectileDestroyedCallBack function @抛体被销毁时的回调
---@return UGCGameplayTaskInstance @异步任务实例
---@see UGCGameplayTaskSystem.Weapon.LaunchProjectile#NewTask
_G._UGC.NewTask = function(TaskOwner, Instigator, ProjectileClass, Location, Rotation, Scale, Speed, GravityScale, Direction, DamageValue, DamageType, CallbackOwner, OnProjectileDestroyedCallBack) end


--- UGCGameSettingSystem.lua ---

---获取设备水平（0=低端机，1=中端机，2=高端机）
---生效范围：客户端
---@return int @设备水平级别
---@see UGCGameSettingSystem#GetDeviceLevel
_G._UGC.GetDeviceLevel = function() end

---获取渲染水平设置（画面品质）
---生效范围：客户端
---@return ERenderQuality @渲染水平枚举值
---@see UGCGameSettingSystem#GetRenderQualitySetting
_G._UGC.GetRenderQualitySetting = function() end

---获取渲染风格设置（画面风格）
---生效范围：客户端
---@return ERenderStyle @渲染风格枚举值
---@see UGCGameSettingSystem#GetRenderStyleSetting
_G._UGC.GetRenderStyleSetting = function() end

---是否开启软件遮挡剔除（默认开启）。2D 类游戏建议关闭，否则在手机上层次相近（接近重叠）的物体处，可能会出现（黑屏）闪烁
---生效范围：客户端
---@param bEnabled boolean @是否开启
---@see UGCGameSettingSystem#AllowSoftwareOcclusion
_G._UGC.AllowSoftwareOcclusion = function(bEnabled) end


--- UGCGameSystem.lua ---

---获取所有的 PlayerController，客户端仅能拿到自己的PlayerController
---生效范围：服务器&客户端
---@param NotIgnorePureSpectator boolean @是否包含非玩家观战者（全局观战）
---@return APlayerController[]
---@see UGCGameSystem#GetAllPlayerController
_G._UGC.GetAllPlayerController = function(NotIgnorePureSpectator) end

---获取所有的 PlayerPawn
---生效范围：服务器&客户端
---@return ASTExtraPlayerCharacter[]
---@see UGCGameSystem#GetAllPlayerPawn
_G._UGC.GetAllPlayerPawn = function() end

---获取所有的 PlayerState，客户端仅能拿到所有队友的PlayerState
---生效范围：服务器&客户端
---@param NotIgnorePureSpectator? boolean @是否包含非玩家观战者(全局观战)，客户端不生效
---@return ASTExtraPlayerState[]
---@see UGCGameSystem#GetAllPlayerState
_G._UGC.GetAllPlayerState = function(NotIgnorePureSpectator) end

---获取所有的 PlayerKey，包括敌人的，该接口通过Pawn获取敌人的PlayerKey，如果敌人没有Pawn，则获取的UID不全
---生效范围：服务器&客户端
---@param NotIgnorePureSpectator? boolean @是否包含非玩家观战者(全局观战)，客户端不生效
---@return int[] @PlayerKey列表
---@see UGCGameSystem#GetAllPlayerKey
_G._UGC.GetAllPlayerKey = function(NotIgnorePureSpectator) end

---获取所有的 UID，包括敌人的，该接口通过Pawn获取敌人的UID，如果敌人没有Pawn，则获取的UID不全
---生效范围：服务器&客户端
---@param NotIgnorePureSpectator boolean @是否包含非玩家观战者(全局观战)
---@return int[] @玩家UID列表
---@see UGCGameSystem#GetAllUID
_G._UGC.GetAllUID = function(NotIgnorePureSpectator) end

---通过PlayerController获取PlayerKey
---生效范围：服务器&客户端
---@param PlayerController ASTExtraPlayerController
---@return int @PlayerKey，无效时返回-1
---@see UGCGameSystem#GetPlayerKeyByPlayerController
_G._UGC.GetPlayerKeyByPlayerController = function(PlayerController) end

---通过PlayerPawn获取PlayerKey
---生效范围：服务器&客户端
---@param PlayerPawn ASTExtraPlayerCharacter
---@return int @PlayerKey，无效时返回-1
---@see UGCGameSystem#GetPlayerKeyByPlayerPawn
_G._UGC.GetPlayerKeyByPlayerPawn = function(PlayerPawn) end

---通过PlayerState获取PlayerKey
---生效范围：服务器&客户端
---@param PlayerState ASTExtraPlayerState
---@return int @PlayerKey，无效时返回-1
---@see UGCGameSystem#GetPlayerKeyByPlayerState
_G._UGC.GetPlayerKeyByPlayerState = function(PlayerState) end

---通过 UID 获取 PlayerKey，客户端也可以获取敌人的UID
---生效范围：服务器&客户端
---@param UID number
---@return int @PlayerKey，无效时返回-1
---@see UGCGameSystem#GetPlayerKeyByUID
_G._UGC.GetPlayerKeyByUID = function(UID) end

---根据 PlayerKey 获取 PlayerController
---生效范围：服务器&客户端
---@param PlayerKey int @玩家唯一 Key
---@return APlayerController @玩家 Controller
---@see UGCGameSystem#GetPlayerControllerByPlayerKey
_G._UGC.GetPlayerControllerByPlayerKey = function(PlayerKey) end

---通过UID获取PlayerController
---生效范围：服务器
---@param UID number @玩家UID
---@return ASTExtraPlayerController @玩家 Controller
---@see UGCGameSystem#GetPlayerControllerByUID
_G._UGC.GetPlayerControllerByUID = function(UID) end

---通过PlayerState获取PlayerController，客户端只能通过PlayerState获取当前客户端的PlayerController
---生效范围：服务器&客户端
---@param PlayerState ASTExtraPlayerState
---@return ASTExtraPlayerController @玩家 Controller
---@see UGCGameSystem#GetPlayerControllerByPlayerState
_G._UGC.GetPlayerControllerByPlayerState = function(PlayerState) end

---通过PlayerPawn获取PlayerController，客户端只能通过PlayerPawn获取当前客户端的PlayerController
---生效范围：服务器&客户端
---@param PlayerPawn ASTExtraPlayerCharacter
---@return ASTExtraPlayerController @玩家 Controller
---@see UGCGameSystem#GetPlayerControllerByPlayerPawn
_G._UGC.GetPlayerControllerByPlayerPawn = function(PlayerPawn) end

---根据 AIPlayerKey 获取 AIController
---生效范围：服务器
---@param AIPlayerKey int @假玩家唯一 Key
---@return AFakePlayerAIController @假玩家 AIController
---@see UGCGameSystem#GetAIControllerByPlayerKey
_G._UGC.GetAIControllerByPlayerKey = function(AIPlayerKey) end

---根据 PlayerKey 获取 PlayerPawn（不会获取到尸体）
---生效范围：服务器&客户端
---@param PlayerKey int @玩家唯一 Key
---@return PlayerPawn @玩家 Pawn
---@see UGCGameSystem#GetPlayerPawnByPlayerKey
_G._UGC.GetPlayerPawnByPlayerKey = function(PlayerKey) end

---通过UID获取PlayerPawn，客户端也可以获取敌人的Pawn
---生效范围：服务器&客户端
---@param UID int @玩家UID
---@return ASTExtraPlayerCharacter @玩家 Pawn
---@see UGCGameSystem#GetPlayerPawnByUID
_G._UGC.GetPlayerPawnByUID = function(UID) end

---通过PlayerState获取PlayerPawn
---生效范围：服务器&客户端
---@param PlayerState ASTExtraPlayerState
---@return ASTExtraPlayerCharacter @玩家 Pawn
---@see UGCGameSystem#GetPlayerPawnByPlayerState
_G._UGC.GetPlayerPawnByPlayerState = function(PlayerState) end

---通过PlayerController获取PlayerPawn
---生效范围：服务器&客户端
---@param PlayerController ASTExtraPlayerController
---@return ASTExtraPlayerCharacter @玩家 Pawn
---@see UGCGameSystem#GetPlayerPawnByPlayerController
_G._UGC.GetPlayerPawnByPlayerController = function(PlayerController) end

---根据 PlayerKey 获取 PlayerState，客户端只能拿到队友的PlayerState
---生效范围：服务器&客户端
---@param PlayerKey int @玩家唯一 Key
---@return APlayerState @玩家 PlayerState
---@see UGCGameSystem#GetPlayerStateByPlayerKey
_G._UGC.GetPlayerStateByPlayerKey = function(PlayerKey) end

---通过 PlayerPawn 获取 PlayerState，客户端仅能拿到所有队友的PlayerState
---生效范围：服务器&客户端
---@param PlayerPawn ASTExtraPlayerCharacter
---@return ASTExtraPlayerState @玩家 PlayerState
---@see UGCGameSystem#GetPlayerStateByPlayerPawn
_G._UGC.GetPlayerStateByPlayerPawn = function(PlayerPawn) end

---根据 UID 获取 PlayerState，客户端仅能拿到所有队友的PlayerState
---生效范围：服务器&客户端
---@param UID int @玩家 UID
---@return PlayerState @玩家 PlayerState
---@see UGCGameSystem#GetPlayerStateByUID
_G._UGC.GetPlayerStateByUID = function(UID) end

---根据 PlayerController 获取 PlayerState
---生效范围：服务器&客户端
---@param PlayerController ASTExtraPlayerController @玩家 Controller
---@return PlayerState @玩家 PlayerState
---@see UGCGameSystem#GetPlayerStateByPlayerController
_G._UGC.GetPlayerStateByPlayerController = function(PlayerController) end

---根据 PlayerController 获取 UID
---生效范围：服务器&客户端
---@param PlayerController ASTExtraPlayerController @玩家 Controller
---@return int @玩家 UID
---@see UGCGameSystem#GetUIDByPlayerController
_G._UGC.GetUIDByPlayerController = function(PlayerController) end

---根据 PlayerState 获取 UID
---生效范围：服务器&客户端
---@param PlayerState PlayerState @玩家 PlayerState
---@return int @玩家 UID
---@see UGCGameSystem#GetUIDByPlayerState
_G._UGC.GetUIDByPlayerState = function(PlayerState) end

---根据 PlayerPawn 获取 UID
---生效范围：服务器
---@param PlayerPawn ASTExtraPlayerCharacter @玩家 PlayerPawn
---@return int @玩家 UID
---@see UGCGameSystem#GetUIDByPlayerPawn
_G._UGC.GetUIDByPlayerPawn = function(PlayerPawn) end

---根据 PlayerKey 获取 UID，通过Pawn获取敌人的UID，如果敌人Pawn死亡则获取的结果不全
---生效范围：服务器&客户端
---@param PlayerKey int @玩家 PlayerKey
---@return string @玩家 UID
---@see UGCGameSystem#GetUIDByPlayerKey
_G._UGC.GetUIDByPlayerKey = function(PlayerKey) end

---创建 Object
---生效范围：服务器&客户端
---@param Outer UObject
---@param Class UClass
---@param Name string
---@return UObject @创建的对象
---@see UGCGameSystem#NewObject
_G._UGC.NewObject = function(Outer, Class, Name) end

---【废弃】请使用 UGCActorComponentUtility.SpawnActor
---创建 Actor
---生效范围：服务器&客户端
---@param WorldContextObject UObject @世界上下文对象
---@param ActorClass UClass @需要使用 UE.LoadClass 加载对应 Class 再作为参数传入
---@param Location Vector @可使用 Vector.New(x,y,z) 创建,结构 {X=x,Y=y,Z=z}
---@param Rotation Rotator @可使用 Rotator.New(Roll,Pitch,Yaw) 创建,结构 {Roll=Roll, Pitch=Pitch, Yaw=Yaw}
---@param Scale3D Vector @可使用 Vector.New(x,y,z) 创建,结构 {X=x,Y=y,Z=z}，不传缩放默认为 0，建议传 {X=1,Y=1,Z=1}
---@param Owner Actor @Actor 的拥有者
---@return Actor @创建的Actor
---@see UGCGameSystem#SpawnActor
_G._UGC.SpawnActor = function(WorldContextObject, ActorClass, Location, Rotation, Scale3D, Owner) end

---【废弃】请使用 UGCPlayerPawnSystem
---获取复活组件
---生效范围：服务器
---@return UPlayerRespawnComponent @复活组件
---@see UGCGameSystem#GetRespawnComponent
_G._UGC.GetRespawnComponent = function() end

---【废弃】请使用 UGCPlayerPawnSystem
---设置复活信息
---生效范围：服务器
---@param PlayerKey int @PlayerKey
---@param IsUseRespawnLocation bool @是否使用复活点 是：复活点复活 否：出生点复活
---@param RespawnLocation FTransform @复活点位置
---@see UGCGameSystem#SetPlayerRespawnInfo
_G._UGC.SetPlayerRespawnInfo = function(PlayerKey, IsUseRespawnLocation, RespawnLocation) end

---复活单个角色
---生效范围：服务器
---@param PlayerKey int32 @PlayerKey
---@see UGCGameSystem#RespawnPlayer
_G._UGC.RespawnPlayer = function(PlayerKey) end

---【废弃】请使用 UGCPlayerPawnSystem
---复活所有角色
---生效范围：服务器
---@see UGCGameSystem#RespawnAllPlayers
_G._UGC.RespawnAllPlayers = function() end

---获取玩家数量
---生效范围：服务器&客户端
---@param IsIgnoreAI bool @是否忽略 AI
---@return int @玩家数量
---@see UGCGameSystem#GetPlayerNum
_G._UGC.GetPlayerNum = function(IsIgnoreAI) end

---获取角色 Controller，包括 AI
---生效范围：服务器
---@param PlayerPawn APawn
---@return AController
---@see UGCGameSystem#GetControllerByPawn
_G._UGC.GetControllerByPawn = function(PlayerPawn) end

---造成爆炸类伤害，指定列表内 Actor 接受伤害
---生效范围：服务器
---@param BaseDamage float @伤害值（最大）
---@param MinimumDamage float @最小伤害
---@param Origin Vector @伤害中心
---@param DamageInnerRadius float @伤害内圈范围（受到最大伤害)
---@param DamageOuterRadius float @伤害外圈范围（伤害持续衰减）
---@param DamageFalloff float @内圈至外圈伤害衰减指数
---@param DamageTypeTags FGameplayTag[] @造成伤害的自定义类型列表
---@param GivenActors Actor[] @指定受伤害的 Actor 列表
---@param DamageCauser Actor @造成伤害的人/物体
---@param InstigatedByController Controller @煽动者的玩家控制器
---@param DamagePreventionChannel ECollisionChannel @伤害可见性阻挡通道
---@param ItemID int @造成伤害的物品 ID
---@return bool @是否造成伤害
---@see UGCGameSystem#ApplyRadialDamageWhiteList
_G._UGC.ApplyRadialDamageWhiteList = function(BaseDamage, MinimumDamage, Origin, DamageInnerRadius, DamageOuterRadius, DamageFalloff, DamageTypeTags, GivenActors, DamageCauser, InstigatedByController, DamagePreventionChannel, ItemID) end

---造成爆炸伤害
---生效范围：服务器
---@param BaseDamage float @伤害值（最大）
---@param MinimumDamage float @最小伤害
---@param Origin Vector @伤害中心
---@param DamageInnerRadius float @伤害内圈范围（受到最大伤害)
---@param DamageOuterRadius float @伤害外圈范围（伤害持续衰减）
---@param DamageFalloff float @内圈至外圈伤害衰减指数
---@param DamageTypeTags FGameplayTag[] @造成伤害的自定义类型列表
---@param IgnoreActors Actor[] @伤害忽略 Actor 列表
---@param DamageCauser Actor @造成伤害的人/物体
---@param InstigatedByController Controller @煽动者的玩家控制器
---@param DamagePreventionChannel ECollisionChannel @伤害可见性阻挡通道
---@param ItemID int @造成伤害的物品 ID
---@return bool @是否造成伤害
---@see UGCGameSystem#ApplyRadialDamage
_G._UGC.ApplyRadialDamage = function(BaseDamage, MinimumDamage, Origin, DamageInnerRadius, DamageOuterRadius, DamageFalloff, DamageTypeTags, IgnoreActors, DamageCauser, InstigatedByController, DamagePreventionChannel, ItemID) end

---造成点伤害
---生效范围：服务器
---@param DamagedActor Actor @伤害目标
---@param BaseDamage float @伤害值
---@param HitFromDirection Vector @伤害来源方向（如子弹射击方向）
---@param HitInfo FHitResult @命中信息
---@param EventInstigator Controller @事件煽动者的玩家控制器
---@param DamageCauser Actor @造成伤害的人/物体
---@param DamageTypeTags FGameplayTag[] @造成伤害的自定义类型列表
---@param ItemID int @造成伤害的物品 ID
---@return float @实际伤害
---@see UGCGameSystem#ApplyPointDamage
_G._UGC.ApplyPointDamage = function(DamagedActor, BaseDamage, HitFromDirection, HitInfo, EventInstigator, DamageCauser, DamageTypeTags, ItemID) end

---造成部位伤害
---生效范围：服务器
---@param DamagedActor Actor @伤害目标
---@param BaseDamage float @伤害值
---@param EventInstigator Controller @事件煽动者的玩家控制器
---@param DamageCauser Actor @造成伤害的人/物体
---@param AvatarDamagePosition EAvatarDamagePosition @造成伤害的部位
---@param DamageTypeTags FGameplayTag[] @造成伤害的自定义类型列表
---@return float @实际伤害
---@see UGCGameSystem#ApplyAvatarPositionDamage
_G._UGC.ApplyAvatarPositionDamage = function(DamagedActor, BaseDamage, EventInstigator, DamageCauser, AvatarDamagePosition, DamageTypeTags) end

---造成伤害
---生效范围：服务器
---@param DamagedActor Actor @伤害目标
---@param BaseDamage float @伤害值
---@param EventInstigator Controller @事件煽动者的玩家控制器
---@param DamageCauser Actor @造成伤害的人/物体
---@param DamageTypeTags FGameplayTag[] @造成伤害的自定义类型列表
---@return float @实际伤害
---@see UGCGameSystem#ApplyDamage
_G._UGC.ApplyDamage = function(DamagedActor, BaseDamage, EventInstigator, DamageCauser, DamageTypeTags) end

---【废弃】发送玩家结算（代表玩家已经完成了游戏，后台进行完成率统计，每个玩家正常结束游戏都需要发送）
---最新：现已废弃，调用无效果，可以无需再调用，会在玩家退出游戏和触发 UGC请求退出DS Action 时自动发送
---生效范围：服务器                 
---@param PlayerKey int @玩家 Key
---@return bool @是否发送成功。现在总是返回 true
---@see UGCGameSystem#SendPlayerSettlement
_G._UGC.SendPlayerSettlement = function(PlayerKey) end

---断开客户端连接。DS关闭后，需要同步关闭客户端对服务器的长链接检测，否则玩家客户端会弹出无法连接到服务器的报错信息。
---生效范围：客户端
---@see UGCGameSystem#DisconnectClient
_G._UGC.DisconnectClient = function() end

---开启补充玩家（需要先开启补充玩家，发送补充玩家申请才会有效）
---例：成局人数最小为 10 人，最大 20 人，匹配设置中设置 10 人，然后开启补充玩家，申请 10 人的补充名额
---生效范围：服务器                                                      
---@see UGCGameSystem#OpenPlayerJoin
_G._UGC.OpenPlayerJoin = function() end

---停止补充玩家（清空补充玩家申请记录）                            
---生效范围：服务器  
---@see UGCGameSystem#StopPlayerJoin
_G._UGC.StopPlayerJoin = function() end

---申请补充玩家（申请数量会累加,需先调用 UGCGameSystem.OpenPlayerJoin 开启补充玩家）
---例：成局人数最小为10人，最大20人，匹配设置中设置10人，然后开启补充玩家，申请10人的补充名额
---生效范围：服务器
---@param Count int @需要补充的玩家数量
---@param TeamID int @队伍ID
---@see UGCGameSystem#ApplyPlayerJoin
_G._UGC.ApplyPlayerJoin = function(Count, TeamID) end

---申请补充玩家（申请数量会累加,需先调用 UGCGameSystem.OpenPlayerJoin 开启补充玩家）
---例：成局人数最小为10人，最大20人，匹配设置中设置10人，然后开启补充玩家，申请10人的补充名额。但不会使得对局玩家的数量超过项目设置中 “小队玩家数量（TeamPlayers） * 队伍数量（NumberOfTeams）”设置的数量
---生效范围：服务器
---@param TeamPlayerCounts table<int, int> @需要补充的玩家数量，形式如同：TeamPlayerCounts = { [TeamID1] = PlayerCount1, [TeamID2] = PlayerCount2, ... }
---@see UGCGameSystem#ApplyPlayerJoinLimitCount
_G._UGC.ApplyPlayerJoinLimitCount = function(TeamPlayerCounts) end

---进入观战，默认观战任意队友
---可以通过 UGCGameSystem.ChangeAllowOBPlayerKeys 自定义可观战玩家列表
---生效范围：服务器
---@param PlayerController PlayerController @进入观战的玩家 Controller
---@return int32 @被观战的玩家的 PlayerKey
---@see UGCGameSystem#EnterSpectating
_G._UGC.EnterSpectating = function(PlayerController) end

---退出观战
---生效范围：服务器
---@param PlayerController PlayerController @退出观战的玩家 Controller
---@see UGCGameSystem#LeaveSpectating
_G._UGC.LeaveSpectating = function(PlayerController) end

---设置可被观战玩家列表
---生效范围：服务器
---@param PlayerController PlayerController @可被观战玩家列表的 Controller
---@param PlayerKeyList int32[] @可观战玩家列表数组
---@see UGCGameSystem#ChangeAllowOBPlayerKeys
_G._UGC.ChangeAllowOBPlayerKeys = function(PlayerController, PlayerKeyList) end

---让观战我的人切换别的观战目标
---生效范围：服务器
---@param PlayerController PlayerController @不再被观战的玩家 Controller
---@see UGCGameSystem#MyObserversChangeTarget
_G._UGC.MyObserversChangeTarget = function(PlayerController) end

---是否开启 GM，自定义 GM 逻辑和界面可接入此开关，正式服中此开关为 false
---生效范围：服务器&客户端
---@param PlayerController PlayerController @玩家 Controller
---@return bool @是否开启 GM
---@see UGCGameSystem#IsEnableGM
_G._UGC.IsEnableGM = function(PlayerController) end

---是否为服务端
---逻辑依赖 UGCGameSystem.GameState，在 GameState 初始化前的逻辑不建议调用此函数判断
---生效范围：服务器&客户端
---@return bool @是否为服务端
---@see UGCGameSystem#IsServer
_G._UGC.IsServer = function() end

---是否在 Debug（编辑器 Debug 调试）
---生效范围：服务器&客户端
---@return bool @是否为 Debug 环境
---@see UGCGameSystem#IsDebug
_G._UGC.IsDebug = function() end

---获取所有的 AIController
---生效范围：服务器
---@return AFakePlayerAIController[] @获取所有的 AIController,获取失败时将返回 nil
---@see UGCGameSystem#GetAllAIController
_G._UGC.GetAllAIController = function() end

---主动返回大厅（使用此接口返回大厅的玩家不会弹出重进战斗对话框）
---生效范围：客户端
---@see UGCGameSystem#ReturnToLobby
_G._UGC.ReturnToLobby = function() end

---改变当前观战目标（仅限观战中使用）
---例：被观战的玩家被淘汰后，需要使用此接口，切换至其他玩家进行观战
---生效范围：服务器
---@param PlayerController PlayerController @自己的 PlayerController
---@param PlayerKey int32 @观战目标玩家 PlayerKey
---@see UGCGameSystem#ChangeOBPlayer
_G._UGC.ChangeOBPlayer = function(PlayerController, PlayerKey) end

---向模式编辑器发送自定义事件
---根据自定义事件参数顺序传入,如 SendModeCustomEvent(EventName,param1,param2)
---生效范围：服务器
---@param EventName string @事件名
---@vararg any @vararg any @自定义事件参数
---@see UGCGameSystem#SendModeCustomEvent
_G._UGC.SendModeCustomEvent = function(EventName, ...) end

---获取当前服务器时间
---生效范围：服务器&客户端
---@return int @当前服务器时间（UTC）:单位秒
---@see UGCGameSystem#GetServerTimeSec
_G._UGC.GetServerTimeSec = function() end

---设置定时器
---生效范围：服务器&客户端
---@param Object UObject @对象
---@param CallbackFunction LuaFunction @Lua 回调函数
---@param Time Float @定时时长
---@param IsLooping bool @是否循环
---@return FTimerHandle, ULuaSingleDelegate @定时器句柄，定时器回调
---@see UGCGameSystem#SetTimer
_G._UGC.SetTimer = function(Object, CallbackFunction, Time, IsLooping) end

---移除定时器
---生效范围：服务器&客户端
---@param Object UObject @上下文对象
---@param TimerHandle ULuaSingleDelegate @定时器句柄，定时器回调
---@see UGCGameSystem#ClearTimer
_G._UGC.ClearTimer = function(Object, TimerHandle) end

---记录埋点日志
---value 中多个字段建议使用_（下划线）分割
---例: ItemName_NormalItem_Count_1
---生效范围：服务器
---@param Key string @日志索引
---@param Value string @日志内容
---@see UGCGameSystem#SendTLog
_G._UGC.SendTLog = function(Key, Value) end

---记录灰度埋点日志
---生效范围：服务器
---@param ID int @灰度 ID
---@param PlayerKey int @玩家 ID
---@see UGCGameSystem#SendGreyTLog
_G._UGC.SendGreyTLog = function(ID, PlayerKey) end

---发送直播日志
---生效范围：服务器
---@param LogType int32 @类型 1-赛事，2-人生
---@param Id int32 @事件ID(自定义)
---@param Value table @事件内容(自定义)
---@see UGCGameSystem#SendLiveStreamingTLog
_G._UGC.SendLiveStreamingTLog = function(LogType, Id, Value) end

---设置赛事信息
---生效范围：服务器
---@param PlayerKey int32 @玩家Key
---@param bEscaped bool @是否逃跑
---@param PersonRank int32 @个人排名
---@param TeamRank int32 @队伍排名
---@param MatchResult ETournamentMatchResult @胜利失败信息
---@see UGCGameSystem#SetTournamentInfo
_G._UGC.SetTournamentInfo = function(PlayerKey, bEscaped, PersonRank, TeamRank, MatchResult) end

---开启/关闭移动输入事件
---IsOverride 开启后需要在 PlayerController 重载 UGCMoveEvent(Vector2D) 事件
---生效范围：客户端
---@param PlayerController PlayerController @玩家控制器
---@param IsEnable bool @是否开启
---@param IsOverride bool @是否重载（原移动输入会被覆盖）
---@see UGCGameSystem#SetMoveInputEventEnable
_G._UGC.SetMoveInputEventEnable = function(PlayerController, IsEnable, IsOverride) end

---开启/关闭旋转输入事件
---IsOverride 开启后需要在 PlayerController 重载 UGCLookEvent(Vector2D) 事件
---生效范围：客户端
---@param PlayerController PlayerController @玩家控制器
---@param IsEnable bool @是否开启
---@param IsOverride bool @是否重载（原旋转输入会被覆盖）
---@see UGCGameSystem#SetLookInputEventEnable
_G._UGC.SetLookInputEventEnable = function(PlayerController, IsEnable, IsOverride) end

---在PlayerController对应的客户端震屏
---生效范围：服务器
---@param PlayerController ASTExtraPlayerController @震屏玩家的 PlayerController
---@param CameraShakeType EPESkillCameraShakeType @震屏类型(随机方向/X方向/Y方向)
---@param ShakeScale float @震屏强度
---@param Duration float @震屏时间(单位:秒，<=0 表示一直持续)
---@see UGCGameSystem#ClientPlayCameraShake
_G._UGC.ClientPlayCameraShake = function(PlayerController, CameraShakeType, ShakeScale, Duration) end

---在PlayerController对应的客户端停止某类型的震屏
---生效范围：服务器
---@param PlayerController ASTExtraPlayerController @震屏玩家的 PlayerController
---@param CameraShakeType EPESkillCameraShakeType @震屏类型(随机方向/X方向/Y方向)
---@see UGCGameSystem#ClientStopCameraShake
_G._UGC.ClientStopCameraShake = function(PlayerController, CameraShakeType) end

---根据表格路径获取表格内容
---TablePath支持以下格式(...表示相对Asset目录的路径, 如Data/Table)：
---.../TableName
---UGCGameSystem.GetUGCResourcesFullPath('Asset/.../TableName.TableName')
---/Game/.../TableName.TableName
---生效范围：服务器&客户端
---@param TablePath string @表格路径
---@return any @表格全部内容
---@see UGCGameSystem#GetTableData
_G._UGC.GetTableData = function(TablePath) end

---根据表格路径获取表格行数
---生效范围：服务器&客户端
---@param TablePath string @表格路径，支持格式见UGCGameSystem.GetTableData
---@return int @表格行数
---@see UGCGameSystem#GetTableCount
_G._UGC.GetTableCount = function(TablePath) end

---根据表格路径，以及key获取表格内容
---生效范围：服务器&客户端
---@param TablePath string @表格路径，支持格式见UGCGameSystem.GetTableData
---@param RowName int @key值 string型或者int型都可以
---@return any @表格某行内容
---@see UGCGameSystem#GetTableDataByRowName
_G._UGC.GetTableDataByRowName = function(TablePath, RowName) end

---获取指定DataTable的表格内容
---生效范围：服务器&客户端
---@param DataTable UDataTable @要读取的表格
---@return any @表格全部内容
---@see UGCGameSystem#GetDataTableData
_G._UGC.GetDataTableData = function(DataTable) end

---获取指定DataTable的指定行的表格内容
---生效范围：服务器&客户端
---@param DataTable UDataTable @要读取的表格
---@param RowName string @行名
---@return any @指定行的全部内容
---@see UGCGameSystem#GetDataTableDataByRowName
_G._UGC.GetDataTableDataByRowName = function(DataTable, RowName) end

---获取指定DataTable的行数
---生效范围：服务器&客户端
---@param DataTable UDataTable @要读取的表格
---@return int @行数
---@see UGCGameSystem#GetDataTableRowCount
_G._UGC.GetDataTableRowCount = function(DataTable) end

---异步根据表格路径获取表格内容
---生效范围：服务器&客户端
---@param TablePath string @表格路径，支持格式见UGCGameSystem.GetTableData
---@param CallBack function @lua普通函数或lambda函数, 加载完成的资源会作为参数传给CallBack函数 (注意带函数定义带冒号和不带的区别)
---@param CallBack_self UObject @这是为了兼容CallBack函数定义带冒号和不带冒号两种情况。如果带冒号(table:func()型,CallBack_self传入table);如果不带冒号,CallBack_self传入nil
---@see UGCGameSystem#AsyncGetTableData
_G._UGC.AsyncGetTableData = function(TablePath, CallBack, CallBack_self) end

---异步根据表格路径获取表格行数
---生效范围：服务器&客户端
---@param TablePath string @表格路径，支持格式见UGCGameSystem.GetTableData
---@param CallBack function @lua普通函数或lambda函数, 加载完成的资源会作为参数传给CallBack函数 (注意带函数定义带冒号和不带的区别)
---@param CallBack_self UObject @这是为了兼容CallBack函数定义带冒号和不带冒号两种情况。如果带冒号(table:func()型,CallBack_self传入table);如果不带冒号,CallBack_self传入nil
---@see UGCGameSystem#AsyncGetTableCount
_G._UGC.AsyncGetTableCount = function(TablePath, CallBack, CallBack_self) end

---异步根据表格路径获取表格内容
---生效范围：服务器&客户端
---@param TablePath string @表格路径，支持格式见UGCGameSystem.GetTableData
---@param RowName string @查询关键字
---@param CallBack function @lua普通函数或lambda函数, 加载完成的资源会作为参数传给CallBack函数 (注意带函数定义带冒号和不带的区别)
---@param CallBack_self UObject @这是为了兼容CallBack函数定义带冒号和不带冒号两种情况。如果带冒号(table:func()型,CallBack_self传入table);如果不带冒号,CallBack_self传入nil
---@see UGCGameSystem#AsyncGetTableDataByRowName
_G._UGC.AsyncGetTableDataByRowName = function(TablePath, RowName, CallBack, CallBack_self) end

---添加好友
---生效范围：客户端
---@param UID int32 @玩家 UID
---@see UGCGameSystem#AddFriend
_G._UGC.AddFriend = function(UID) end

---获取资源的完整加载路径
---仅自己工程下资源需要使用此函数获取路径，和平精英目录资源不需要使用此函数拼接路径
---例：自己工程资源
---local ClassPath = "Asset/MyBlueprint.MyBlueprint_C"
---UE.LoadClass(UGCGameSystem.GetUGCResourcesFullPath(ClassPath))
---例：和平精英目录资源
---local ClassPath = "/Game/Arts_PlayerBluePrints/Vehicle/VH_Buggy/BP_VH_Buggy.BP_VH_Buggy_C"
---UE.LoadClass(ClassPath)
---生效范围：服务器&客户端
---@param RelativePath string @工程资源路径
---@return string @完整资源路径
---@see UGCGameSystem#GetUGCResourcesFullPath
_G._UGC.GetUGCResourcesFullPath = function(RelativePath) end

---用于替代原生require，如果需要将功能发布至资源商店，需要使用此函数 require lua 文件
---例：require("Script.MyLua");
---生效范围：服务器&客户端
---@param RelativePath string @Lua 文件路径
---@return any @加载的 lua 文件
---@see UGCGameSystem#UGCRequire
_G._UGC.UGCRequire = function(RelativePath) end

---显示绿洲段位，徽章结算界面
---会自动显示段位变化以及新增徽章
---详细内容参考：https://developer.gp.qq.com/wikieditor/#/catalog/375
---生效范围：客户端
---@see UGCGameSystem#ShowUGCRankAndAchievementUI
_G._UGC.ShowUGCRankAndAchievementUI = function() end

---获取 DS 全局事件代理
---生效范围：服务器
---@return UObject @全局代理类
---@see UGCGameSystem#GetSTExtraGMDelegatesMgr
_G._UGC.GetSTExtraGMDelegatesMgr = function() end

---获取客户端当前的 PlayerController
---生效范围：客户端
---@return ASTExtraPlayerController @当前正在控制的玩家
---@see UGCGameSystem#GetLocalPlayerController
_G._UGC.GetLocalPlayerController = function() end

---获取客户端当前的 PlayerPawn
---生效范围：客户端
---@return PlayerPawn @当前的PlayerPawn
---@see UGCGameSystem#GetLocalPlayerPawn
_G._UGC.GetLocalPlayerPawn = function() end

---获取客户端当前的 PlayerState
---生效范围：客户端
---@return ASTExtraPlayerState @当前的PlayerState
---@see UGCGameSystem#GetLocalPlayerState
_G._UGC.GetLocalPlayerState = function() end

---获取客户端当前的 PlayerKey
---生效范围：客户端
---@return int @当前的PlayerKey
---@see UGCGameSystem#GetLocalPlayerKey
_G._UGC.GetLocalPlayerKey = function() end

---获取当前的 GameMode
---生效范围：服务器
---@return AUGCGameModeBase @当前的 GameMode
---@see UGCGameSystem#GetGameMode
_G._UGC.GetGameMode = function() end

---获取当前的 GameState
---生效范围：服务器&客户端
---@return AUGCGameStateBase @当前的 GameState
---@see UGCGameSystem#GetGameState
_G._UGC.GetGameState = function() end

---判断是否是房间模式
---生效范围：服务器
---@return boolean @true表示是房间模式，false表示不是房间模式
---@see UGCGameSystem#IsRoomMode
_G._UGC.IsRoomMode = function() end

---反挂机数据收集 在结算数据里上报 1.击杀数-Kill 2.伤害量-DamageAmount 3.移动距离-TravelDistance 4.达到存档数-ReachedArchives
---生效范围：服务器
---@param UID uint64 @上报玩家的UID
---@param DataKey string @上报数据的字段名字
---@param DataValue string @上报数据
---@see UGCGameSystem#CollectPlayerAntiAFKData
_G._UGC.CollectPlayerAntiAFKData = function(UID, DataKey, DataValue) end

---获取当前关卡
---生效范围：服务器
---@return ULevel @当前关卡
---@see UGCGameSystem#GetCurrentLevel
_G._UGC.GetCurrentLevel = function() end

---加载关卡
---生效范围：服务器
---@param LevelName string @关卡名字
---@param bMakeVisibleAfterLoad boolean @是否在加载完成后显示关卡
---@param bShouldBlockOnLoad boolean @是否延迟加载
---@param LatentInfo LatentInfo @延迟信息
---@see UGCGameSystem#LoadStreamLevel
_G._UGC.LoadStreamLevel = function(LevelName, bMakeVisibleAfterLoad, bShouldBlockOnLoad, LatentInfo) end

---卸载关卡
---生效范围：服务器
---@param LevelName string @关卡名字
---@param LatentInfo LatentInfo @延迟信息
---@see UGCGameSystem#UnloadStreamLevel
_G._UGC.UnloadStreamLevel = function(LevelName, LatentInfo) end

---强制刷新关卡流加载
---生效范围：服务器
---@see UGCGameSystem#FlushLevelStreaming
_G._UGC.FlushLevelStreaming = function() end

---创建弱对象指针
---生效范围：服务器 & 客户端
---@param InObject UObject @对象
---@return WeakObjectPtr @弱对象指针
---@see UGCGameSystem#MakeWeakObjectPtr
_G._UGC.MakeWeakObjectPtr = function(InObject) end

---从弱对象指针获取对象
---生效范围：服务器 & 客户端
---@param InWeakObjectPtr WeakObjectPtr @弱对象指针
---@return UObject @对象
---@see UGCGameSystem#GetObjectFromWeakObjectPtr
_G._UGC.GetObjectFromWeakObjectPtr = function(InWeakObjectPtr) end

---判断弱对象指针是否有效
---生效范围：服务器 & 客户端
---@param InWeakObjectPtr WeakObjectPtr @弱对象指针
---@return boolean @是否有效
---@see UGCGameSystem#IsWeakObjectPtrValid
_G._UGC.IsWeakObjectPtrValid = function(InWeakObjectPtr) end

---切换鼠标显示
---生效范围：客户端
---@see UGCGameSystem#SwitchMouseCursorShowState
_G._UGC.SwitchMouseCursorShowState = function() end

---获取鼠标显示状态
---生效范围：客户端
---@return boolean @是否显示鼠标
---@see UGCGameSystem#GetShowMouseCursor
_G._UGC.GetShowMouseCursor = function() end

---设置鼠标显示
---生效范围：客户端
---@param bShow boolean @是否显示鼠标
---@see UGCGameSystem#SetMouseCursorShowState
_G._UGC.SetMouseCursorShowState = function(bShow) end


--- UGCGenericCharacterSystem.lua ---

---强制杀死怪物
---生效范围：服务器
---@param GenericCharacter AUGCGenericCharacter @怪物
---@see UGCGenericCharacterSystem#KillGenericCharacter
_G._UGC.KillGenericCharacter = function(GenericCharacter) end

---小怪是否存活
---生效范围：服务器&客户端
---@param GenericCharacter AUGCGenericCharacter @怪物
---@return bool @小怪是否存活
---@see UGCGenericCharacterSystem#IsAlive
_G._UGC.IsAlive = function(GenericCharacter) end

---目标是否为小怪
---生效范围：服务器&客户端
---@param Target AActor @目标
---@return bool @是否为小怪
---@see UGCGenericCharacterSystem#IsGenericCharacter
_G._UGC.IsGenericCharacter = function(Target) end

---获取小怪血量
---生效范围：服务器&客户端
---@param GenericCharacter AUGCGenericCharacter @怪物
---@return number @血量
---@see UGCGenericCharacterSystem#GetHealth
_G._UGC.GetHealth = function(GenericCharacter) end

---获取小怪血量上限
---生效范围：服务器&客户端
---@param GenericCharacter AUGCGenericCharacter @怪物
---@return number @血量上限
---@see UGCGenericCharacterSystem#GetHealthMax
_G._UGC.GetHealthMax = function(GenericCharacter) end

---设置小怪血量
---生效范围：服务器
---@param GenericCharacter AUGCGenericCharacter @怪物
---@param Health float @血量
---@see UGCGenericCharacterSystem#SetHealth
_G._UGC.SetHealth = function(GenericCharacter, Health) end

---设置小怪血量上限
---生效范围：服务器
---@param GenericCharacter AUGCGenericCharacter @怪物
---@param HealthMax float @血量上限
---@see UGCGenericCharacterSystem#SetHealthMax
_G._UGC.SetHealthMax = function(GenericCharacter, HealthMax) end

---启动移动能力
---生效范围：服务器
---@param GenericCharacter AUGCGenericCharacter @怪物
---@see UGCGenericCharacterSystem#EnableMovement
_G._UGC.EnableMovement = function(GenericCharacter) end

---关闭移动能力
---生效范围：服务器
---@param GenericCharacter AUGCGenericCharacter @怪物
---@see UGCGenericCharacterSystem#DisableMovement
_G._UGC.DisableMovement = function(GenericCharacter) end

---设置避障组
---生效范围：服务器
---@param GenericCharacter AUGCGenericCharacter @怪物
---@param AvoidanceGroup EGenericAvoidanceGroup @避障组
---@see UGCGenericCharacterSystem#SetAvoidanceGroup
_G._UGC.SetAvoidanceGroup = function(GenericCharacter, AvoidanceGroup) end

---移动到目标位置(注意不要和行为树移动冲突)
---生效范围：服务器
---@param GenericCharacter AUGCGenericCharacter @怪物
---@param InDestination FVector @目的地
---@param InStopRadius float @停止距离
---@see UGCGenericCharacterSystem#MoveTo
_G._UGC.MoveTo = function(GenericCharacter, InDestination, InStopRadius) end

---停止移动(注意不要和行为树移动冲突)
---生效范围：服务器
---@param GenericCharacter AUGCGenericCharacter @怪物
---@see UGCGenericCharacterSystem#StopMove
_G._UGC.StopMove = function(GenericCharacter) end

---获取当前怪物动量
---生效范围：服务器/客户端
---@param GenericCharacter AUGCGenericCharacter @怪物
---@return FVector @当前动量
---@see UGCGenericCharacterSystem#GetCurrentVelocity
_G._UGC.GetCurrentVelocity = function(GenericCharacter) end

---设置最大移动速度
---生效范围：服务器
---@param GenericCharacter AUGCGenericCharacter @怪物
---@param InSpeed float @速度
---@param Resaon int @原因
---@see UGCGenericCharacterSystem#SetMaxSpeed
_G._UGC.SetMaxSpeed = function(GenericCharacter, InSpeed, Resaon) end

---获取最大移动速度
---生效范围：服务器
---@param GenericCharacter AUGCGenericCharacter @怪物
---@return float @最大移动速度
---@see UGCGenericCharacterSystem#GetMaxSpeed
_G._UGC.GetMaxSpeed = function(GenericCharacter) end

---获取默认最大移动速度
---生效范围：服务器
---@param GenericCharacter AUGCGenericCharacter @怪物
---@return float @默认最大移动速度
---@see UGCGenericCharacterSystem#GetDefaultMaxSpeed
_G._UGC.GetDefaultMaxSpeed = function(GenericCharacter) end

---获取当前仇恨目标
---生效范围：服务器
---@param GenericCharacter AUGCGenericCharacter @怪物
---@return AActor @当前仇恨对象
---@see UGCGenericCharacterSystem#GetTargetEnemy
_G._UGC.GetTargetEnemy = function(GenericCharacter) end

---运行指定行为树
---生效范围：服务器
---@param GenericCharacter AUGCGenericCharacter @怪物
---@param BehaviorTreePath string @行为树路径
---@see UGCGenericCharacterSystem#RunBehavior
_G._UGC.RunBehavior = function(GenericCharacter, BehaviorTreePath) end

---停止当前行为树
---生效范围：服务器
---@param GenericCharacter AUGCGenericCharacter @怪物
---@param Reason string @原因
---@see UGCGenericCharacterSystem#StopBehavior
_G._UGC.StopBehavior = function(GenericCharacter, Reason) end

---暂停当前行为树
---生效范围：服务器
---@param GenericCharacter AUGCGenericCharacter @怪物
---@param Reason string @原因
---@see UGCGenericCharacterSystem#PauseBehavior
_G._UGC.PauseBehavior = function(GenericCharacter, Reason) end

---继续当前行为树
---生效范围：服务器
---@param GenericCharacter AUGCGenericCharacter @怪物
---@param Reason string @原因
---@see UGCGenericCharacterSystem#ResumeBehavior
_G._UGC.ResumeBehavior = function(GenericCharacter, Reason) end

---播放蒙太奇动画
---生效范围：客户端
---@param GenericCharacter AUGCGenericCharacter @怪物
---@param AnimMontage UAnimMontage @蒙太奇动画
---@param InPlayRate float @播放速率
---@see UGCGenericCharacterSystem#PlayAnimMontage
_G._UGC.PlayAnimMontage = function(GenericCharacter, AnimMontage, InPlayRate) end

---通过Tag播放蒙太奇动画
---生效范围：客户端
---@param GenericCharacter AUGCGenericCharacter @怪物
---@param AnimGameplayTag FGameplayTag @蒙太奇动画Tag
---@param InPlayRate float @播放速率
---@see UGCGenericCharacterSystem#PlayAnimMontageByTag
_G._UGC.PlayAnimMontageByTag = function(GenericCharacter, AnimGameplayTag, InPlayRate) end

---覆盖指定Tag的动画资源
---生效范围：客户端
---@param GenericCharacter AUGCGenericCharacter @怪物
---@param Data FGenericCharacterAnimOverrideData @覆写数据
---@param BlendTime float @混合时间
---@see UGCGenericCharacterSystem#AddOverrideAnimAsset
_G._UGC.AddOverrideAnimAsset = function(GenericCharacter, Data, BlendTime) end

---移除覆盖指定Tag的动画资源
---生效范围：客户端
---@param GenericCharacter AUGCGenericCharacter @怪物
---@param Data FGenericCharacterAnimOverrideData @覆写数据
---@param BlendTime float @混合时间
---@see UGCGenericCharacterSystem#RemoveOverrideAnimAsset
_G._UGC.RemoveOverrideAnimAsset = function(GenericCharacter, Data, BlendTime) end

---是否启用LogicPart
---生效范围：服务器
---@param GenericCharacter AUGCGenericCharacter @怪物
---@param InLogicPartTag FGameplayTag @LogicPart Tag
---@return bool @是否启用
---@see UGCGenericCharacterSystem#IsEnableLogicPart
_G._UGC.IsEnableLogicPart = function(GenericCharacter, InLogicPartTag) end

---在目标位置刷一个怪
---生效范围：服务器
---@param WorldContextObject UObject @世界上下文对象
---@param GenericCharacterClass UClass @怪物的类
---@param Location FVector @刷怪的位置
---@param Rotation FRotator @刷出怪物的朝向
---@return AActor @刷出的怪物
---@see UGCGenericCharacterSystem#SpawnGenericCharacter
_G._UGC.SpawnGenericCharacter = function(WorldContextObject, GenericCharacterClass, Location, Rotation) end

---在目标位置根据怪物组表中的ID刷一个怪
---生效范围：服务器
---@param WorldContextObject UObject @世界上下文对象
---@param GroupID int32 @怪物组表中的ID
---@param Location FVector @刷怪的位置
---@param Rotation FRotator @刷出怪物的朝向
---@return AActor @刷出的怪物
---@see UGCGenericCharacterSystem#SpawnGenericCharacterByGroup
_G._UGC.SpawnGenericCharacterByGroup = function(WorldContextObject, GroupID, Location, Rotation) end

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
---@see UGCGenericCharacterSystem#RangeSpawnGenericCharacters
_G._UGC.RangeSpawnGenericCharacters = function(WorldContextObject, GenericCharacterClass, Location, Rotation, Range, HeightRange, Count) end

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
---@see UGCGenericCharacterSystem#RangeSpawnGenericCharactersByGroup
_G._UGC.RangeSpawnGenericCharactersByGroup = function(WorldContextObject, GroupID, Location, Rotation, Range, HeightRange, Count) end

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
---@see UGCGenericCharacterSystem#RangeSpawnGenericCharactersOnTime
_G._UGC.RangeSpawnGenericCharactersOnTime = function(WorldContextObject, GenericCharacterClass, Location, Rotation, Range, HeightRange, MinSpawnCountPerLoop, MaxSpawnCountPerLoop, LoopTimes, IntervalMinTime, IntervalMaxTime, FirstDelayTime, Callback, CallbackSelf) end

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
---@see UGCGenericCharacterSystem#RangeSpawnGenericCharactersByGroupOnTime
_G._UGC.RangeSpawnGenericCharactersByGroupOnTime = function(WorldContextObject, GroupID, Location, Rotation, Range, HeightRange, MinSpawnCountPerLoop, MaxSpawnCountPerLoop, LoopTimes, IntervalMinTime, IntervalMaxTime, FirstDelayTime, Callback, CallbackSelf) end

---获取角色骨骼里所有的PartTypeSocket
---生效范围：服务器&客户端
---@param Character ACharacter @角色
---@return UPartTypeSocket[] @PartTypeSocket列表
---@see UGCGenericCharacterSystem#GetPartTypeSockets
_G._UGC.GetPartTypeSockets = function(Character) end


--- UGCGenericMessageSystem.lua ---

---监听对象的广播信息
---生效范围：服务器&客户端
---@param ListenedObject UObject @被监听对象
---@param Message string @广播信息的索引，后续的广播和监听都通过索引进行操作
---@param Listener UObject @监听对象
---@param Callback function @监听对象监听到广播后调用的回调函数
---@return listenID @返回监听ID
---@see UGCGenericMessageSystem#ListenObjectMessage
_G._UGC.ListenObjectMessage = function(ListenedObject, Message, Listener, Callback) end

---广播自定义的对象消息
---生效范围：服务器&客户端
---@param ListenedObject UObject @被监听对象
---@param Message string @广播信息的索引，后续的广播和监听都通过索引进行操作
---@vararg any @vararg any @自定义事件参数
---@see UGCGenericMessageSystem#BroadcastUserDefinedObjectMessage
_G._UGC.BroadcastUserDefinedObjectMessage = function(ListenedObject, Message, ...) end

---监听全局的广播信息
---生效范围：服务器&客户端
---@param WorldContextObject UObject @世界上下文对象
---@param Message string @广播信息的索引，后续的广播和监听都通过索引进行操作
---@param Listener UObject @监听对象
---@param Callback function @监听对象监听到广播后调用的回调函数
---@return listenID @返回监听ID
---@see UGCGenericMessageSystem#ListenGlobalMessage
_G._UGC.ListenGlobalMessage = function(WorldContextObject, Message, Listener, Callback) end

---监听自定义的全局广播信息
---生效范围：服务器&客户端
---@param WorldContextObject UObject @世界上下文对象
---@param Message string @广播信息的索引，后续的广播和监听都通过索引进行操作
---@param Listener UObject @监听对象
---@param Callback function @监听对象监听到广播后调用的回调函数
---@return listenID @返回监听ID
---@see UGCGenericMessageSystem#ListenUserDefinedGlobalMessage
_G._UGC.ListenUserDefinedGlobalMessage = function(WorldContextObject, Message, Listener, Callback) end

---广播自定义的全局消息
---生效范围：服务器&客户端
---@param Message string @广播信息的索引，后续的广播和监听都通过索引进行操作
---@vararg any @vararg any @自定义事件参数
---@see UGCGenericMessageSystem#BroadcastUserDefinedGlobalMessage
_G._UGC.BroadcastUserDefinedGlobalMessage = function(Message, ...) end

---解除监听对象以及全局的广播信息
---生效范围：服务器&客户端
---@param Listener UObject|number @监听对象/监听ID
---@param Message string @广播信息的索引，后续的广播和监听都通过索引进行操作
---@see UGCGenericMessageSystem#UnListenMessage
_G._UGC.UnListenMessage = function(Listener, Message) end

---注册自定义消息
---生效范围：服务器&客户端
---@param Message string @广播信息的索引，后续的广播和监听都通过索引进行操作
---@return string @返回注册后的Message，与输入的Message相同
---@see UGCGenericMessageSystem#RegisterUserDefinedMessage
_G._UGC.RegisterUserDefinedMessage = function(Message) end


--- UGCGunSystem.lua ---

---开火
---生效范围：客户端
---@param Gun STExtraShootWeapon @枪械
---@see UGCGunSystem#StartFire
_G._UGC.StartFire = function(Gun) end

---停止开火
---生效范围：客户端
---@param Gun STExtraShootWeapon @枪械
---@see UGCGunSystem#StopFire
_G._UGC.StopFire = function(Gun) end

---启用/停用无限子弹（无需换弹）
---启用后，弹夹容量无限，一直开火也无需换弹
---生效范围：服务器
---@param Gun STExtraShootWeapon @枪械
---@param IsEnable bool @启用/停用
---@see UGCGunSystem#EnableInfiniteBullets
_G._UGC.EnableInfiniteBullets = function(Gun, IsEnable) end

---启用/停用弹夹无限子弹（需要换弹一次）
---启用后，子弹容量无限，开火会打空弹夹触发换弹
---生效范围：服务器
---@param Gun STExtraShootWeapon @枪械
---@param IsEnable bool @启用/停用
---@see UGCGunSystem#EnableClipInfiniteBullets
_G._UGC.EnableClipInfiniteBullets = function(Gun, IsEnable) end

---启用/停用无限子弹（无需换弹）并且强制换弹
---启用后，强制换弹弹夹容量无限，一直开火也无需换弹，避免弹夹内子弹为0时触发检查
---生效范围：服务器
---@param Gun STExtraShootWeapon @枪械
---@param IsEnable bool @启用/停用
---@see UGCGunSystem#ForceReloadAndEnableInfiniteBullets
_G._UGC.ForceReloadAndEnableInfiniteBullets = function(Gun, IsEnable) end

---设置弹夹容量
---生效范围：服务器
---@param Gun STExtraShootWeapon @枪械
---@param MaxBulletNumInOneClip int @弹夹容量
---@see UGCGunSystem#SetMaxBulletNumInOneClip
_G._UGC.SetMaxBulletNumInOneClip = function(Gun, MaxBulletNumInOneClip) end

---获取弹夹容量
---生效范围：服务器&客户端
---@param Gun STExtraShootWeapon @枪械
---@return int @弹夹容量
---@see UGCGunSystem#GetMaxBulletNumInOneClip
_G._UGC.GetMaxBulletNumInOneClip = function(Gun) end

---设置子弹飞行速度
---例：60000代表1秒飞行600米
---生效范围：服务器
---@param Gun STExtraShootWeapon @枪械
---@param BulletFireSpeed float @飞行速度
---@see UGCGunSystem#SetBulletFireSpeed
_G._UGC.SetBulletFireSpeed = function(Gun, BulletFireSpeed) end

---获取子弹飞行速度
---例：60000代表1秒飞行600米
---生效范围：服务器&客户端
---@param Gun STExtraShootWeapon @枪械
---@return float @当前飞行速度
---@see UGCGunSystem#GetBulletFireSpeed
_G._UGC.GetBulletFireSpeed = function(Gun) end

---设置射击间隔时间
---例：0.1代表0.1秒射击一次
---生效范围：服务器
---@param Gun STExtraShootWeapon @枪械
---@param ShootIntervalTime float @射击间隔时间
---@see UGCGunSystem#SetShootIntervalTime
_G._UGC.SetShootIntervalTime = function(Gun, ShootIntervalTime) end

---获取射击间隔时间
---例：0.1代表0.1秒射击一次
---生效范围：服务器&客户端
---@param Gun STExtraShootWeapon @枪械
---@return float @射击间隔时间
---@see UGCGunSystem#GetShootIntervalTime
_G._UGC.GetShootIntervalTime = function(Gun) end

---设置子弹射程
---例：60000射程为600米
---生效范围：服务器
---@param Gun STExtraShootWeapon @枪械
---@param BulletRange float @子弹射程
---@see UGCGunSystem#SetBulletRange
_G._UGC.SetBulletRange = function(Gun, BulletRange) end

---获取子弹射程
---例：60000射程为600米
---生效范围：服务器&客户端
---@param Gun STExtraShootWeapon @枪械
---@return float @子弹射程
---@see UGCGunSystem#GetBulletRange
_G._UGC.GetBulletRange = function(Gun) end

---设置子弹基础伤害
---生效范围：服务器
---@param Gun STExtraShootWeapon @枪械
---@param BulletBaseDamage float @基础伤害
---@see UGCGunSystem#SetBulletBaseDamage
_G._UGC.SetBulletBaseDamage = function(Gun, BulletBaseDamage) end

---获取子弹基础伤害
---生效范围：服务器&客户端
---@param Gun STExtraShootWeapon @枪械
---@return float @基础伤害
---@see UGCGunSystem#GetBulletBaseDamage
_G._UGC.GetBulletBaseDamage = function(Gun) end

---设置子弹最低伤害（子弹经过穿透，距离等衰减后）
---生效范围：服务器
---@param Gun STExtraShootWeapon @枪械
---@param BulletMinimumDamage float @最低伤害
---@see UGCGunSystem#SetBulletMinimumDamage
_G._UGC.SetBulletMinimumDamage = function(Gun, BulletMinimumDamage) end

---获取子弹最低伤害（子弹经过穿透，距离等衰减后）
---生效范围：服务器&客户端
---@param Gun STExtraShootWeapon @枪械
---@return float @最低伤害
---@see UGCGunSystem#GetBulletMinimumDamage
_G._UGC.GetBulletMinimumDamage = function(Gun) end

---设置子弹命中冲量
---冲量越大，击退击飞效果越大
---参考：破片手雷最大造成冲量为2500
---生效范围：服务器
---@param Gun STExtraShootWeapon @枪械
---@param BulletImpulse float @冲量
---@see UGCGunSystem#SetBulletImpulse
_G._UGC.SetBulletImpulse = function(Gun, BulletImpulse) end

---获取子弹命中冲量
---冲量越大，击退击飞效果越大
---参考：破片手雷最大造成冲量为2500
---生效范围：服务器&客户端
---@param Gun STExtraShootWeapon @枪械
---@return float @冲量
---@see UGCGunSystem#GetBulletImpulse
_G._UGC.GetBulletImpulse = function(Gun) end

---设置换弹时间
---生效范围：服务器
---@param Gun STExtraShootWeapon @枪械
---@param ReloadTime float @换弹时间
---@see UGCGunSystem#SetReloadTime
_G._UGC.SetReloadTime = function(Gun, ReloadTime) end

---获取换弹时间                 
---生效范围：服务器&客户端
---@param Gun STExtraShootWeapon @枪械
---@return float @换弹时间
---@see UGCGunSystem#GetReloadTime
_G._UGC.GetReloadTime = function(Gun) end

---设置战术换弹时间（弹夹子弹数不为0）
---生效范围：服务器
---@param Gun STExtraShootWeapon @枪械
---@param TacticalReloadTime float @换弹时间
---@see UGCGunSystem#SetTacticalReloadTime
_G._UGC.SetTacticalReloadTime = function(Gun, TacticalReloadTime) end

---获取战术换弹时间（弹夹子弹数不为0）
---生效范围：服务器&客户端
---@param Gun STExtraShootWeapon @枪械
---@return float @换弹时间
---@see UGCGunSystem#GetTacticalReloadTime
_G._UGC.GetTacticalReloadTime = function(Gun) end

---设置垂直后坐力倍率
---生效范围：服务器
---@param Gun STExtraShootWeapon @枪械
---@param VerticalRecoilScale float @倍率
---@see UGCGunSystem#SetVerticalRecoilSacle
_G._UGC.SetVerticalRecoilSacle = function(Gun, VerticalRecoilScale) end

---获取垂直后坐力倍率
---生效范围：服务器&客户端
---@param Gun STExtraShootWeapon @枪械
---@return float @倍率
---@see UGCGunSystem#GetVerticalRecoilSacle
_G._UGC.GetVerticalRecoilSacle = function(Gun) end

---设置水平后坐力倍率
---生效范围：服务器
---@param Gun STExtraShootWeapon @枪械
---@param HorizontalRecoilScale float @倍率
---@see UGCGunSystem#SetHorizontalRecoilSacle
_G._UGC.SetHorizontalRecoilSacle = function(Gun, HorizontalRecoilScale) end

---获取水平后坐力倍率
---生效范围：服务器&客户端
---@param Gun STExtraShootWeapon @枪械
---@return float @倍率
---@see UGCGunSystem#GetHorizontalRecoilSacle
_G._UGC.GetHorizontalRecoilSacle = function(Gun) end

---设置扩散值倍率
---生效范围：服务器
---@param Gun STExtraShootWeapon @枪械
---@param DeviationScale float @倍率
---@see UGCGunSystem#SetDeviationSacle
_G._UGC.SetDeviationSacle = function(Gun, DeviationScale) end

---获取扩散值倍率
---生效范围：服务器&客户端
---@param Gun STExtraShootWeapon @枪械
---@return float @倍率
---@see UGCGunSystem#GetDeviationSacle
_G._UGC.GetDeviationSacle = function(Gun) end

---玩家当前武器换弹
---生效范围：客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@see UGCGunSystem#Roload
_G._UGC.Roload = function(PlayerPawn) end

---玩家当前武器开镜/关镜
---生效范围：客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@param IsOpenScope bool @开镜/关镜
---@see UGCGunSystem#OpenScope
_G._UGC.OpenScope = function(PlayerPawn, IsOpenScope) end

---获取辅助瞄准是否启用	
---生效范围：客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return bool @启用/关闭
---@see UGCGunSystem#GetIsAutoAimEnabled
_G._UGC.GetIsAutoAimEnabled = function(PlayerPawn) end

---设置自动瞄准是否启用	
---生效范围：客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@param IsAutoAimEnabled bool @启用/关闭
---@see UGCGunSystem#SetIsAutoAimEnabled
_G._UGC.SetIsAutoAimEnabled = function(PlayerPawn, IsAutoAimEnabled) end

---武器添加指定配件
---生效范围：服务端
---@param Gun STExtraShootWeapon @枪械
---@param ItemDefineID ItemDefineID @物品DefineID
---@see UGCGunSystem#AddGunAttachment
_G._UGC.AddGunAttachment = function(Gun, ItemDefineID) end

---创建新配件并且直接添加到武器
---生效范围：服务端
---@param Gun STExtraShootWeapon @枪械
---@param ItemID int @物品ID
---@see UGCGunSystem#CreateAndAddGunAttachment
_G._UGC.CreateAndAddGunAttachment = function(Gun, ItemID) end

---卸载武器指定部位配件
---生效范围：服务端
---@param Gun STExtraShootWeapon @枪械
---@param SocketType WeaponAttachmentSocketType @配件槽位
---@see UGCGunSystem#RemoveGunAttachmentBySocketType
_G._UGC.RemoveGunAttachmentBySocketType = function(Gun, SocketType) end

---获取特定槽位的配件ItemDefineID
---生效范围：服务端
---@param Gun STExtraShootWeapon @枪械
---@param SocketType WeaponAttachmentSocketType @配件槽位
---@return ItemDefineID
---@see UGCGunSystem#GetWeaponAttachmentIDBySocketType
_G._UGC.GetWeaponAttachmentIDBySocketType = function(Gun, SocketType) end

---获取枪械可用的配件槽位
---生效范围：服务端
---@param Gun STExtraShootWeapon @枪械
---@return uint8[] @AttachmentSocketType 列表
---@see UGCGunSystem#GetAvailableWeaponAttachmentSocketTypeList
_G._UGC.GetAvailableWeaponAttachmentSocketTypeList = function(Gun) end

---获取武器可用配件(需要武器加载出来才能使用，不能在武器初始化时调用)
---生效范围：服务端
---@param Gun STExtraShootWeapon @枪械
---@return int32[] @AvailableWeaponAttachment 列表
---@see UGCGunSystem#GetAvailableWeaponAttachment
_G._UGC.GetAvailableWeaponAttachment = function(Gun) end

---卸载武器所有配件
---生效范围：服务端
---@param Gun STExtraShootWeapon @枪械
---@see UGCGunSystem#DisuseAllWeaponAttachmentsOnServer
_G._UGC.DisuseAllWeaponAttachmentsOnServer = function(Gun) end

---获取武器上的所有配件
---生效范围：服务端
---@param Gun STExtraShootWeapon @枪械
---@return ItemDefineID[] @AttachmentDefineID 列表
---@see UGCGunSystem#GetWeaponAllAttachmentIDList
_G._UGC.GetWeaponAllAttachmentIDList = function(Gun) end


--- UGCItemSystem.lua ---

---获取物品ItemType
---对应表格数据：和平精英\表格\物品表中ItemType列
---生效范围：服务器&客户端
---@param ItemID int @物品ID
---@return int @物品类型
---@see UGCItemSystem#GetItemType
_G._UGC.GetItemType = function(ItemID) end

---获取ItemSubType
---对应表格数据：和平精英\表格\物品表中ItemSubType列
---生效范围：服务器&客户端
---@param ItemID int @物品ID
---@return int @物品子类型
---@see UGCItemSystem#GetItemSubType
_G._UGC.GetItemSubType = function(ItemID) end

---获取道具数据
---生效范围：服务器&客户端
---@param ItemID int @物品ID
---@return FBattleItem_TabRes @物品数据
---@see UGCItemSystem#GetItemData
_G._UGC.GetItemData = function(ItemID) end

---是否为绿洲物品（物资编辑器中自定义物品）
---生效范围：服务器&客户端
---@param ItemID int @物品ID
---@return bool @是否为绿洲物品
---@see UGCItemSystem#IsUGCItem
_G._UGC.IsUGCItem = function(ItemID) end

---返回道具在背包中是否可以使用
---生效范围：服务器&客户端
---@param ItemID int @物品ID
---@return bool @是否可以使用
---@see UGCItemSystem#IsCanUseInBackpack
_G._UGC.IsCanUseInBackpack = function(ItemID) end

---通过ItemID获取Wrapper路径
---生效范围：服务器
---@param ItemID int @物品ID
---@return string @Wrapper路径
---@see UGCItemSystem#GetPickupWrapperClassPath
_G._UGC.GetPickupWrapperClassPath = function(ItemID) end

---将Wrapper设置贴在地面
---Wrapper.bDropedByPlayer为True时，贴地功能生效
---生效范围：服务器
---@param WrapperActor APickUpWrapperActor @可拾取物
---@return bool
---@see UGCItemSystem#SetWrapperToGround
_G._UGC.SetWrapperToGround = function(WrapperActor) end

---获取Wrapper关联的ItemID
---生效范围：服务器&客户端
---@param WrapperActor APickUpWrapperActor @可拾取物
---@return int @物品ID
---@see UGCItemSystem#GetWrapperItemID
_G._UGC.GetWrapperItemID = function(WrapperActor) end

---修改Wrpaaer中物品的数量
---生效范围：服务器
---@param WrapperActor APickUpWrapperActor @可拾取物
---@param Count int @修改后的数量
---@return bool
---@see UGCItemSystem#ModifyWraperItemCount
_G._UGC.ModifyWraperItemCount = function(WrapperActor, Count) end

---拾取Wrapper
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn
---@param WrapperActor APickUpWrapperActor @可拾取物
---@return bool
---@see UGCItemSystem#DoPickWrapper
_G._UGC.DoPickWrapper = function(PlayerPawn, WrapperActor) end

---Wrapper是否是由玩家丢弃生成
---生效范围：服务器&客户端
---@param WrapperActor APickUpWrapperActor @可拾取物
---@return bool
---@see UGCItemSystem#IsWrapperDropedByPlayer
_G._UGC.IsWrapperDropedByPlayer = function(WrapperActor) end

---设置Wrapper的可拾取范围
---生效范围：服务器
---@param WrapperActor APickUpWrapperActor @可拾取物
---@param Radius float @可拾取范围，单位厘米
---@return bool
---@see UGCItemSystem#SetWrapperPickUpRadius
_G._UGC.SetWrapperPickUpRadius = function(WrapperActor, Radius) end

---获取品质色的128*128纹理路径
---生效范围：服务器&客户端
---@param QualityRank int @品质等级
---@return string @品质纹理路径
---@see UGCItemSystem#GetQualityTexturePath
_G._UGC.GetQualityTexturePath = function(QualityRank) end

---获取品质色的128*256纹理路径
---生效范围：服务器&客户端
---@param QualityRank int @品质等级
---@return string @品质纹理路径string
---@see UGCItemSystem#GetBigQualityTexturePath
_G._UGC.GetBigQualityTexturePath = function(QualityRank) end

---获取品质色条纹理路径
---生效范围：服务器&客户端
---@param QualityRank int @品质等级
---@return string @品质纹理路径string
---@see UGCItemSystem#GetQualityBarTexturePath
_G._UGC.GetQualityBarTexturePath = function(QualityRank) end


--- UGCItemSystemV2.lua ---

---获取物品 ItemHandle 配置
---可以通过它取得所有物品中配置的数据（只读）
---生效范围：服务器&客户端
---@param ItemID int @物品 ID
---@return UBattleItemHandleBase @配置数据
---@see UGCItemSystemV2#GetConfigItemHandle
_G._UGC.GetConfigItemHandle = function(ItemID) end

---是否为绿洲物品（物资编辑器中自定义物品）
---生效范围：服务器&客户端
---@param ItemID int @物品 ID
---@return bool @是否为绿洲物品
---@see UGCItemSystemV2#IsUGCItemV2
_G._UGC.IsUGCItemV2 = function(ItemID) end

---是否持久化
---生效范围：服务器&客户端
---@param ItemID int @物品 ID
---@return bool @是否持久化
---@see UGCItemSystemV2#IsShouldPersist
_G._UGC.IsShouldPersist = function(ItemID) end

---是否为V2版本物编创建的物品
---生效范围：服务器&客户端
---@param ItemID int @物品 ID
---@return bool @是否为V2版本物编创建的物品
---@see UGCItemSystemV2#IsObjEditorItemV2
_G._UGC.IsObjEditorItemV2 = function(ItemID) end

---返回物品名称
---生效范围：服务器&客户端
---@param ItemID int @物品 ID
---@return string @物品名称
---@see UGCItemSystemV2#GetItemNameV2
_G._UGC.GetItemNameV2 = function(ItemID) end

---返回物品子类型SubType，(比如武器类别为1，M146子类型为101)
---生效范围：服务器&客户端
---@param ItemID int @物品 ID
---@return int @物品子类型
---@see UGCItemSystemV2#GetItemSubTypeV2
_G._UGC.GetItemSubTypeV2 = function(ItemID) end

---返回物品图标路径
---生效范围：服务器&客户端
---@param ItemID int @物品 ID
---@return FSoftObjectPath @物品图标路径
---@see UGCItemSystemV2#GetItemIconTextureV2
_G._UGC.GetItemIconTextureV2 = function(ItemID) end

---返回物品图标路径(带玩家皮肤)
---生效范围：服务器&客户端
---@param ItemID int @物品 ID
---@param PlayerController PlayerController @玩家 PlayerController
---@return FSoftObjectPath @物品图标路径
---@see UGCItemSystemV2#GetItemIconWithPlayerSkinV2
_G._UGC.GetItemIconWithPlayerSkinV2 = function(ItemID, PlayerController) end

---返回物品剪影图标路径
---生效范围：服务器&客户端
---@param ItemID int @物品 ID
---@return FSoftObjectPath @剪影图标路径
---@see UGCItemSystemV2#GetWhiteIconTextureV2
_G._UGC.GetWhiteIconTextureV2 = function(ItemID) end

---返回物品装备栏图标路径
---生效范围：服务器&客户端
---@param ItemID int @物品 ID
---@return FSoftObjectPath @装备栏图标路径
---@see UGCItemSystemV2#GetBigIconTextureV2
_G._UGC.GetBigIconTextureV2 = function(ItemID) end

---返回物品装备栏图标路径(带玩家皮肤)
---生效范围：服务器&客户端
---@param ItemID int @物品 ID
---@param PlayerController PlayerController @玩家 PlayerController
---@return FSoftObjectPath @装备栏图标路径
---@see UGCItemSystemV2#GetBigIconTextureWithPlayerSkinV2
_G._UGC.GetBigIconTextureWithPlayerSkinV2 = function(ItemID, PlayerController) end

---返回物品详情
---生效范围：服务器&客户端
---@param ItemID int @物品 ID
---@return string @物品详情
---@see UGCItemSystemV2#GetItemDetailV2
_G._UGC.GetItemDetailV2 = function(ItemID) end

---返回物品拾取描述
---生效范围：服务器&客户端
---@param ItemID int @物品 ID
---@return string @物品拾取描述
---@see UGCItemSystemV2#GetItemPickupDetailV2
_G._UGC.GetItemPickupDetailV2 = function(ItemID) end

---是否含有某个 Tag
---生效范围：服务器&客户端
---@param ItemID int @物品 ID
---@param Tag FName @物品 Tag
---@return bool @是否含有 Tag
---@see UGCItemSystemV2#ItemHasTagV2
_G._UGC.ItemHasTagV2 = function(ItemID, Tag) end

---返回物品所有 Tag
---生效范围：服务器&客户端
---@param ItemID int @物品 ID
---@return FName[] @物品所有 Tag
---@see UGCItemSystemV2#GetItemTagsV2
_G._UGC.GetItemTagsV2 = function(ItemID) end

---返回物品是否可丢弃
---生效范围：服务器&客户端
---@param ItemID int @物品 ID
---@return bool @物品是否可丢弃
---@see UGCItemSystemV2#ItemCanDropV2
_G._UGC.ItemCanDropV2 = function(ItemID) end

---返回物品是否可销毁
---生效范围：服务器&客户端
---@param ItemID int @物品 ID
---@return bool @物品是否可销毁
---@see UGCItemSystemV2#ItemCanRemoveV2
_G._UGC.ItemCanRemoveV2 = function(ItemID) end

---返回物品在背包中是否可以使用
---生效范围：服务器&客户端
---@param ItemID int @物品 ID
---@return bool @是否可以使用
---@see UGCItemSystemV2#IsCanUseV2
_G._UGC.IsCanUseV2 = function(ItemID) end

---返回物品最大堆叠数量
---生效范围：服务器&客户端
---@param ItemID int @物品 ID
---@return int @物品最大堆叠数量
---@see UGCItemSystemV2#GetItemMaxNumberOfStacksV2
_G._UGC.GetItemMaxNumberOfStacksV2 = function(ItemID) end

---返回物品品质
---生效范围：服务器&客户端
---@param ItemID int @物品 ID
---@return int @物品品质
---@see UGCItemSystemV2#GetItemQualityV2
_G._UGC.GetItemQualityV2 = function(ItemID) end

---返回物品自定义类型
---生效范围：服务器&客户端
---@param ItemID int @物品 ID
---@return string @物品自定义类型
---@see UGCItemSystemV2#GetItemCustomizedTypeV2
_G._UGC.GetItemCustomizedTypeV2 = function(ItemID) end

---获取物品自定义实例化数据
---生效范围：服务器&客户端
---@param ItemDefineID FItemDefineID @物品DefineID
---@return table @物品自定义实例化数据table
---@see UGCItemSystemV2#LoadItemCustomData
_G._UGC.LoadItemCustomData = function(ItemDefineID) end

---保存物品自定义实例化数据
---如果在设置了自定义数据后，需要完全清空数据，可以将 ItemCustomData 设为 nil
---生效范围：服务器
---@param ItemDefineID FItemDefineID @物品DefineID
---@param ItemCustomData table @物品自定义实例化数据table
---@return bool @保存成功or失败
---@see UGCItemSystemV2#SaveItemCustomData
_G._UGC.SaveItemCustomData = function(ItemDefineID, ItemCustomData) end

---通过物品ID创建一个全新的物品实例，并返回 DefineID
---生效范围：服务器
---@param ItemID int @物品 ID
---@return FItemDefineID @物品 DefineID
---@see UGCItemSystemV2#GetItemDefineID
_G._UGC.GetItemDefineID = function(ItemID) end

---设置物品通用 Reason
---用于操作物品时指定其中一些行为
---生效范围：服务器
---@param ItemDefineID FItemDefineID @物品 DefineID
---@param Reason int @Reason
---@see UGCItemSystemV2#SetItemCommonReason
_G._UGC.SetItemCommonReason = function(ItemDefineID, Reason) end

---获取物品通用 Reason
---用于操作物品时指定其中一些行为
---生效范围：服务器
---@param ItemDefineID FItemDefineID @物品 DefineID
---@return int @Reason
---@see UGCItemSystemV2#GetItemCommonReason
_G._UGC.GetItemCommonReason = function(ItemDefineID) end

---获取装备物品拥有的槽位列表
---生效范围：服务器&客户端
---@param ItemID int @物品ID
---@return FName[] @物品拥有的所有槽位
---@see UGCItemSystemV2#GetEquipTargetSlots
_G._UGC.GetEquipTargetSlots = function(ItemID) end

---获取槽位对应的展示名
---生效范围：服务器&客户端
---@param ItemID int @物品ID
---@param SlotName FName @槽位名
---@return FName @物品槽位的展示名称
---@see UGCItemSystemV2#GetDisplayNameBySlotName
_G._UGC.GetDisplayNameBySlotName = function(ItemID, SlotName) end

---获取物品附加在哪个物品上
---生效范围：服务器&客户端
---@param ItemDefineID ItemDefineID @物品 DefineID
---@return bool, ItemDefineID, FName @物品是否正附加在另一个物品上,物品附加的目标物品 DefineID,物品附加的目标物品槽位
---@see UGCItemSystemV2#GetAttachTargetItem
_G._UGC.GetAttachTargetItem = function(ItemDefineID) end

---获取附加在物品上的子物品
---生效范围：服务器&客户端
---@param AttachParentID ItemDefineID @父物品的 DefineID
---@param AttachSlot FName @父物品的槽位名
---@return ItemDefineID @附加在此槽位上的子物品 DefineID
---@see UGCItemSystemV2#GetAttachChildItem
_G._UGC.GetAttachChildItem = function(AttachParentID, AttachSlot) end

---获取所有附加在物品上的子物品
---生效范围：服务器&客户端
---@param AttachParentID ItemDefineID @父物品的 DefineID
---@return ItemDefineID[] @所有子物品 DefineID, 数组元素与父物品槽位一一对应，可能存在无效的 ItemDefineID
---@see UGCItemSystemV2#GetAttachChildrenItem
_G._UGC.GetAttachChildrenItem = function(AttachParentID) end

---获取子物品可以 Attach 到父物品的哪些 Slot(不考虑槽位启用状态)
---生效范围：服务器&客户端
---@param AttachParentID int @父物品的 ItemID
---@param AttachChildID int @子物品的 ItemID
---@return FName[] @所有可装备槽位 FName
---@see UGCItemSystemV2#GetAttachAllowSlots
_G._UGC.GetAttachAllowSlots = function(AttachParentID, AttachChildID) end

---获取子物品可以 Attach 到父物品`实例` 的哪些 Slot(考虑槽位启用状态)
---生效范围：服务器&客户端
---@param AttachParentDefineID ItemDefineID @父物品的 ItemID
---@param AttachChildID int @子物品的 ItemID
---@return FName[] @所有可装备槽位 FName
---@see UGCItemSystemV2#GetAttachAllowSlotsByDefineID
_G._UGC.GetAttachAllowSlotsByDefineID = function(Player, AttachParentDefineID, AttachChildID) end

---获取品质色的128*128纹理路径
---生效范围：服务器&客户端
---@param QualityRank int @品质等级
---@return string @品质纹理路径
---@see UGCItemSystemV2#GetQualityTexturePath
_G._UGC.GetQualityTexturePath = function(QualityRank) end

---返回物品背包简述
---生效范围：服务器&客户端
---@param ItemID int @物品 ID
---@return string @物品背包简写
---@see UGCItemSystemV2#GetBackpackSimpleNameV2
_G._UGC.GetBackpackSimpleNameV2 = function(ItemID) end

---获取品质色的128*256纹理路径
---生效范围：服务器&客户端
---@param QualityRank int @品质等级
---@return string @品质纹理路径string
---@see UGCItemSystemV2#GetBigQualityTexturePath
_G._UGC.GetBigQualityTexturePath = function(QualityRank) end

---获取品质色条纹理路径
---生效范围：服务器&客户端
---@param QualityRank int @品质等级
---@return string @品质纹理路径string
---@see UGCItemSystemV2#GetQualityBarTexturePath
_G._UGC.GetQualityBarTexturePath = function(QualityRank) end

---获取装备品质色条纹理路径
---生效范围：服务器&客户端
---@param QualityRank int @品质等级
---@return string @品质纹理路径string
---@see UGCItemSystemV2#GetEquipmentQualityTexturePath
_G._UGC.GetEquipmentQualityTexturePath = function(QualityRank) end

---获取武器配件槽位可用配件的物品ID
---生效范围：服务器&客户端
---@param ItemID int @武器的物品ID
---@param SlotName string @武器槽位名
---@return int[] @可用的配件物品ID
---@see UGCItemSystemV2#GetWeaponSlotAttachItemIDs
_G._UGC.GetWeaponSlotAttachItemIDs = function(ItemID, SlotName) end

---根据物品ID查询拾取物
---生效范围：服务器&客户端, 客户端仅查询本地生成的
---@param ItemID int @物品ID
---@return AUGCPickUpWrapperActor[] @拾取物列表
---@see UGCItemSystemV2#GetPickupWrapperListByItemID
_G._UGC.GetPickupWrapperListByItemID = function(ItemID) end

---根据自定义类型查询拾取物
---生效范围：服务器&客户端, 客户端仅查询本地生成的
---@param CustomType string @自定义类型
---@return AUGCPickUpWrapperActor[] @拾取物列表
---@see UGCItemSystemV2#GetPickupWrapperListByCustomType
_G._UGC.GetPickupWrapperListByCustomType = function(CustomType) end

---根据物品Tag查询拾取物
---生效范围：服务器&客户端, 客户端仅查询本地生成的
---@param ItemTag FName @物品Tag
---@return AUGCPickUpWrapperActor[] @拾取物列表
---@see UGCItemSystemV2#GetPickupWrapperListByItemTag
_G._UGC.GetPickupWrapperListByItemTag = function(ItemTag) end

---启用物品槽位
---生效范围：服务器
---@param DefineID FItemDefineID @物品DefineID
---@param SlotName FName @槽位名
---@see UGCItemSystemV2#SetEquipSlotEnable
_G._UGC.SetEquipSlotEnable = function(DefineID, SlotName) end

---获取物品槽位是否启用
---生效范围：服务器&客户端
---@param DefineID FItemDefineID @物品DefineID
---@param SlotName FName @槽位名
---@return bool @是否启用
---@see UGCItemSystemV2#GetEquipSlotEnable
_G._UGC.GetEquipSlotEnable = function(DefineID, SlotName) end


--- UGCLevelFlowSystem.lua ---

---启用关卡流程
---生效范围：服务器
---@param InMgrPath string @需要注册的 GameModeActorMgr 的路径
---@see UGCLevelFlowSystem#EnableLevelFlow
_G._UGC.EnableLevelFlow = function(InMgrPath) end

---当前关卡所有玩家直接跳转到下个关卡，需所有玩家都已达到通关条件
---生效范围：服务器
---@return bool @所有玩家跳转到下个关卡是否成功
---@see UGCLevelFlowSystem#GoToNextLevelForAllPlayers
_G._UGC.GoToNextLevelForAllPlayers = function() end

---单个玩家直接跳转到下个关卡，需当前玩家已达到通关条件，当前队伍其他玩家仍停留在当前关卡
---生效范围：服务器
---@param PlayerController ASTExtraPlayerController @玩家
---@return bool @当前玩家跳转到下个关卡是否成功
---@see UGCLevelFlowSystem#GoToNextLevelForOnePlayer
_G._UGC.GoToNextLevelForOnePlayer = function(PlayerController) end

---给指定队伍关卡加分
---生效范围：服务器
---@param TeamID int32 @队伍 ID
---@param Score int32 @加分的分数
---@see UGCLevelFlowSystem#LevelAddScore
_G._UGC.LevelAddScore = function(TeamID, Score) end

---队伍所在关卡立即结算
---生效范围：服务器
---@param TeamID int32 @结算的队伍
---@param IsFinish bool @是否通关
---@see UGCLevelFlowSystem#LevelSettle
_G._UGC.LevelSettle = function(TeamID, IsFinish) end

---获取当前玩家处于第几关
---生效范围：服务器&客户端
---@param PlayerController ASTExtraPlayerController @玩家
---@return int32 @当前玩家处于第几关
---@see UGCLevelFlowSystem#GetCurrentLevelStage
_G._UGC.GetCurrentLevelStage = function(PlayerController) end

---获取总关卡数，随机切换关卡暂时不支持获取总关卡数，需要自定义逻辑
---生效范围：服务器
---@return int @总关卡数
---@see UGCLevelFlowSystem#GetTotalLevelCount
_G._UGC.GetTotalLevelCount = function() end

---给指定队伍游戏加分
---生效范围：服务器
---@param TeamID int32 @队伍 ID
---@param Score int32 @加分的分数
---@see UGCLevelFlowSystem#GameAddScore
_G._UGC.GameAddScore = function(TeamID, Score) end

---游戏立即结算
---生效范围：服务器
---@param IsFinish bool @是否通关
---@see UGCLevelFlowSystem#GameSettle
_G._UGC.GameSettle = function(IsFinish) end

---获取关卡里的所有玩家
---生效范围：服务器
---@return APlayerController[] @玩家列表
---@see UGCLevelFlowSystem#GetAllPlayerControllerInCurrentLevel
_G._UGC.GetAllPlayerControllerInCurrentLevel = function() end

---获取当前副本
---生效范围：服务器
---@return UGCLevelActor @关卡Actor
---@see UGCLevelFlowSystem#GetCurrentLevelActor
_G._UGC.GetCurrentLevelActor = function() end


--- UGCMapMarkManagerSystem.lua ---

---添加一个自定义 Mark，需要自行管理位置（Widget 需继承自 MapUIMarkBaseWidget）
---必须先调用一次 UpdateMarkLocation，调用 GetMarkLocation 才有效（Rotation 同理）
---生效范围：服务器
---@param WidgetClassPath string @控件类路径，Widget 需继承自 MapUIMarkBaseWidget
---@param RangeType EMarkDispatchRange @标记同步范围
---@param RangeRad float @标记显示范围，超出范围不会显示标记（目标实际距离，单位：cm）
---@param OwnerPlayerState PlayerState @同步相关性 PlayerState，主要用于仅同步自身或者队友同步，非必传
---@return int32 @标记 ID
---@see UGCMapMarkManagerSystem#AddCustomMark
_G._UGC.AddCustomMark = function(WidgetClassPath, RangeType, RangeRad, OwnerPlayerState) end

---添加一个自定义 Mark，需要自行管理位置（Widget 需继承自 MapUIMarkBaseWidget）
---必须先调用一次 UpdateMarkLocation，调用 GetMarkLocation 才有效（Rotation 同理）
---生效范围：客户端
---@param WidgetClassPath string @控件类路径，Widget 需继承自 MapUIMarkBaseWidget
---@param RangeRad float @标记显示范围，超出范围不会显示标记（目标实际距离，单位：cm）
---@return int32 @标记 ID
---@see UGCMapMarkManagerSystem#AddLocalCustomMark
_G._UGC.AddLocalCustomMark = function(WidgetClassPath, RangeRad) end

---添加一个玩家 Mark，会根据玩家位置实时更新位置。（Widget 需继承自 UGCMapUIMarkDynamicWidget）
---生效范围：服务器
---@param WidgetClassPath string @控件类路径，Widget 需继承自 UGCMapUIMarkDynamicWidget
---@param RangeType EMarkDispatchRange @标记同步范围
---@param RangeRad float @标记显示范围，超出范围不会显示标记（目标实际距离，单位：cm）
---@param OwnerPlayerState PlayerState @标记目标 PlayerState
---@return int32 @标记 ID
---@see UGCMapMarkManagerSystem#AddPlayerMark
_G._UGC.AddPlayerMark = function(WidgetClassPath, RangeType, RangeRad, OwnerPlayerState) end

---添加一个玩家Mark，会根据玩家位置实时更新位置。（Widget 需继承自 UGCMapUIMarkDynamicWidget）
---生效范围：客户端
---@param WidgetClassPath string @控件类路径，Widget 需继承自 UGCMapUIMarkDynamicWidget
---@param OwnerPlayerState PlayerState @标记目标 PlayerState
---@param RangeRad float @标记显示范围，超出范围不会显示标记（目标实际距离，单位：cm）
---@return int @标记 ID
---@see UGCMapMarkManagerSystem#AddLocalPlayerMark
_G._UGC.AddLocalPlayerMark = function(WidgetClassPath, RangeRad, OwnerPlayerState) end

---移除一个标记，此接口的调用者同传入的 InstanceID 匹配。
---生效范围：服务器&客户端
---@param InstanceID int32 @标记 ID
---@see UGCMapMarkManagerSystem#RemoveMark
_G._UGC.RemoveMark = function(InstanceID) end

---更新标记位置，此接口的调用者同传入的 InstanceID 匹配。
---生效范围：服务器&客户端
---@param InstanceID int32 @标记 ID
---@param MarkLocation Vector @新 Location
---@param bNeedPrintLog boolean @是否输出日志
---@see UGCMapMarkManagerSystem#UpdateMarkLocation
_G._UGC.UpdateMarkLocation = function(InstanceID, MarkLocation, bNeedPrintLog) end

---更新标记旋转，此接口的调用者同传入的 InstanceID 匹配。
---生效范围：服务器&客户端
---@param InstanceID int32 @标记 ID
---@param NewRotation Rotator @新 Rotator 可使用 Rotator.New(Roll,Pitch,Yaw) 创建，结构 {Roll=Roll, Pitch=Pitch, Yaw=Yaw}
---@see UGCMapMarkManagerSystem#UpdateMarkRotation
_G._UGC.UpdateMarkRotation = function(InstanceID, NewRotation) end

---获取标记位置，此接口的调用者同传入的 InstanceID 匹配。
---生效范围：服务器&客户端
---@param InstanceID int32 @标记 ID
---@return Vector @标记点 Location
---@see UGCMapMarkManagerSystem#GetMarkLocation
_G._UGC.GetMarkLocation = function(InstanceID) end

---获取标记旋转，此接口的调用者同传入的 InstanceID 匹配。
---调用此接口来更新通过 UGCMapMarkManagerSystem.Add[Local]CustomMark 创建的小地图标记控件时，须确保该控件的 Rotate Widget to Angle 选项已勾选。
---生效范围：服务器&客户端
---@param InstanceID int32 @标记 ID
---@return Rotator @标记点 Rotator 可使用 Rotator.New(Roll,Pitch,Yaw) 创建,结构 {Roll=Roll, Pitch=Pitch, Yaw=Yaw}
---@see UGCMapMarkManagerSystem#GetMarkRotation
_G._UGC.GetMarkRotation = function(InstanceID) end

---获取标记 Owner，此接口的调用者同传入的 InstanceID 匹配。
---生效范围：服务器&客户端
---@param InstanceID int32 @标记 ID
---@return PlayerState @标记点对应的 PlayerState
---@see UGCMapMarkManagerSystem#GetMarkOwner
_G._UGC.GetMarkOwner = function(InstanceID) end

---在地图上画图
---生效范围：客户端
---@param WorldCorners FVector[] @世界坐标点，按顺序绘制，1个点画圆，2个点画直线，3个点或以上画多边形
---@param MarkColor FColor @图像颜色
---@param RadiusOrLineWidth float @半径或直线宽度
---@param bRecolorOrBlending bool @覆盖颜色或Alpha混合
---@param AddMarkFlag EAddMarkFlag @生效地图类型
---@see UGCMapMarkManagerSystem#MakeMapMarkGraph
_G._UGC.MakeMapMarkGraph = function(WorldCorners, MarkColor, RadiusOrLineWidth, bRecolorOrBlending, AddMarkFlag) end

---清除地图上的图案
---生效范围：客户端
---@param ClearMarkFlag EAddMarkFlag @生效地图类型
---@see UGCMapMarkManagerSystem#ClearMapMarkGraph
_G._UGC.ClearMapMarkGraph = function(ClearMarkFlag) end

---开关小地图上的指定类型音效图标
---生效范围：服务端&客户端
---@param InFlag EVoiceVisualizationFlag @指定音效类型
---@param bIsEnable bool @开关控制
---@see UGCMapMarkManagerSystem#SetVoiceVisualization
_G._UGC.SetVoiceVisualization = function(InFlag, bIsEnable) end

---获取小地图上指定类型音效图标的开关状态
---生效范围：服务端&客户端
---@param InFlag EVoiceVisualizationFlag @指定音效类型
---@return bool @是否开启
---@see UGCMapMarkManagerSystem#IsVoiceVisualizationFlagEnable
_G._UGC.IsVoiceVisualizationFlagEnable = function(InFlag) end


--- UGCMathUtility.lua ---

---返回A的正弦值(sin)，结果为弧度制
---@param A number @A
---@return number @sin(A)
---@see UGCMathUtility#Sin
_G._UGC.Sin = function(A) end

---返回A的反正弦值(arcsin)，结果为弧度制
---@param A number @A
---@return number @arcsin(A)
---@see UGCMathUtility#Asin
_G._UGC.Asin = function(A) end

---返回A的余弦值(cos)，结果为弧度制
---@param A number @A
---@return number @cos(A)
---@see UGCMathUtility#Cos
_G._UGC.Cos = function(A) end

---返回A的反余弦值(arccos)，结果为弧度制
---@param A number @A
---@return number @arccos(A)
---@see UGCMathUtility#Acos
_G._UGC.Acos = function(A) end

---返回A的正切值(tan)，结果为弧度制
---@param A number @A
---@return number @tan(A)
---@see UGCMathUtility#Tan
_G._UGC.Tan = function(A) end

---返回A的反正切值(arctan)，结果为弧度制
---@param A number @A
---@return number @arctan(A)
---@see UGCMathUtility#Atan
_G._UGC.Atan = function(A) end

---返回A的正弦值(sin)，结果为角度制
---@param A number @A
---@return number @sin(A)
---@see UGCMathUtility#DegSin
_G._UGC.DegSin = function(A) end

---返回A的反正弦值(arcsin)，结果为角度制
---@param A number @A
---@return number @arcsin(A)
---@see UGCMathUtility#DegAsin
_G._UGC.DegAsin = function(A) end

---返回A的余弦值(cos)，结果为角度制
---@param A number @A
---@return number @cos(A)
---@see UGCMathUtility#DegCos
_G._UGC.DegCos = function(A) end

---返回A的反余弦值(arccos)，结果为角度制
---@param A number @A
---@return number @arccos(A)
---@see UGCMathUtility#DegAcos
_G._UGC.DegAcos = function(A) end

---返回A的正切值(tan)，结果为角度制
---@param A number @A
---@return number @tan(A)
---@see UGCMathUtility#DegTan
_G._UGC.DegTan = function(A) end

---返回A的反正切值(arctan)，结果为角度制
---@param A number @A
---@return number @arctan(A)
---@see UGCMathUtility#DegAtan
_G._UGC.DegAtan = function(A) end

---返回A/B的反正切值(atan2)，结果为角度制
---@param A number @A
---@param B number @B
---@return number @arctan(A/B)
---@see UGCMathUtility#DegAtan2
_G._UGC.DegAtan2 = function(A, B) end

---返回一个介于0和1之间的随机浮点数
---@return number @随机浮点数
---@see UGCMathUtility#RandomFloat
_G._UGC.RandomFloat = function() end

---生成一个介于Min和Max之间的随机数
---@param InMin number @最小值
---@param InMax number @最大值
---@return number @随机数
---@see UGCMathUtility#RandomFloatInRange
_G._UGC.RandomFloatInRange = function(InMin, InMax) end

---根据Alpha在A和B之间线性插值（Alpha=0时返回A，Alpha=1时返回B））
---@param A number @A
---@param B number @B
---@param Alpha number @Alpha
---@return number @线性插值
---@see UGCMathUtility#Lerp
_G._UGC.Lerp = function(A, B, Alpha) end

---返回限制在A和B之间的值（包含A和B）
---@param InValue number @值
---@param InMin number @最小值
---@param InMax number @最大值
---@return number @限制后的值
---@see UGCMathUtility#FClamp
_G._UGC.FClamp = function(InValue, InMin, InMax) end

---将数值从一个输入范围映射到另一个输出范围（数值会被限制在输入范围内）。（例如：将0.5从0→1范围映射到0→50范围会得到25）
---@param InValue number @值
---@param InMinIn number @输入范围最小值
---@param InMaxIn number @输入范围最大值
---@param InMinOut number @输出范围最小值
---@param InMaxOut number @输出范围最大值
---@return number @映射后的值
---@see UGCMathUtility#MapRangeClamped
_G._UGC.MapRangeClamped = function(InValue, InMinIn, InMaxIn, InMinOut, InMaxOut) end

---返回A是否近似等于B（|A - B| < 误差容限）
---@param A number @A
---@param B number @B
---@param Tolerance number @误差容限
---@return boolean @是否近似等于
---@see UGCMathUtility#NearlyEqualFloat
_G._UGC.NearlyEqualFloat = function(A, B, Tolerance) end

---如果A不等于B则返回true
---@param A number @A
---@param B number @B
---@return boolean @是否不等于
---@see UGCMathUtility#NotEqualFloat
_G._UGC.NotEqualFloat = function(A, B) end

---返回当前计算机的本地日期和时间
---@return FDateTime @当前计算机的本地日期和时间
---@see UGCMathUtility#Now
_G._UGC.Now = function() end

---返回当前计算机的本地日期
---@return FDateTime @当前计算机的本地日期
---@see UGCMathUtility#Today
_G._UGC.Today = function() end

---返回当前计算机的UTC日期和时间
---@return FDateTime @当前计算机的UTC日期和时间
---@see UGCMathUtility#UtcNow
_G._UGC.UtcNow = function() end

---返回A的年分量值
---@param A FDateTime @A
---@return number @年分量值
---@see UGCMathUtility#GetYear
_G._UGC.GetYear = function(A) end

---返回A的月分量值
---@param A FDateTime @A
---@return number @月分量值
---@see UGCMathUtility#GetMonth
_G._UGC.GetMonth = function(A) end

---返回给定年份和月份的天数
---@param Year number @年份
---@param Month number @月份
---@return number @天数
---@see UGCMathUtility#DaysInMonth
_G._UGC.DaysInMonth = function(Year, Month) end

---向量加法
---@param A FVector @A
---@param B FVector @B
---@return FVector
---@see UGCMathUtility#AddVector
_G._UGC.AddVector = function(A, B) end

---返回二维向量A和二维向量B的和（A + B）
---@param A FVector2D @A
---@param B FVector2D @B
---@return FVector2D
---@see UGCMathUtility#AddVector2D
_G._UGC.AddVector2D = function(A, B) end

---向量减法
---@param A FVector @A
---@param B FVector @B
---@return FVector
---@see UGCMathUtility#SubtractVector
_G._UGC.SubtractVector = function(A, B) end

---返回二维向量A和二维向量B的差（A - B）
---@param A FVector2D @A
---@param B FVector2D @B
---@return FVector2D
---@see UGCMathUtility#SubtractVector2D
_G._UGC.SubtractVector2D = function(A, B) end

---将向量A按B缩放
---@param A FVector @A
---@param B number @B
---@return FVector
---@see UGCMathUtility#MultiplyVector
_G._UGC.MultiplyVector = function(A, B) end

---将二维向量A按B缩放
---@param A FVector2D @A
---@param B number @B
---@return FVector2D
---@see UGCMathUtility#MultiplyVector2D
_G._UGC.MultiplyVector2D = function(A, B) end

---返回向量的长度
---@param A FVector @A
---@return number
---@see UGCMathUtility#VSize
_G._UGC.VSize = function(A) end

---返回二维向量的长度
---@param A FVector2D @A
---@return number
---@see UGCMathUtility#VSize2D
_G._UGC.VSize2D = function(A) end

---返回向量的长度的平方
---@param A FVector @A
---@return number
---@see UGCMathUtility#VSizeSquared
_G._UGC.VSizeSquared = function(A) end

---返回二维向量的长度的平方
---@param A FVector2D @A
---@return number
---@see UGCMathUtility#VSizeSquared2D
_G._UGC.VSizeSquared2D = function(A) end

---判断向量A是否在允许误差范围内等于向量B
---@param A FVector @A
---@param B FVector @B
---@param Tolerance number @允许误差，默认为1.e-4f
---@return boolean
---@see UGCMathUtility#EqualVector
_G._UGC.EqualVector = function(A, B, Tolerance) end

---判断向量A是否在允许误差范围内不等于向量B
---@param A FVector @A
---@param B FVector @B
---@param Tolerance number @允许误差，默认为1.e-4f
---@return boolean
---@see UGCMathUtility#NotEqualVector
_G._UGC.NotEqualVector = function(A, B, Tolerance) end

---返回两个向量的点积
---@param A FVector @A
---@param B FVector @B
---@return number
---@see UGCMathUtility#DotVector
_G._UGC.DotVector = function(A, B) end

---返回两个向量的叉积
---@param A FVector @A
---@param B FVector @B
---@return FVector
---@see UGCMathUtility#CrossVector
_G._UGC.CrossVector = function(A, B) end

---返回两个二维向量的点积
---@param A FVector2D @A
---@param B FVector2D @B
---@return number
---@see UGCMathUtility#DotVector2D
_G._UGC.DotVector2D = function(A, B) end

---返回两个二维向量的叉积
---@param A FVector2D @A
---@param B FVector2D @B
---@return number
---@see UGCMathUtility#CrossVector2D
_G._UGC.CrossVector2D = function(A, B) end

---返回向量A经过 Rotator B 旋转后的结果
---@param A FVector @A
---@param B FRotator @B
---@return FVector @Vector
---@see UGCMathUtility#RotateVector
_G._UGC.RotateVector = function(A, B) end

---返回向量A绕Axis轴旋转AngleDeg角度后的结果
---@param A FVector @A
---@param AngleDeg number @AngleDeg
---@param Axis FVector @Axis
---@return FVector @Vector
---@see UGCMathUtility#RotateAngleAxis
_G._UGC.RotateAngleAxis = function(A, Axis, AngleDeg) end

---返回向量A的单位法向量
---@param A FVector @A
---@return FVector @Vector
---@see UGCMathUtility#Normal
_G._UGC.Normal = function(A) end

---返回二维向量A的单位法向量
---@param A FVector2D @A
---@return FVector2D @Vector
---@see UGCMathUtility#Normal2D
_G._UGC.Normal2D = function(A) end

---根据Alpha值在向量A和向量B之间线性插值（Alpha=0时返回100%A，Alpha=1时返回100%B）
---@param A FVector @A
---@param B FVector @B
---@param Alpha number @Alpha
---@return FVector @Vector
---@see UGCMathUtility#VLerp
_G._UGC.VLerp = function(A, B, Alpha) end

---返回一个长度为1的随机向量
---@return FVector @Vector
---@see UGCMathUtility#RandomUnitVector
_G._UGC.RandomUnitVector = function() end

---返回指定边界框内的随机点
---@param Origin FVector @Origin
---@param BoxExtent FVector @BoxExtent
---@return FVector @Point
---@see UGCMathUtility#RandomPointInBoundingBox
_G._UGC.RandomPointInBoundingBox = function(Origin, BoxExtent) end

---将向量V投影到目标向量Target上并返回投影向量，如果Target长度接近零，则返回零向量
---@param V FVector @V
---@param Target FVector @Target
---@return FVector @Vector
---@see UGCMathUtility#ProjectVectorOnToVector
_G._UGC.ProjectVectorOnToVector = function(V, Target) end

---根据当前值到目标值的插值进行平滑过渡，实现流畅的过度效果
---@param Current float @当前值
---@param Target float @目标值
---@param DeltaTime number @平滑时间
---@param InterpSpeed number @插值速度
---@return float @新的插值位置
---@see UGCMathUtility#FInterpTo
_G._UGC.FInterpTo = function(Current, Target, DeltaTime, InterpSpeed) end

---以恒定速率向目标值变换
---@param Current float @当前值
---@param Target float @目标值
---@param DeltaTime number @平滑时间
---@param InterpSpeed number @插值速度
---@return float @Location
---@see UGCMathUtility#FInterpConstantTo
_G._UGC.FInterpConstantTo = function(Current, Target, DeltaTime, InterpSpeed) end

---根据向量表示的当前位置与目标位置的距离平滑地接近目标位置，实现流畅的追踪效果
---@param Current FVector @当前位置
---@param Target FVector @目标位置
---@param DeltaTime number @平滑时间
---@param InterpSpeed number @插值速度
---@return FVector @新的插值位置
---@see UGCMathUtility#VInterpTo
_G._UGC.VInterpTo = function(Current, Target, DeltaTime, InterpSpeed) end

---以恒定速率向向量表示的目标位置移动
---@param Current FVector @当前位置
---@param Target FVector @目标位置
---@param DeltaTime number @平滑时间
---@param InterpSpeed number @插值速度
---@return FVector @Location
---@see UGCMathUtility#VInterpConstantTo
_G._UGC.VInterpConstantTo = function(Current, Target, DeltaTime, InterpSpeed) end

---根据二维向量表示的当前位置与目标位置的距离平滑地接近目标位置，实现流畅的追踪效果
---@param Current FVector2D @当前位置
---@param Target FVector2D @目标位置
---@param DeltaTime number @平滑时间
---@param InterpSpeed number @插值速度
---@return FVector2D @新的插值位置
---@see UGCMathUtility#Vector2DInterpTo
_G._UGC.Vector2DInterpTo = function(Current, Target, DeltaTime, InterpSpeed) end

---以恒定速率向二维向量表示的目标位置移动
---@param Current FVector2D @当前位置
---@param Target FVector2D @目标位置
---@param DeltaTime number @平滑时间
---@param InterpSpeed number @插值速度
---@return FVector2D @Location
---@see UGCMathUtility#Vector2DInterpConstantTo
_G._UGC.Vector2DInterpConstantTo = function(Current, Target, DeltaTime, InterpSpeed) end

---根据当前旋转角度平滑过渡到目标旋转角度，实现流畅的旋转效果
---@param Current FRotator @当前旋转角度
---@param Target FRotator @目标旋转角度
---@param DeltaTime number @平滑时间
---@param InterpSpeed number @插值速度
---@return FRotator @新的插值旋转角度
---@see UGCMathUtility#RInterpTo
_G._UGC.RInterpTo = function(Current, Target, DeltaTime, InterpSpeed) end

---以恒定速率向目标旋转角度旋转
---@param Current FRotator @当前旋转角度
---@param Target FRotator @目标旋转角度
---@param DeltaTime number @平滑时间
---@param InterpSpeed number @插值速度
---@return FRotator @Location
---@see UGCMathUtility#RInterpConstantTo
_G._UGC.RInterpConstantTo = function(Current, Target, DeltaTime, InterpSpeed) end

---查找线段上距离给定点最近的点
---@param Point FVector @需要计算最近点的目标点
---@param SegmentStart FVector @线段起点
---@param SegmentEnd FVector @线段终点
---@return FVector @线段上距离给定点最近的点
---@see UGCMathUtility#FindClosestPointOnSegment
_G._UGC.FindClosestPointOnSegment = function(Point, SegmentStart, SegmentEnd) end

---找到无限长直线上距离给定点最近的点
---@param Point FVector @需要计算最近点的目标点
---@param LineOrigin FVector @直线上的参考点
---@param LineDirection FVector @直线上的方向向量(无需归一化)
---@return FVector @Point
---@see UGCMathUtility#FindClosestPointOnLine
_G._UGC.FindClosestPointOnLine = function(Point, LineOrigin, LineDirection) end

---计算点到线段的最短距离
---@param Point FVector @需要计算最近点的目标点
---@param SegmentStart FVector @线段起点
---@param SegmentEnd FVector @线段终点
---@return number @点到线段的最短距离
---@see UGCMathUtility#GetPointDistanceToSegment
_G._UGC.GetPointDistanceToSegment = function(Point, SegmentStart, SegmentEnd) end

---计算点到无限长直线的最短距离
---@param Point FVector @需要计算距离的目标
---@param LineOrigin FVector @直线上的参考点
---@param LineDirection FVector @直线上的方向向量(无需归一化)
---@return number @点到直线上的最短距离
---@see UGCMathUtility#GetPointDistanceToLine
_G._UGC.GetPointDistanceToLine = function(Point, LineOrigin, LineDirection) end

---将向量投影到由法向量定义的平面上
---@param V FVector @需要投影的向量
---@param PlaneNormal FVector @法向量
---@return FVector @投影后的向量
---@see UGCMathUtility#ProjectVectorOnToPlane
_G._UGC.ProjectVectorOnToPlane = function(V, PlaneNormal) end

---向量取反
---@param V FVector @需要取反的向量
---@return FVector @取反后的向量
---@see UGCMathUtility#NegateVector
_G._UGC.NegateVector = function(V) end

---将向量长度限制在最小值和最大值之间
---@param V FVector @需要限制长度的向量
---@param Min number @最小长度
---@param Max number @最大长度
---@return FVector @限制长度后的向量
---@see UGCMathUtility#ClampVectorSize
_G._UGC.ClampVectorSize = function(V, Min, Max) end

---找出向量中(X, Y或Z)的最小分量
---@param V FVector @需要计算最小分量的向量
---@return number @最小分量
---@see UGCMathUtility#GetMinElement
_G._UGC.GetMinElement = function(V) end

---找出向量中(X, Y或Z)的最大分量
---@param V FVector @需要计算最大分量的向量
---@return number @最大分量
---@see UGCMathUtility#GetMaxElement
_G._UGC.GetMaxElement = function(V) end

---计算从一个位置指向另一个位置的单位方向向量
---@param From FVector @起点
---@param To FVector @终点
---@return FVector @单位方向向量
---@see UGCMathUtility#GetDirectionUnitVector
_G._UGC.GetDirectionUnitVector = function(From, To) end

---如果A和B相等则返回true (A == B)
---@param A FName @A
---@param B FName @B
---@return boolean @true or false
---@see UGCMathUtility#EqualName
_G._UGC.EqualName = function(A, B) end

---如果A和B不相等则返回true (A ~= B)
---@param A FName @A
---@param B FName @B
---@return boolean @true or false
---@see UGCMathUtility#NotEqualName
_G._UGC.NotEqualName = function(A, B) end

---通过最小点和最大点创建一个FBox，并将IsValid设为true
---@param Min FVector @最小点
---@param Max FVector @最大点
---@return FBox @FBox
---@see UGCMathUtility#MakeBox
_G._UGC.MakeBox = function(Min, Max) end

---通过最小点和最大点创建一个FBox2D，并将IsValid设为true
---@param Min FVector2D @最小点
---@param Max FVector2D @最大点
---@return FBox2D @FBox2D
---@see UGCMathUtility#MakeBox2D
_G._UGC.MakeBox2D = function(Min, Max) end

---创建一个向量 {X, Y, Z}
---@param X number @X
---@param Y number @Y
---@param Z number @Z
---@return FVector @向量
---@see UGCMathUtility#MakeVector
_G._UGC.MakeVector = function(X, Y, Z) end

---将向量分解为X、Y和Z分量
---@param V FVector @向量
---@return number, number, number @X,Y,Z
---@see UGCMathUtility#BreakVector
_G._UGC.BreakVector = function(V) end

---创建一个二维向量 {X, Y}
---@param X number @X
---@param Y number @Y
---@return FVector2D @向量
---@see UGCMathUtility#MakeVector2D
_G._UGC.MakeVector2D = function(X, Y) end

---将二维向量分解为X和Y分量
---@param V FVector2D @向量
---@return number, number @X,Y
---@see UGCMathUtility#BreakVector2D
_G._UGC.BreakVector2D = function(V) end

---按给定旋转角度旋转世界前向向量
---@param InRot FRotator @旋转角度
---@return FVector @矩阵
---@see UGCMathUtility#GetForwardVector
_G._UGC.GetForwardVector = function(InRot) end

---按给定旋转角度旋转世界右向量
---@param InRot FRotator @旋转角度
---@return FVector @矩阵
---@see UGCMathUtility#GetRightVector
_G._UGC.GetRightVector = function(InRot) end

---按给定旋转角度旋转世界上向量
---@param InRot FRotator @旋转角度
---@return FVector @矩阵
---@see UGCMathUtility#GetUpVector
_G._UGC.GetUpVector = function(InRot) end

---将向量分解为Yaw(偏航角)和Pitch(俯仰角)旋转值(角度制，不限制范围)
---@param V FVector @向量
---@return number, number @Yaw,Pitch
---@see UGCMathUtility#GetYawPitchFromVector
_G._UGC.GetYawPitchFromVector = function(V) end

---使用以度数为单位提供的旋转值创建旋转器{Roll, Pitch, Yaw}
---@param Roll number @Roll
---@param Pitch number @Pitch
---@param Yaw number @Yaw
---@return FRotator @矩阵
---@see UGCMathUtility#MakeRotator
_G._UGC.MakeRotator = function(Roll, Pitch, Yaw) end

---查找一个物体在起始位置指向目标位置所需的旋转角度
---@param Start FVector @起始位置
---@param Target FVector @目标位置
---@return FRotator @矩阵
---@see UGCMathUtility#FindLookAtRotation
_G._UGC.FindLookAtRotation = function(Start, Target) end

---仅使用X轴构建Rotator。Y和Z轴未指定但将保持正交归一。X轴无需归一化
---@param XAxis FVector @X轴
---@return FRotator @矩阵
---@see UGCMathUtility#MakeRotFromX
_G._UGC.MakeRotFromX = function(XAxis) end

---仅使用Y轴构建Rotator。X和Z轴未指定但将保持正交归一。Y轴无需归一化
---@param YAxis FVector @Y轴
---@return FRotator @矩阵
---@see UGCMathUtility#MakeRotFromY
_G._UGC.MakeRotFromY = function(YAxis) end

---仅使用Z轴构建Rotator。X和Y轴未指定但将保持正交归一。Z轴无需归一化
---@param ZAxis FVector @Z轴
---@return FRotator @矩阵
---@see UGCMathUtility#MakeRotFromZ
_G._UGC.MakeRotFromZ = function(ZAxis) end

---使用给定的X和Y轴构建矩阵。X轴保持不变，Y轴会微调以确保正交性。Z轴将被计算得出。输入向量无需归一化
---@param XAxis FVector @X轴
---@param YAxis FVector @Y轴
---@return FRotator @矩阵
---@see UGCMathUtility#MakeRotFromXY
_G._UGC.MakeRotFromXY = function(XAxis, YAxis) end

---使用给定的X和Z轴构建矩阵。X轴保持不变，Z轴会微调以确保正交性。Y轴将被计算得出。输入向量无需归一化
---@param XAxis FVector @X轴
---@param ZAxis FVector @Z轴
---@return FRotator @矩阵
---@see UGCMathUtility#MakeRotFromXZ
_G._UGC.MakeRotFromXZ = function(XAxis, ZAxis) end

---使用给定的Y和X轴构建矩阵。Y轴保持不变，X轴会微调以确保正交性。Z轴将被计算得出。输入向量无需归一化
---@param YAxis FVector @Y轴
---@param XAxis FVector @X轴
---@return FRotator @矩阵
---@see UGCMathUtility#MakeRotFromYX
_G._UGC.MakeRotFromYX = function(YAxis, XAxis) end

---使用给定的Y和Z轴构建矩阵。Y轴保持不变，Z轴会微调以确保正交性。X轴将被计算得出。输入向量无需归一化
---@param YAxis FVector @Y轴
---@param ZAxis FVector @Z轴
---@return FRotator @矩阵
---@see UGCMathUtility#MakeRotFromYZ
_G._UGC.MakeRotFromYZ = function(YAxis, ZAxis) end

---使用给定的Z和X轴构建矩阵。Z轴保持不变，X轴会微调以确保正交性。Y轴将被计算得出。输入向量无需归一化
---@param ZAxis FVector @Z轴
---@param XAxis FVector @X轴
---@return FRotator @矩阵
---@see UGCMathUtility#MakeRotFromZX
_G._UGC.MakeRotFromZX = function(ZAxis, XAxis) end

---使用给定的Z和Y轴构建矩阵。Z轴保持不变，Y轴会微调以确保正交性。X轴将被计算得出。输入向量无需归一化
---@param ZAxis FVector @Z轴
---@param YAxis FVector @Y轴
---@return FRotator @矩阵
---@see UGCMathUtility#MakeRotFromZY
_G._UGC.MakeRotFromZY = function(ZAxis, YAxis) end

---将Rotator分解为{Roll, Pitch, Yaw}角度值(单位:度)
---@param Rotator FRotator @Rotator
---@return number, number, number @Roll,Pitch,Yaw
---@see UGCMathUtility#BreakRotator
_G._UGC.BreakRotator = function(Rotator) end

---根据位置、旋转和缩放创建Transform
---@param Location FVector @位置
---@param Rotation FRotator @旋转
---@param Scale FVector @缩放
---@return FTransform @transformFVecto
---@see UGCMathUtility#MakeTransform
_G._UGC.MakeTransform = function(Location, Rotation, Scale) end

---将transform分解为{Location, Rotation, Scale}值
---@param Transform FTransform @Transform
---@return FVector, FRotator, FVector @Location,Rotation,Scale
---@see UGCMathUtility#BreakTransform
_G._UGC.BreakTransform = function(Transform) end

---将向量转换为LinearColor
---@param Vector FVector @向量
---@return FLinearColor @LinearColor
---@see UGCMathUtility#Conv_VectorToLinearColor
_G._UGC.Conv_VectorToLinearColor = function(Vector) end

---将Color转换为LinearColor
---@param Color FColor @Color
---@return FLinearColor @LinearColor
---@see UGCMathUtility#Conv_ColorToLinearColor
_G._UGC.Conv_ColorToLinearColor = function(Color) end

---将LinearColor转换为Color
---@param LinearColor FLinearColor @LinearColor
---@return FColor @Color
---@see UGCMathUtility#Conv_LinearColorToColor
_G._UGC.Conv_LinearColorToColor = function(LinearColor) end

---将向量转换为二维向量
---@param Vector FVector @向量
---@return FVector2D @二维向量
---@see UGCMathUtility#Conv_VectorToVector2D
_G._UGC.Conv_VectorToVector2D = function(Vector) end

---将二维向量转换为向量
---@param Vector2D FVector2D @二维向量
---@return FVector @向量
---@see UGCMathUtility#Conv_Vector2DToVector
_G._UGC.Conv_Vector2DToVector = function(Vector2D) end

---根据HSV分量创建颜色
---@param H number @色相
---@param S number @饱和度
---@param V number @明度
---@param A number @透明度
---@return FLinearColor @Color
---@see UGCMathUtility#HSVToRGB
_G._UGC.HSVToRGB = function(H, S, V, A) end

---将颜色分解为单独的HSV分量（以及透明度）
---@param Color FLinearColor @Color
---@return number, number, number, number @H,S,V,A
---@see UGCMathUtility#RGBToHSV
_G._UGC.RGBToHSV = function(Color) end

---将HSV线性颜色转换为RGB颜色（其中H在R分量，S在G分量，V在B分量）
---@param HSV FLinearColor @HSV
---@return FLinearColor @RGB
---@see UGCMathUtility#Conv_HSVToRGB
_G._UGC.Conv_HSVToRGB = function(HSV) end

---将RGB线性颜色转换为HSV（其中H存储在R分量，S存储在G分量，V存储在B分量）
---@param RGB FLinearColor @RGB
---@return FLinearColor @HSV
---@see UGCMathUtility#Conv_RGBToHSV
_G._UGC.Conv_RGBToHSV = function(RGB) end

---将十六进制颜色字符串转换为RGB
---@param HexString string @十六进制颜色字符串
---@param bSRGB boolean @是否使用sRGB颜色空间
---@return FLinearColor @RGB
---@see UGCMathUtility#HexToRGB
_G._UGC.HexToRGB = function(HexString, bSRGB) end

---将RGB颜色转换为十六进制字符串
---@param RGB FLinearColor @RGB
---@param bSRGB boolean @是否使用sRGB颜色空间
---@return string @十六进制颜色字符串
---@see UGCMathUtility#RGBToHex
_G._UGC.RGBToHex = function(RGB, bSRGB) end

---创建一个使X轴朝向指定方向向量的Rotator
---@param XAxis FVector @X轴
---@return FRotator @Rotator
---@see UGCMathUtility#Conv_VectorToRotator
_G._UGC.Conv_VectorToRotator = function(XAxis) end

---获取旋转后的X轴方向向量
---@param Rotator FRotator @Rotator
---@return FVector @X轴
---@see UGCMathUtility#Conv_RotatorToVector
_G._UGC.Conv_RotatorToVector = function(Rotator) end

---使用指定的变换矩阵转换位置坐标
---例如：若T是某物体的变换矩阵，此操作会将局部坐标系的位置转换到世界坐标系
---@param T FTransform @变换矩阵
---@param Location FVector @局部坐标系下的位置
---@return FVector @世界坐标系下的位置
---@see UGCMathUtility#TransformLocation
_G._UGC.TransformLocation = function(T, Location) end

---使用指定的变换矩阵转换方向向量 - 不会改变向量长度
---例如：若T是某物体的变换矩阵，此操作会将局部坐标系的方向向量转换到世界坐标系
---@param T FTransform @变换矩阵
---@param Direction FVector @局部坐标系下的方向向量
---@return FVector @世界坐标系下的方向向量
---@see UGCMathUtility#TransformDirection
_G._UGC.TransformDirection = function(T, Direction) end

---使用指定的变换矩阵转换Rotator
---例如：若T是某物体的变换矩阵，此操作会将局部坐标系的旋转转换到世界坐标系
---@param T FTransform @变换矩阵
---@param Rotation FRotator @局部坐标系下的旋转
---@return FRotator @世界坐标系下的旋转
---@see UGCMathUtility#TransformRotation
_G._UGC.TransformRotation = function(T, Rotation) end

---随机返回 true 或 false，概率各占 50%
---@return boolean @true或false
---@see UGCMathUtility#RandomBool
_G._UGC.RandomBool = function() end

---根据指定权重获取随机概率结果。权重范围为 0.0 - 1.0
---例如：权重 = 0.6，返回值将有 60% 的概率为 True
---@param Weight number @权重
---@return boolean @true或false
---@see UGCMathUtility#RandomBoolWithWeight
_G._UGC.RandomBoolWithWeight = function(Weight) end

---返回一个随机数，范围在0到Max - 1之间，每个数出现的概率相同
---@param Max number @最大值
---@return number @随机数
---@see UGCMathUtility#RandomInteger
_G._UGC.RandomInteger = function(Max) end

---返回限制在A和B之间的值(包含A和B)
---@param Value number @值
---@param A number @最小值
---@param B number @最大值
---@return number @限制后的值
---@see UGCMathUtility#Clamp
_G._UGC.Clamp = function(Value, A, B) end

---返回Min和Max之间的随机整数(包含Min和Max)
---@param Min number @最小值
---@param Max number @最大值
---@return number @随机整数
---@see UGCMathUtility#RandomIntegerInRange
_G._UGC.RandomIntegerInRange = function(Min, Max) end

---判断给定点是否在盒子内（包括在盒子边界上的点）
---@param Point FVector @要测试的点
---@param BoxOrigin FVector @盒子的原点
---@param BoxExtent FVector @盒子在各个轴上的范围（从原点出发的距离）
---@return boolean @如果点在盒子内则返回true；否则返回false
---@see UGCMathUtility#IsPointInBox
_G._UGC.IsPointInBox = function(Point, BoxOrigin, BoxExtent) end

---判断给定点是否在具有特定变换的盒子内（包含边界点)
---@param Point FVector @要测试的点
---@param BoxWorldTransform FTransform @盒子从组件空间到世界空间的变换
---@param BoxExtent FVector @盒子在组件空间中的范围（各轴距原点的距离）
---@return boolean @如果点在盒子内则返回true；否则返回false
---@see UGCMathUtility#IsPointInBoxWithTransform
_G._UGC.IsPointInBoxWithTransform = function(Point, BoxWorldTransform, BoxExtent) end

---检查Rotator A 和 B 是否在指定误差范围内相等 (A == B)
---@param A FRotator @旋转量A
---@param B FRotator @旋转量B
---@param ErrorTolerance number @误差范围
---@return boolean @如果旋转量A和B在误差范围内相等则返回true；否则返回false
---@see UGCMathUtility#EqualRotator
_G._UGC.EqualRotator = function(A, B, ErrorTolerance) end

---检查Rotator A 和 B 是否在指定误差范围内不相等 (A != B)
---@param A FRotator @旋转量A
---@param B FRotator @旋转量B
---@param ErrorTolerance number @误差范围
---@return boolean @如果旋转量A和B在误差范围内不相等则返回true；否则返回false
---@see UGCMathUtility#NotEqualRotator
_G._UGC.NotEqualRotator = function(A, B, ErrorTolerance) end

---组合两个旋转，返回先应用A再应用B的结果旋转
---@param A FRotator @旋转量A
---@param B FRotator @旋转量B
---@return FRotator @先应用A再应用B的结果旋转
---@see UGCMathUtility#ComposeRotators
_G._UGC.ComposeRotators = function(A, B) end

---获取该旋转对应的前向、右向和上向三个基准方向向量
---@param Rotator FRotator @旋转量
---@return FVector, FVector, FVector @前向向量,右向向量,上向向量
---@see UGCMathUtility#GetAxes
_G._UGC.GetAxes = function(Rotator) end

---标准化Rotator
---@param A FRotator @旋转量
---@return FRotator @标准化后的旋转量
---@see UGCMathUtility#NormalRotator
_G._UGC.NormalRotator = function(A) end

---生成一个随机旋转角度，可选择是否包含绕Z轴的随机旋转
---@param bRoll boolean @是否包含绕Z轴的随机旋转
---@return FRotator @随机旋转量
---@see UGCMathUtility#RandomRotator
_G._UGC.RandomRotator = function(bRoll) end

---基于Alpha值在A和B之间线性插值（Alpha=0时返回100%A，Alpha=1时返回100%B）
---@param A FRotator @起始旋转量
---@param B FRotator @目标旋转量
---@param Alpha number @插值比例（0-1）
---@param bShortestPath boolean @是否采用最短路径插值
---@return FRotator @线性插值后的值
---@see UGCMathUtility#RLerp
_G._UGC.RLerp = function(A, B, Alpha, bShortestPath) end


--- UGCMessageSystem.lua ---

---阵营聊天 开局分阵营或阵营变更时同步阵营信息，创建阵营的聊天室
---生效范围：服务器
---@param PlayerKey int @玩家的 PlayerKey
---@param CampID int @阵营 ID（传入0为无阵营）
---@see UGCMessageSystem#JoinCampMessageChannel
_G._UGC.JoinCampMessageChannel = function(PlayerKey, CampID) end

---给单独玩家发送系统消息
---生效范围：服务器
---@param PlayerKey int @玩家 PlayerKey
---@param MessageTag string @消息标题
---@param MessageContent string @消息内容
---@param Level int @消息等级
---@return bool @是否发送成功
---@see UGCMessageSystem#SendSystemMessageToPlayer
_G._UGC.SendSystemMessageToPlayer = function(PlayerKey, MessageTag, MessageContent, Level) end

---给所有玩家发送系统消息
---生效范围：服务器
---@param MessageTag string @消息标题
---@param MessageContent string @消息内容
---@param Level int @消息等级
---@return bool @是否发送成功
---@see UGCMessageSystem#SendSystemMessageToAll
_G._UGC.SendSystemMessageToAll = function(MessageTag, MessageContent, Level) end


--- UGCMiscFunctionSystem.lua ---

---开始航线飞行
---生效范围：服务器
---@param WorldObjectContext UObject @世界上下文对象
---@see UGCMiscFunctionSystem#StartAirRoute
_G._UGC.StartAirRoute = function(WorldObjectContext) end

---【废弃】请使用 UGCAirDropManagerSystem
---开始空投
---生效范围：服务器
---@param WorldObjectContext UObject @世界上下文对象
---@param Index int @定时普通空投设置中的配置序号（AirDropConfigsUGC）
---@param AirDropType EAirDropType @空投箱空投类型一般为 EAirDropType.AirDrop_NormalAirDrop
---@see UGCMiscFunctionSystem#StartAirDrop
_G._UGC.StartAirDrop = function(WorldObjectContext, Index, AirDropType) end

---【废弃】请使用 UGCAirDropManagerSystem
---自定义空投
---生效范围：服务器
---@param WorldObjectContext UObject @世界上下文对象
---@param StartPos Vector2D @飞机起始点,结构：{X=x,Y=y}
---@param DropPos Vector2D @飞机结束点，结构：{X=x,Y=y}
---@param Distance float @空投点距离起始点的比例 （0-1）的一个范围，0=StartPos，1=DropPos
---@param AirDropType EAirDropType @空投箱空投类型一般为EAirDropType.AirDrop_NormalAirDrop
---@see UGCMiscFunctionSystem#StartNormalAirDrop
_G._UGC.StartNormalAirDrop = function(WorldObjectContext, StartPos, DropPos, Distance, AirDropType) end


--- UGCMobPawnSystem.lua ---

---在目标位置刷一个怪
---生效范围：服务器
---@param WorldContextObject UObject @世界上下文对象
---@param MobClass UClass @怪物的类
---@param Location FVector @刷怪的位置
---@param Rotation FRotator @刷出怪物的朝向
---@return AActor @刷出的怪物
---@see UGCMobPawnSystem#SpawnMob
_G._UGC.SpawnMob = function(WorldContextObject, MobClass, Location, Rotation) end

---在目标位置根据怪物组表中的ID刷一个怪
---生效范围：服务器
---@param WorldContextObject UObject @世界上下文对象
---@param MobGroupID int32 @怪物组表中的ID
---@param Location FVector @刷怪的位置
---@param Rotation FRotator @刷出怪物的朝向
---@return AActor @刷出的怪物
---@see UGCMobPawnSystem#SpawnMobByMobGroup
_G._UGC.SpawnMobByMobGroup = function(WorldContextObject, MobGroupID, Location, Rotation) end

---在指定位置的圆形范围中寻找合适的地面刷出指定数量的怪
---生效范围：服务器
---@param WorldContextObject UObject @世界上下文对象
---@param MobClass UClass @怪物的类
---@param Location FVector @刷怪范围的中心位置
---@param Rotation FRotator @刷出怪物的朝向
---@param Range float @刷怪圆形范围的半径
---@param HeightRange float @怪物刷出位置与中心位置的最大高度差
---@param Count int32 @刷出怪物的数量
---@return table @刷出怪物的列表
---@see UGCMobPawnSystem#RangeSpawnMobs
_G._UGC.RangeSpawnMobs = function(WorldContextObject, MobClass, Location, Rotation, Range, HeightRange, Count) end

---在指定位置的圆形范围中寻找合适的地面刷出指定数量的怪，怪物类型由怪物组表ID指定
---生效范围：服务器
---@param WorldContextObject UObject @世界上下文对象
---@param MobGroupID int32 @怪物组表中的ID
---@param Location FVector @刷怪范围的中心位置
---@param Rotation FRotator @刷出怪物的朝向
---@param Range float @刷怪圆形范围的半径
---@param HeightRange float @怪物刷出位置与中心位置的最大高度差
---@param Count int32 @刷出怪物的数量
---@return table @刷出怪物的列表
---@see UGCMobPawnSystem#RangeSpawnMobsByMobGroup
_G._UGC.RangeSpawnMobsByMobGroup = function(WorldContextObject, MobGroupID, Location, Rotation, Range, HeightRange, Count) end

---在指定位置的圆形范围中每隔一定时间寻找合适的地面刷出一定数量的怪
---生效范围：服务器
---@param WorldContextObject UObject @世界上下文对象
---@param MobClass UClass @怪物类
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
---@see UGCMobPawnSystem#RangeSpawnMobsOnTime
_G._UGC.RangeSpawnMobsOnTime = function(WorldContextObject, MobClass, Location, Rotation, Range, HeightRange, MinSpawnCountPerLoop, MaxSpawnCountPerLoop, LoopTimes, IntervalMinTime, IntervalMaxTime, FirstDelayTime, Callback, CallbackSelf) end

---在指定位置的圆形范围中每个一定时间寻找合适的地面刷出一定数量的怪
---生效范围：服务器
---@param WorldContextObject UObject @世界上下文对象
---@param MobGroupID int32 @怪物组表中的ID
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
---@see UGCMobPawnSystem#RangeSpawnMobsByMobGroupOnTime
_G._UGC.RangeSpawnMobsByMobGroupOnTime = function(WorldContextObject, MobGroupID, Location, Rotation, Range, HeightRange, MinSpawnCountPerLoop, MaxSpawnCountPerLoop, LoopTimes, IntervalMinTime, IntervalMaxTime, FirstDelayTime, Callback, CallbackSelf) end


--- UGCMultiMode.lua ---

---设置模式选择 UI 的显示/隐藏
---生效范围：客户端
---@param Visible boolean @设置为显示/隐藏
---@see UGCMultiMode#SetModeChooseUIVisible
_G._UGC.SetModeChooseUIVisible = function(Visible) end

---设置模式选择 UI 的子模式可选择状态
---生效范围：客户端
---@param ModeID int @模式 ID
---@param ModeAvailability boolean @设置为可用/不可用
---@return boolean @操作是否成功
---@see UGCMultiMode#SetModeState
_G._UGC.SetModeState = function(ModeID, ModeAvailability) end

---获取当前模式 ID
---生效范围：服务器&客户端
---@return int @当前模式 ID，若不存在则返回 0
---@see UGCMultiMode#GetModeID
_G._UGC.GetModeID = function() end

---设置模式选择打开按钮的显示/隐藏
---生效范围：客户端
---@param Visible boolean @设置为显示/隐藏
---@return boolean @操作是否成功
---@see UGCMultiMode#SetModeChooseButtonVisible
_G._UGC.SetModeChooseButtonVisible = function(Visible) end

---开启/关闭补人
---生效范围：服务器
---@param bPlayerFill boolean @目标状态
---@see UGCMultiMode#SetPlayerFill
_G._UGC.SetPlayerFill = function(bPlayerFill) end

---开始匹配
---生效范围：客户端
---@param SubModeID int @子模式 ID
---@param ResCallBack function @一个接受 bool 入参的回调函数，发起匹配的结果返回后会调用该函数
---@param Obj UObject @回调函数所属的对象
---@param IsTeamUnfill boolean @是否允许不匹配队友开始匹配
---@return bool @是否请求匹配成功
---@see UGCMultiMode#RequestMatch
_G._UGC.RequestMatch = function(SubModeID, ResCallBack, Obj, IsTeamUnfill) end

---请求取消匹配
---生效范围：客户端
---@return boolean @请求是否发送成功
---@see UGCMultiMode#RequestCancelMatch
_G._UGC.RequestCancelMatch = function() end

---请求进入准备匹配状态
---生效范围：客户端
---@param bReady boolean @是否准备匹配
---@see UGCMultiMode#RequestReadyMatch
_G._UGC.RequestReadyMatch = function(bReady) end

---查询准备匹配的状态
---生效范围：客户端
---@param UID int @玩家 UID，可选，如果传入 nil 或者不传入，那么获取自己的准备匹配状态
---@return EStatusOfReadyMatch @准备匹配的状态
---@see UGCMultiMode#QueryStatusOfReadyMatch
_G._UGC.QueryStatusOfReadyMatch = function(UID) end

---获取指定ModeID的配置
---生效范围：服务器&客户端
---@param ModeID int @ModeID
---@return ModeSetting @ModeID对应的设置
---@see UGCMultiMode#GetModeSetting
_G._UGC.GetModeSetting = function(ModeID) end


--- UGCObjectUtility.lua ---

---通过类名寻找类，会遍历所有包进行寻找，性能较差
---生效范围：服务器&客户端
---@param InClassName string @类名
---@return UClass @检索到的类
---@see UGCObjectUtility#FindClass
_G._UGC.FindClass = function(InClassName) end

---通过完整路径加载类，性能较好，具体路径可以点击 "右键" - "copy reference" 得到路径
---生效范围：服务器&客户端
---@param InClassPath string @类的路径
---@return UClass @加载完成的类
---@see UGCObjectUtility#LoadClass
_G._UGC.LoadClass = function(InClassPath) end

---通过完整路径异步加载蓝图 Class，路径规则与 LoadClass 相同
---生效范围：服务器&客户端
---@param InClassPath string @类的路径
---@param Callback function @lua普通函数或lambda函数, 加载完成的资源会作为参数传给CallBack函数 (注意带函数定义带冒号和不带的区别)
---@param Callback_self UObject @这是为了兼容CallBack函数定义带冒号和不带冒号两种情况。如果带冒号(table:func()型,CallBack_self传入table);如果不带冒号,CallBack_self传入nil
---@return bool @加载是否成功
---@see UGCObjectUtility#AsyncLoadClass
_G._UGC.AsyncLoadClass = function(InClassPath, Callback, Callback_self) end

---通过对象名寻找对象，会遍历所有包进行寻找，性能较差，且如果出现冲突，会有警告且返回其中一个
---生效范围：服务器&客户端
---@param InObjectName string @对象名
---@return UObject @检索到的对象
---@see UGCObjectUtility#FindObject
_G._UGC.FindObject = function(InObjectName) end

---通过完整路径加载对象，性能较好
---生效范围：服务器&客户端
---@param InObjectPath string @对象的路径
---@return UObject @加载的对象
---@see UGCObjectUtility#LoadObject
_G._UGC.LoadObject = function(InObjectPath) end

---通过完整路径异步加载Object
---生效范围：服务器&客户端
---@param InObjectPath string @对象的路径
---@param Callback function @lua普通函数或lambda函数, 加载完成的资源会作为参数传给CallBack函数 (注意带函数定义带冒号和不带的区别)
---@param Callback_self UObject @这是为了兼容CallBack函数定义带冒号和不带冒号两种情况。如果带冒号(table:func()型,CallBack_self传入table);如果不带冒号,CallBack_self传入nil
---@return bool @加载是否成功
---@see UGCObjectUtility#AsyncLoadObject
_G._UGC.AsyncLoadObject = function(InObjectPath, Callback, Callback_self) end

---通过包名，类名和对象名创建对象
---生效范围：服务器&客户端
---@param Outer UObject @Outer 对象
---@param InClass UClass @类
---@param InObjectName string @对象名
---@return UObject @创建的对象
---@see UGCObjectUtility#NewObject
_G._UGC.NewObject = function(Outer, InClass, InObjectName) end

---创建新结构体对象，优先从已有的对象中查找是否有已创建对象。可传递结构体的构造参数，传递非法参数时不保证结果正常。
---@param InStructName string @不带 F 的结构体名字（比如 "Transform"、"ItemDefineID"）
---@vararg any @vararg any @结构体的构造参数
---@return userdata @新创建的结构体
---@see UGCObjectUtility#NewStruct
_G._UGC.NewStruct = function(InStructName, ...) end

---以 lua table 形式创建新结构体，优先从已有的对象中查找是否有已创建对象。可传递结构体的构造参数，传递非法参数时不保证结果正常。
---@param InStructName string @不带 F 的结构体名字（比如 "Transform"、"ItemDefineID"）
---@vararg any @vararg any @结构体的构造参数
---@return table @新创建的结构体 table
---@see UGCObjectUtility#NewStructAsTable
_G._UGC.NewStructAsTable = function(InStructName, ...) end

---通过一个对象获取对应的类
---生效范围：服务器&客户端
---@param InObject UObject @对象实例
---@return UClass @对应的类
---@see UGCObjectUtility#GetObjectClass
_G._UGC.GetObjectClass = function(InObject) end

---通过一个对象获取对应的包
---生效范围：服务器&客户端
---@param InObject UObject @对象实例
---@return UObject @传入对象的 Outer 对象
---@see UGCObjectUtility#GetObjectOuter
_G._UGC.GetObjectOuter = function(InObject) end

---获取对象的名字
---生效范围：服务器&客户端
---@param InObject UObject @对象实例
---@return string @对象的名字
---@see UGCObjectUtility#GetObjectName
_G._UGC.GetObjectName = function(InObject) end

---获取对象的类名以及完整路径
---生效范围：服务器&客户端
---@param InObject UObject @对象实例
---@return string @对象的类以及完整路径
---@see UGCObjectUtility#GetObjectFullName
_G._UGC.GetObjectFullName = function(InObject) end

---获取对象的完整路径
---生效范围：服务器&客户端
---@param InObject UObject @对象实例
---@return string @对象的完整路径
---@see UGCObjectUtility#GetObjectPathName
_G._UGC.GetObjectPathName = function(InObject) end

---判断对象是否有效
---生效范围：服务器&客户端
---@param InObject UObject @对象实例
---@return bool @对象是否有效的判断结果
---@see UGCObjectUtility#IsObjectValid
_G._UGC.IsObjectValid = function(InObject) end

---判断一个对象是否是特定类的实例
---生效范围：服务器&客户端
---@param InObject UObject @对象实例
---@param InClass UClass @类
---@return bool @对象是否是特定类的实例的判断结果
---@see UGCObjectUtility#IsA
_G._UGC.IsA = function(InObject, InClass) end

---删除对象，将对象标记为带回收的垃圾
---生效范围：服务器&客户端
---@param InObject UObject @对象实例
---@see UGCObjectUtility#MarkAsGarbage
_G._UGC.MarkAsGarbage = function(InObject) end

---通过完整对象路径创建软路径
---生效范围：服务器&客户端
---@param InObjectPath string @对象的路径
---@return FSoftObjectPath @创建的软路径
---@see UGCObjectUtility#MakeSoftObjectPath
_G._UGC.MakeSoftObjectPath = function(InObjectPath) end

---获取软路径获取对象完整路径
---生效范围：服务器&客户端
---@param InSoftObjectPath FSoftObjectPath @对象的软路径
---@return string @对象的完整路径
---@see UGCObjectUtility#GetPathBySoftObjectPath
_G._UGC.GetPathBySoftObjectPath = function(InSoftObjectPath) end

---通过软路径加载对象
---生效范围：服务器&客户端
---@param InSoftObjectPath FSoftObjectPath @对象的软路径
---@return bool @加载是否成功
---@see UGCObjectUtility#LoadObjectBySoftPath
_G._UGC.LoadObjectBySoftPath = function(InSoftObjectPath) end

---通过软路径异步加载对象
---生效范围：服务器&客户端
---@param InSoftObjectPath FSoftObjectPath @对象的软路径
---@param Callback function @lua普通函数或lambda函数, 加载完成的资源会作为参数传给CallBack函数 (注意带函数定义带冒号和不带的区别)
---@param Callback_Self UObject @这是为了兼容CallBack函数定义带冒号和不带冒号两种情况。如果带冒号(table:func()型,CallBack_self传入table);如果不带冒号,CallBack_self传入nil
---@return bool @加载是否成功
---@see UGCObjectUtility#AsyncLoadObjectBySoftPath
_G._UGC.AsyncLoadObjectBySoftPath = function(InSoftObjectPath, Callback, Callback_Self) end

---【废弃】请使用UGCActorComponentUtility.GetAllActorsOfClass
---生效范围：服务器&客户端
---@param WorldContextObject UObject @世界中任意对象
---@param ActorClass UClass @要找的Actor对应的类。必须指定，否则结果数组将为空
---@return AActor[] @找到的Actor数组
---@see UGCObjectUtility#GetAllActorsOfClass
_G._UGC.GetAllActorsOfClass = function(WorldContextObject, ActorClass) end

---移除引用关联（如果有UObject泄露等问题，可用此函数手动释放Lua侧对UObject的引用）
---生效范围：服务器&客户端
---@param Object UObject @需要释放引用的 UObject
---@see UGCObjectUtility#RemoveReferencedObject
_G._UGC.RemoveReferencedObject = function(Object) end

---以 lua table 形式获取某个类的所有对象列表
---@param Class UClass @要找的 UObject 对应的类
---@param bIncludeDerivedClasses bool @是否包括派生类
---@return UObject[] @找到的 UObject 数组
---@see UGCObjectUtility#GetObjectsOfClass
_G._UGC.GetObjectsOfClass = function(Class, bIncludeDerivedClasses) end

---以 lua table 形式获取以目标对象为 Outer 的所有 UObject 列表
---@param Outer UObject @Outer 对象
---@param bIncludeNestedObjects bool @是否包括嵌套对象
---@return UObject[] @找到的 UObject 数组
---@see UGCObjectUtility#GetObjectsWithOuter
_G._UGC.GetObjectsWithOuter = function(Outer, bIncludeNestedObjects) end

---判断一个类是否是另一个类的子类
---@param TestClass UClass @子类
---@param ParentClass UClass @父类
---@return boolean @如果TestClass等于ParentClass，或者TestClass是ParentClass的子类则返回true；否则返回false。如果任一参数为'None'也返回false
---@see UGCObjectUtility#ClassIsChildOf
_G._UGC.ClassIsChildOf = function(TestClass, ParentClass) end


--- UGCPawnAttrSystem.lua ---

---【废弃】请使用 UGCAttributeSystem
---设置血量(不会超过最大血量)
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@param Health float @血量
---@see UGCPawnAttrSystem#SetHealth
_G._UGC.SetHealth = function(PlayerPawn, Health) end

---【废弃】请使用 UGCAttributeSystem
---获取当前血量
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return float @血量
---@see UGCPawnAttrSystem#GetHealth
_G._UGC.GetHealth = function(PlayerPawn) end

---【废弃】请使用 UGCAttributeSystem
---设置血量上限（当前血量不会变化）
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@param HealthMax float @最大血量
---@see UGCPawnAttrSystem#SetHealthMax
_G._UGC.SetHealthMax = function(PlayerPawn, HealthMax) end

---【废弃】请使用 UGCAttributeSystem
---获取血量上限
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return float @最大血量
---@see UGCPawnAttrSystem#GetHealthMax
_G._UGC.GetHealthMax = function(PlayerPawn) end

---【废弃】请使用 UGCAttributeSystem
---设置信号值（不会超过最大值）
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@param Signal float @信号值
---@see UGCPawnAttrSystem#SetSignal
_G._UGC.SetSignal = function(PlayerPawn, Signal) end

---【废弃】请使用 UGCAttributeSystem
---获取信号值
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return float @信号值
---@see UGCPawnAttrSystem#GetSignal
_G._UGC.GetSignal = function(PlayerPawn) end

---【废弃】请使用 UGCAttributeSystem
---获取信号值上限
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return float @最大信号值
---@see UGCPawnAttrSystem#GetSignalMax
_G._UGC.GetSignalMax = function(PlayerPawn) end

---【废弃】请使用 UGCAttributeSystem
---设置能量值（设置的值不能超过能量值上限[默认100]）
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@param Energy float @能量值
---@see UGCPawnAttrSystem#SetEnergy
_G._UGC.SetEnergy = function(PlayerPawn, Energy) end

---【废弃】请使用 UGCAttributeSystem
---获取能量值
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return float @能量值
---@see UGCPawnAttrSystem#GetEnergy
_G._UGC.GetEnergy = function(PlayerPawn) end

---【废弃】请使用 UGCAttributeSystem
---获取能量值上限
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return float @最大能量值
---@see UGCPawnAttrSystem#GetEnergyMax
_G._UGC.GetEnergyMax = function(PlayerPawn) end

---【废弃】请使用 UGCAttributeSystem
---设置移动速度总系数，影响走路、冲刺、蹲下、趴下与游泳速度
---注：该接口已废弃，请改用其他各移动状态的速度修改接口
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@param SpeedScale float @移动速度总系数
---@see UGCPawnAttrSystem#SetSpeedScale
_G._UGC.SetSpeedScale = function(PlayerPawn, SpeedScale) end

---【废弃】请使用 UGCAttributeSystem
---获取移动速度总系数
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return float @移动速度总系数
---@see UGCPawnAttrSystem#GetSpeedScale
_G._UGC.GetSpeedScale = function(PlayerPawn) end

---【废弃】请使用 UGCAttributeSystem
---获取走路移动速度系数
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return float @走路移动速度系数
---@see UGCPawnAttrSystem#GetWalkSpeedScale
_G._UGC.GetWalkSpeedScale = function(PlayerPawn) end

---【废弃】请使用 UGCAttributeSystem
---设置走路移动速度系数
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@param WalkSpeedScale float @走路移动速度系数
---@see UGCPawnAttrSystem#SetWalkSpeedScale
_G._UGC.SetWalkSpeedScale = function(PlayerPawn, WalkSpeedScale) end

---【废弃】请使用 UGCAttributeSystem
---获取疾跑移动速度系数
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return float @疾跑移动速度系数
---@see UGCPawnAttrSystem#GetSprintSpeedScale
_G._UGC.GetSprintSpeedScale = function(PlayerPawn) end

---【废弃】请使用 UGCAttributeSystem
---设置疾跑移动速度系数
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@param SprintSpeedScale float @疾跑移动速度系数
---@see UGCPawnAttrSystem#SetSprintSpeedScale
_G._UGC.SetSprintSpeedScale = function(PlayerPawn, SprintSpeedScale) end

---【废弃】请使用 UGCAttributeSystem
---获取蹲下移动速度系数
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return float @蹲下移动速度系数
---@see UGCPawnAttrSystem#GetCrouchSpeedScale
_G._UGC.GetCrouchSpeedScale = function(PlayerPawn) end

---【废弃】请使用 UGCAttributeSystem
---设置蹲下移动速度系数
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@param CrouchSpeedScale float @蹲下移动速度系数
---@see UGCPawnAttrSystem#SetCrouchSpeedScale
_G._UGC.SetCrouchSpeedScale = function(PlayerPawn, CrouchSpeedScale) end

---【废弃】请使用 UGCAttributeSystem
---获取趴下移动速度系数
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return float @趴下移动速度系数
---@see UGCPawnAttrSystem#GetProneSpeedScale
_G._UGC.GetProneSpeedScale = function(PlayerPawn) end

---【废弃】请使用 UGCAttributeSystem
---设置趴下移动速度系数
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@param ProneSpeedScale float @趴下移动速度系数
---@see UGCPawnAttrSystem#SetProneSpeedScale
_G._UGC.SetProneSpeedScale = function(PlayerPawn, ProneSpeedScale) end

---【废弃】请使用 UGCAttributeSystem
---获取游泳移动速度系数
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return float @游泳移动速度系数
---@see UGCPawnAttrSystem#GetSwimSpeedScale
_G._UGC.GetSwimSpeedScale = function(PlayerPawn) end

---【废弃】请使用 UGCAttributeSystem
---设置游泳移动速度系数
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@param SwimSpeedScale float @游泳移动速度系数
---@see UGCPawnAttrSystem#SetSwimSpeedScale
_G._UGC.SetSwimSpeedScale = function(PlayerPawn, SwimSpeedScale) end

---【废弃】请使用 UGCAttributeSystem
---获取当前第三人称视角FOV
---生效范围：客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return float @当前FOV
---@see UGCPawnAttrSystem#GetCurrentFOVTPP
_G._UGC.GetCurrentFOVTPP = function(PlayerPawn) end

---【废弃】请使用 UGCAttributeSystem
---设置当前第三人称视角FOV
---生效范围：客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@param CurrentFOV float @FOV
---@see UGCPawnAttrSystem#SetCurrentFOVTPP
_G._UGC.SetCurrentFOVTPP = function(PlayerPawn, CurrentFOV) end

---【废弃】请使用 UGCAttributeSystem
---获取是否可以切换至第一人称视角
---生效范围：客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return bool @是否可切换至第一人称
---@see UGCPawnAttrSystem#GetCanSwitchFPP
_G._UGC.GetCanSwitchFPP = function(PlayerPawn) end

---【废弃】请使用 UGCAttributeSystem
---设置是否可以切换至第一人称视角
---生效范围：客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@param CanSwitchFPP bool @是否可切换至第一人称
---@see UGCPawnAttrSystem#SetCanSwitchFPP
_G._UGC.SetCanSwitchFPP = function(PlayerPawn, CanSwitchFPP) end

---【废弃】请使用 UGCAttributeSystem
---获取当前第一人称视角FOV
---生效范围：客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return float @当前第一人称FOV
---@see UGCPawnAttrSystem#GetCurrentFOVFPP
_G._UGC.GetCurrentFOVFPP = function(PlayerPawn) end

---【废弃】请使用 UGCAttributeSystem
---设置当前第一人称视角FOV	
---生效范围：客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@param CurrentFOV_FPP float @FOV
---@see UGCPawnAttrSystem#SetCurrentFOVFPP
_G._UGC.SetCurrentFOVFPP = function(PlayerPawn, CurrentFOV_FPP) end

---【废弃】请使用 UGCAttributeSystem
---获取听觉半径
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return float @半径
---@see UGCPawnAttrSystem#GetHearRadius
_G._UGC.GetHearRadius = function(PlayerPawn) end

---【废弃】请使用 UGCAttributeSystem
---获取拾取半径
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return float @半径
---@see UGCPawnAttrSystem#GetPickUpRadius
_G._UGC.GetPickUpRadius = function(PlayerPawn) end

---【废弃】请使用 UGCAttributeSystem
---获取是否显示玩家名称
---生效范围：客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return bool @显示玩家名称
---@see UGCPawnAttrSystem#GetShowPlayerName
_G._UGC.GetShowPlayerName = function(PlayerPawn) end

---【废弃】请使用 UGCAttributeSystem
---设置是否显示玩家名称
---生效范围：客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@param ShowPlayerName bool @显示玩家名称
---@see UGCPawnAttrSystem#SetShowPlayerName
_G._UGC.SetShowPlayerName = function(PlayerPawn, ShowPlayerName) end

---【废弃】请使用 UGCAttributeSystem
---获取是否AI
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return bool @是否AI
---@see UGCPawnAttrSystem#GetIsAI
_G._UGC.GetIsAI = function(PlayerPawn) end

---【废弃】请使用 UGCAttributeSystem
---获取玩家名称
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return FString @玩家名称
---@see UGCPawnAttrSystem#GetPlayerName
_G._UGC.GetPlayerName = function(PlayerPawn) end

---【废弃】请使用 UGCAttributeSystem
---获取字符串玩家PlayerKey
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return FString @玩家PlayerKey
---@see UGCPawnAttrSystem#GetPlayerKey
_G._UGC.GetPlayerKey = function(PlayerPawn) end

---【废弃】请使用 UGCAttributeSystem
---获取64位玩家Key
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return int64 @玩家Key
---@see UGCPawnAttrSystem#GetPlayerKeyInt64
_G._UGC.GetPlayerKeyInt64 = function(PlayerPawn) end

---【废弃】请使用 UGCAttributeSystem
---获取玩家UID
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return FString @玩家 UID
---@see UGCPawnAttrSystem#GetPlayerUID
_G._UGC.GetPlayerUID = function(PlayerPawn) end

---【废弃】请使用 UGCAttributeSystem
---获取玩家队伍中序号（非TeamID，而是玩家在队伍中的序号）
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return int32 @玩家UID
---@see UGCPawnAttrSystem#GetPlayerTeamIndex
_G._UGC.GetPlayerTeamIndex = function(PlayerPawn) end

---【废弃】请使用 UGCAttributeSystem
---获取跳跃类型
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return ECharacterJumpType @跳跃类型
---@see UGCPawnAttrSystem#GetJumpType
_G._UGC.GetJumpType = function(PlayerPawn) end

---【废弃】请使用 UGCAttributeSystem
---获取跳跃高度
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return float @跳跃高度
---@see UGCPawnAttrSystem#GetJumpHeight
_G._UGC.GetJumpHeight = function(PlayerPawn) end

---【废弃】请使用 UGCAttributeSystem
---获取跳跃时的初速度
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return float @跳跃时的初速度
---@see UGCPawnAttrSystem#GetJumpZVelocity
_G._UGC.GetJumpZVelocity = function(PlayerPawn) end

---【废弃】请使用 UGCAttributeSystem
---设置跳跃时的初速度
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@param JumpZVelocity float @跳跃时的初速度
---@see UGCPawnAttrSystem#SetJumpZVelocity
_G._UGC.SetJumpZVelocity = function(PlayerPawn, JumpZVelocity) end

---【废弃】请使用 UGCAttributeSystem
---获取站立半高
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return float @站立半高
---@see UGCPawnAttrSystem#GetStandHalfHeight
_G._UGC.GetStandHalfHeight = function(PlayerPawn) end

---【废弃】请使用 UGCAttributeSystem
---获取站立半径
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return float @站立半径
---@see UGCPawnAttrSystem#GetStandRadius
_G._UGC.GetStandRadius = function(PlayerPawn) end

---【废弃】请使用 UGCAttributeSystem
---获取蹲伏半高
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return float @蹲伏半高
---@see UGCPawnAttrSystem#GetCrouchHalfHeight
_G._UGC.GetCrouchHalfHeight = function(PlayerPawn) end

---【废弃】请使用 UGCAttributeSystem
---获取匍匐半高
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return float @匍匐半高
---@see UGCPawnAttrSystem#GetProneHalfHeight
_G._UGC.GetProneHalfHeight = function(PlayerPawn) end

---【废弃】请使用 UGCAttributeSystem
---获取TeamID
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return int @队伍ID
---@see UGCPawnAttrSystem#GetTeamID
_G._UGC.GetTeamID = function(PlayerPawn) end


--- UGCPawnSystem.lua ---

---【废弃】已迁移到 UGCPlayerPawnSystem
---是否在指定状态下
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@param PawnState EPawnState @角色状态
---@return bool
---@see UGCPawnSystem#HasPawnState
_G._UGC.HasPawnState = function(PlayerPawn, PawnState) end

---【废弃】已迁移到 UGCPlayerPawnSystem
---是否允许进入指定状态
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@param PawnState EPawnState @角色状态
---@return bool
---@see UGCPawnSystem#AllowPawnState
_G._UGC.AllowPawnState = function(PlayerPawn, PawnState) end

---【废弃】已迁移到 UGCPlayerPawnSystem
---切换 Pose 状态
---生效范围：客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@param PoseState ESTEPoseState @角色状态
---@return bool
---@see UGCPawnSystem#SwitchPoseState
_G._UGC.SwitchPoseState = function(PlayerPawn, PoseState) end

---【废弃】已迁移到 UGCPlayerPawnSystem
---进入指定状态
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@param PawnState EPawnState @角色状态
---@return bool
---@see UGCPawnSystem#EnterPawnState
_G._UGC.EnterPawnState = function(PlayerPawn, PawnState) end

---【废弃】已迁移到 UGCPlayerPawnSystem
---离开指定状态
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@param PawnState EPawnState @角色状态
---@return bool
---@see UGCPawnSystem#LeavePawnState
_G._UGC.LeavePawnState = function(PlayerPawn, PawnState) end

---【废弃】已迁移到 UGCPlayerPawnSystem
---禁用指定状态
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@param PawnState EPawnState @角色状态
---@param IsDisabled bool @是否禁用
---@see UGCPawnSystem#DisabledPawnState
_G._UGC.DisabledPawnState = function(PlayerPawn, PawnState, IsDisabled) end

---【废弃】已迁移到 UGCPlayerPawnSystem
---获取是否第一人称视角
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn
---@return bool @是不是 FPP 模式
---@see UGCPawnSystem#GetIsFPP
_G._UGC.GetIsFPP = function(PlayerPawn) end

---【废弃】已迁移到 UGCPlayerPawnSystem
---设置是否第一人称视角
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@param IsFPP bool @是否第一人称
---@param bForce bool @强制设置人称
---@return bool @设置是否成功
---@see UGCPawnSystem#SetIsFPP
_G._UGC.SetIsFPP = function(PlayerPawn, IsFPP, bForce) end

---【废弃】已迁移到 UGCPlayerPawnSystem
---获取是否第三人称视角
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn
---@return bool @是否第三人称
---@see UGCPawnSystem#GetIsTPP
_G._UGC.GetIsTPP = function(PlayerPawn) end

---【废弃】已迁移到 UGCPlayerPawnSystem
---设置是否第三人称视角
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@param IsTPP bool @是否第三人称
---@param bForce bool @强制设置 TPP 模式
---@return bool @设置是否成功
---@see UGCPawnSystem#SetIsTPP
_G._UGC.SetIsTPP = function(PlayerPawn, IsTPP, bForce) end

---【废弃】已迁移到 UGCPlayerPawnSystem
---获取是否无敌
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return bool @是否无敌
---@see UGCPawnSystem#GetIsInvincible
_G._UGC.GetIsInvincible = function(PlayerPawn) end

---【废弃】已迁移到 UGCPlayerPawnSystem
---设置是否无敌
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@param IsInvincible bool @是否无敌
---@see UGCPawnSystem#SetIsInvincible
_G._UGC.SetIsInvincible = function(PlayerPawn, IsInvincible) end

---【废弃】已迁移到 UGCPlayerPawnSystem
---尝试进入跳伞状态
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@param CheckPawnState EPawnState[] @不允许进入跳伞的角色状态
---@param CanOpenParachuteHeight float @允许开伞高度
---@param ForceOpenParachuteHeight float @强制开伞高度
---@param CloseParachuteHeight float @关伞高度
---@param bParachuteAvatarNotShown bool @是否不显示伞包
---@see UGCPawnSystem#TryEnterParachuteState
_G._UGC.TryEnterParachuteState = function(PlayerPawn, CheckPawnState, CanOpenParachuteHeight, ForceOpenParachuteHeight, CloseParachuteHeight, bParachuteAvatarNotShown) end

---【废弃】已迁移到 UGCPlayerPawnSystem
---退出跳伞状态
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@see UGCPawnSystem#ExitParachuteState
_G._UGC.ExitParachuteState = function(PlayerPawn) end

---【废弃】已迁移到 UGCPlayerPawnSystem
---根据玩家角色的骨骼名称修改骨骼的显隐性
---生效范围：客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@param BoneName FName @骨骼名称
---@param bHide bool @true隐藏，false显示
---@see UGCPawnSystem#HideBoneByBoneName
_G._UGC.HideBoneByBoneName = function(PlayerPawn, BoneName, bHide) end

---【废弃】已迁移到 UGCPlayerPawnSystem
---切换玩家角色使用的全身骨骼体
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@param SkeletalMeshPath string @全身骨骼体路径
---@see UGCPawnSystem#ChangeAvatarMesh
_G._UGC.ChangeAvatarMesh = function(PlayerPawn, SkeletalMeshPath) end

---【废弃】已迁移到 UGCPlayerPawnSystem
---恢复玩家角色使用的全身骨骼体
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@see UGCPawnSystem#RecoverAvatarMesh
_G._UGC.RecoverAvatarMesh = function(PlayerPawn) end

---【废弃】已迁移到 UGCPlayerPawnSystem
---玩家死亡取消生成盒子
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@param bIsSkip bool @玩家是否取消生成死亡盒子
---@see UGCPawnSystem#SkipSpawnDeadTombBox
_G._UGC.SkipSpawnDeadTombBox = function(PlayerPawn, bIsSkip) end


--- UGCPersistEffectSystem.lua ---

---给指定拥有新技能组件的目标 Actor 添加技能
---生效范围：服务器
---@param TargetActor AActor @拥有新技能组件的目标Actor
---@param SkillClass UClass|string @技能蓝图类或蓝图路径
---@param OverrideApplyTime float @技能生效时长(可选，默认为技能类中配置的时长)
---@param Slot UGCGameplayTag|string|FGameplayTag @由Tag标识的技能槽位
---@return UPersistEffectSkill @技能对象
---@see UGCPersistEffectSystem#AddSkillByClass
_G._UGC.AddSkillByClass = function(TargetActor, SkillClass, OverrideApplyTime, Slot) end

---给指定拥有新技能组件的目标 Actor 移除技能
---生效范围：服务器
---@param TargetActor AActor @拥有新技能组件的目标 Actor
---@param SkillInatance UPersistEffectSkill @技能对象
---@return bool @是否移除成功
---@see UGCPersistEffectSystem#RemoveSkillInstance
_G._UGC.RemoveSkillInstance = function(TargetActor, SkillInatance) end

---从指定拥有新技能组件的目标 Actor 获取指定类型的技能
---生效范围：服务器&客户端
---@param TargetActor AActor @拥有新技能组件的目标Actor
---@param SkillClass UClass|string @技能蓝图类或蓝图路径,为空时获取所有技能
---@return UPersistEffectSkill[] @技能列表
---@see UGCPersistEffectSystem#GetSkillsByClass
_G._UGC.GetSkillsByClass = function(TargetActor, SkillClass) end

---从指定拥有新技能组件的目标 Actor 获取拥有指定 Tag 的技能
---生效范围：服务器&客户端
---@param TargetActor AActor @拥有新技能组件的目标Actor
---@param Tag UGCGameplayTag|string|FGameplayTag @需要获取的技能所包含的 Tag,为空时获取所有技能
---@return UPersistEffectSkill[] @技能列表
---@see UGCPersistEffectSystem#GetSkillsByTag
_G._UGC.GetSkillsByTag = function(TargetActor, Tag) end

---给指定拥有新技能组件的目标 Actor 添加 Buff
---生效范围：服务器
---@param TargetActor AActor @拥有新技能组件的目标 Actor
---@param BuffClass UClass|string @Buff 蓝图类或蓝图路径
---@param Causer AActor @Buff释放者（可选，默认为空）
---@param OverrideDuration float @技能生效时长（可选，默认为-1代表Buff类中配置的时长）
---@param StackNum int @Buff的堆叠层数（可选，默认为 1 层）
---@return UPersistEffectBuff @Buff对象
---@see UGCPersistEffectSystem#AddBuffByClass
_G._UGC.AddBuffByClass = function(TargetActor, BuffClass, Causer, OverrideDuration, StackNum) end

---给指定拥有新技能组件的目标 Actor 移除 Buff
---生效范围：服务器
---@param TargetActor AActor @拥有新技能组件的目标 Actor
---@param BuffClass UClass|string @Buff 蓝图类或蓝图路径
---@param RemoveNum int @Buff减少堆叠数量（可选，默认-1移除全部层）
---@param Causer AActor @筛选特定的释放者（可选，默认不筛选）
---@return bool @是否移除成功
---@see UGCPersistEffectSystem#RemoveBuffByClass
_G._UGC.RemoveBuffByClass = function(TargetActor, BuffClass, RemoveNum, Causer) end

---给指定拥有新技能组件的目标 Actor 移除包含某个 Tag 的 Buff
---生效范围：服务器
---@param TargetActor AActor @拥有新技能组件的目标 Actor
---@param Tag UGCGameplayTag|string|FGameplayTag @需要移除的 Buff 所包含的 Tag
---@param RemoveNum int @Buff 减少堆叠数量（可选，默认移除全部层）
---@param Causer AActor @筛选特定的释放者(可选，默认不筛选)
---@return bool @是否移除成功
---@see UGCPersistEffectSystem#RemoveBuffByTag
_G._UGC.RemoveBuffByTag = function(TargetActor, Tag, RemoveNum, Causer) end

---从指定拥有新技能组件的目标 Actor 获取指定类型的Buff
---生效范围：服务器&客户端
---@param TargetActor AActor @拥有新技能组件的目标Actor
---@param BuffClass UClass|string @Buff蓝图类或蓝图路径,为空时获取所有Buff
---@return UPersistEffectBuff[] @Buff列表
---@see UGCPersistEffectSystem#GetBuffsByClass
_G._UGC.GetBuffsByClass = function(TargetActor, BuffClass) end

---从指定拥有新技能组件的目标 Actor 获取拥有指定Tag的Buff
---生效范围：服务器&客户端
---@param TargetActor AActor @拥有新技能组件的目标Actor
---@param Tag UGCGameplayTag|string|FGameplayTag @需要获取的 Buff 所包含的 Tag,为空时获取所有Buff
---@return UPersistEffectBuff[] @Buff列表
---@see UGCPersistEffectSystem#GetBuffsByTag
_G._UGC.GetBuffsByTag = function(TargetActor, Tag) end

---检查指定拥有新技能组件的目标 Actor 是否包含某个 Tag 标识的状态
---生效范围：服务器&客户端
---@param TargetActor AActor @拥有新技能组件的目标 Actor
---@param DynamicStateTag UGCGameplayTag|string|FGameplayTag @需要检查的 Tag 标识的状态
---@return bool @是否拥有 Tag 标识的状态
---@see UGCPersistEffectSystem#HasDynamicState
_G._UGC.HasDynamicState = function(TargetActor, DynamicStateTag) end

---检查指定拥有新技能组件的目标 Actor 是否允许进入某个 Tag 标识的状态
---生效范围：服务器
---@param TargetActor AActor @拥有新技能组件的目标 Actor
---@param DynamicStateTag UGCGameplayTag|string|FGameplayTag @需要检查的 Tag 标识的状态
---@return bool @是否允许进入 Tag 标识的状态
---@see UGCPersistEffectSystem#AllowDynamicState
_G._UGC.AllowDynamicState = function(TargetActor, DynamicStateTag) end

---尝试让拥有新技能组件的目标 Actor 获取指定 Tag 标识的状态，多次获取同一个 Tag 会叠加计数
---生效范围：服务器
---@param TargetActor AActor @拥有新技能组件的目标 Actor
---@param DynamicStateTag UGCGameplayTag|string|FGameplayTag @需要添加的 Tag 标识的状态
---@return bool @是否成功
---@see UGCPersistEffectSystem#EnterDynamicState
_G._UGC.EnterDynamicState = function(TargetActor, DynamicStateTag) end

---尝试从拥有新技能组件的目标 Actor 移除指定 Tag 标识的状态
---生效范围：服务器
---@param TargetActor AActor @拥有新技能组件的目标 Actor
---@param DynamicStateTag UGCGameplayTag|string|FGameplayTag @需要移除的 Tag 标识的状态
---@return bool @是否有剩余的 Tag。若移除 Tag 的一次计数后还有剩余则返回 False，若全部没有剩余则返回 True
---@see UGCPersistEffectSystem#LeaveDynamicState
_G._UGC.LeaveDynamicState = function(TargetActor, DynamicStateTag) end

---将拥有新技能组件的目标 Actor 的 Tag 标识的状态移除并触发打断事件
---生效范围：服务器
---@param TargetActor AActor @拥有新技能组件的目标 Actor
---@param DynamicStateTag UGCGameplayTag|string|FGameplayTag @需要打断的 Tag 标识的状态
---@return bool @是否成功打断
---@see UGCPersistEffectSystem#InterruptDynamicState
_G._UGC.InterruptDynamicState = function(TargetActor, DynamicStateTag) end

---设置由 Tag 标识的状态的是否禁用，Actor 中 Tag 的禁用计数大于 0 时禁用生效
--- - bNewDisabled == True：将拥有新技能组件的目标 Actor 的一组 Tag 标识的状态进行打断，并为这一组 Tag 的禁用计数 +1
--- - bNewDisabled == false：将拥有新技能组件的目标 Actor 的一组 Tag 标识的状态禁用计数 -1
---生效范围：服务器
---@param TargetActor AActor @拥有新技能组件的目标 Actor
---@param DynamicStateTag UGCGameplayTag|string|FGameplayTag @需要增加或减少禁用的 Tag 标识的状态
---@param bNewDisabled bool @是否禁用
---@see UGCPersistEffectSystem#SetDynamicStateDisabled
_G._UGC.SetDynamicStateDisabled = function(TargetActor, DynamicStateTag, bNewDisabled) end

---重置被禁用的由 Tag 标识的状态，重置后目标 Actor 将允许进入这个 Tag 标识的状态
---生效范围：服务器
---@param TargetActor AActor @拥有新技能组件的目标 Actor
---@param DynamicStateTag UGCGameplayTag|string|FGameplayTag @需要增加或减少禁用的 Tag 标识的状态
---@see UGCPersistEffectSystem#ResetDynamicStateDisabled
_G._UGC.ResetDynamicStateDisabled = function(TargetActor, DynamicStateTag) end

---从拥有新技能组件的目标 Actor 上获取 PersistBaseComponent 组件
---生效范围：服务器
---@param TargetActor AActor @拥有新技能组件的目标 Actor
---@return UPersistBaseComponent @UPersistBaseComponent 组件
---@see UGCPersistEffectSystem#GetPersistBaseComponentByContent
_G._UGC.GetPersistBaseComponentByContent = function(TargetActor) end

---添加透视效果
---生效范围：客户端
---@param TargetCharacter ACharacter @被透视的角色或怪
---@param Causer AActor @透视的发起方
---@param Type EPEBuffOcclusionHighlightType @透视类型(仅Causer透视/Causer及其队友透视/所有人)
---@param Color FLinearColor @透视颜色
---@return int @透视ID，用于移除透视效果,<=0为无效值
---@see UGCPersistEffectSystem#AddOcclusionHighlight
_G._UGC.AddOcclusionHighlight = function(TargetCharacter, Causer, Type, Color) end

---移除透视效果
---生效范围：客户端
---@param WorldContextObject UObject @世界上下文对象
---@param OcclusionID int @透视ID，AddOcclusionHighlight函数的返回值, <=0为无效值
---@see UGCPersistEffectSystem#RemoveOcclusionHighlight
_G._UGC.RemoveOcclusionHighlight = function(WorldContextObject, OcclusionID) end


--- UGCPlayerControllerSystem.lua ---

---禁用摇杆触发疾跑
---生效范围：服务器&客户端
---@param PlayerController PlayerController @玩家控制器
---@see UGCPlayerControllerSystem#DisableJoyStickSprint
_G._UGC.DisableJoyStickSprint = function(PlayerController) end

---启用摇杆触发疾跑
---生效范围：服务器&客户端
---@param PlayerController PlayerController @玩家控制器
---@see UGCPlayerControllerSystem#EnableJoyStickSprint
_G._UGC.EnableJoyStickSprint = function(PlayerController) end

---通过 PlayerController 获取 TeamID
---生效范围：服务器&客户端
---@param PlayerController PlayerController @玩家控制器
---@return int @玩家队伍 ID
---@see UGCPlayerControllerSystem#GetTeamID
_G._UGC.GetTeamID = function(PlayerController) end

---获取玩家角色
---生效范围：服务器&客户端
---@param PlayerController PlayerController @玩家控制器
---@return ASTExtraBaseCharacter @玩家角色
---@see UGCPlayerControllerSystem#GetPlayerCharacter
_G._UGC.GetPlayerCharacter = function(PlayerController) end

---瞬移至坐标
---生效范围：服务器
---@param PlayerController PlayerController @玩家控制器
---@param X float @X坐标
---@param Y float @Y坐标
---@param Z float @Z坐标
---@see UGCPlayerControllerSystem#TeleportTo
_G._UGC.TeleportTo = function(PlayerController, X, Y, Z) end

---设置控制旋转
---生效范围：服务器&客户端
---@param PlayerController PlayerController @玩家控制器
---@param NewRotation Rotator @新旋转量 可使用Rotator.New(Roll,Pitch,Yaw)创建,结构{Roll=Roll, Pitch=Pitch, Yaw=Yaw}
---@see UGCPlayerControllerSystem#SetControlRotation
_G._UGC.SetControlRotation = function(PlayerController, NewRotation) end

---启用子弹尾迹特效
---生效范围：客户端
---@param PlayerController PlayerController @玩家控制器
---@see UGCPlayerControllerSystem#EnableBulletTrackEffect
_G._UGC.EnableBulletTrackEffect = function(PlayerController) end

---使玩家立刻进入游戏。首先设置PlayerController蓝图上的DelayNotifyBattleBeginPlay，设置之后在切换DS，或者进入游戏的两种情况下的loading图会延长，接着调用本接口，即可立刻跳过loading图进入游戏
---生效范围：服务器
---@param PlayerController PlayerController @玩家控制器
---@see UGCPlayerControllerSystem#NotifyBattleBeginPlay
_G._UGC.NotifyBattleBeginPlay = function(PlayerController) end

---判断是否为主控端
---生效范围：客户端&服务器
---@param InController AController @Pawn
---@return boolean @当前端是否为主控端
---@see UGCPlayerControllerSystem#IsLocalController
_G._UGC.IsLocalController = function(InController) end


--- UGCPlayerPawnSystem.lua ---

---是否在指定状态下
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@param PawnState EPawnState @角色状态
---@return bool
---@see UGCPlayerPawnSystem#HasPawnState
_G._UGC.HasPawnState = function(PlayerPawn, PawnState) end

---是否允许进入指定状态
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@param PawnState EPawnState @角色状态
---@return bool
---@see UGCPlayerPawnSystem#AllowPawnState
_G._UGC.AllowPawnState = function(PlayerPawn, PawnState) end

---切换 Pose 状态
---生效范围：客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@param PoseState ESTEPoseState @角色状态
---@return bool
---@see UGCPlayerPawnSystem#SwitchPoseState
_G._UGC.SwitchPoseState = function(PlayerPawn, PoseState) end

---进入指定状态
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@param PawnState EPawnState @角色状态
---@return bool
---@see UGCPlayerPawnSystem#EnterPawnState
_G._UGC.EnterPawnState = function(PlayerPawn, PawnState) end

---离开指定状态
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@param PawnState EPawnState @角色状态
---@return bool
---@see UGCPlayerPawnSystem#LeavePawnState
_G._UGC.LeavePawnState = function(PlayerPawn, PawnState) end

---禁用指定状态
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@param PawnState EPawnState @角色状态
---@param IsDisabled bool @是否禁用
---@see UGCPlayerPawnSystem#DisabledPawnState
_G._UGC.DisabledPawnState = function(PlayerPawn, PawnState, IsDisabled) end

---获取是否第一人称视角
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn
---@return bool @是不是 FPP 模式
---@see UGCPlayerPawnSystem#GetIsFPP
_G._UGC.GetIsFPP = function(PlayerPawn) end

---设置是否第一人称视角
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@param IsFPP bool @是否第一人称
---@param bForce bool @强制设置人称
---@return bool @设置是否成功
---@see UGCPlayerPawnSystem#SetIsFPP
_G._UGC.SetIsFPP = function(PlayerPawn, IsFPP, bForce) end

---获取是否第三人称视角
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn
---@return bool @是否第三人称
---@see UGCPlayerPawnSystem#GetIsTPP
_G._UGC.GetIsTPP = function(PlayerPawn) end

---设置是否第三人称视角
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@param IsTPP bool @是否第三人称
---@param bForce bool @强制设置 TPP 模式
---@return bool @设置是否成功
---@see UGCPlayerPawnSystem#SetIsTPP
_G._UGC.SetIsTPP = function(PlayerPawn, IsTPP, bForce) end

---获取是否无敌
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return bool @是否无敌
---@see UGCPlayerPawnSystem#GetIsInvincible
_G._UGC.GetIsInvincible = function(PlayerPawn) end

---设置是否无敌
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@param IsInvincible bool @是否无敌
---@see UGCPlayerPawnSystem#SetIsInvincible
_G._UGC.SetIsInvincible = function(PlayerPawn, IsInvincible) end

---尝试进入跳伞状态
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@param CheckPawnState EPawnState[] @不允许进入跳伞的角色状态
---@param CanOpenParachuteHeight float @允许开伞高度
---@param ForceOpenParachuteHeight float @强制开伞高度
---@param CloseParachuteHeight float @关伞高度
---@param bParachuteAvatarNotShown bool @是否不显示伞包
---@see UGCPlayerPawnSystem#TryEnterParachuteState
_G._UGC.TryEnterParachuteState = function(PlayerPawn, CheckPawnState, CanOpenParachuteHeight, ForceOpenParachuteHeight, CloseParachuteHeight, bParachuteAvatarNotShown) end

---退出跳伞状态
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@see UGCPlayerPawnSystem#ExitParachuteState
_G._UGC.ExitParachuteState = function(PlayerPawn) end

---根据玩家角色的骨骼名称修改骨骼的显隐性
---生效范围：客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@param BoneName FName @骨骼名称
---@param bHide bool @true隐藏，false显示
---@see UGCPlayerPawnSystem#HideBoneByBoneName
_G._UGC.HideBoneByBoneName = function(PlayerPawn, BoneName, bHide) end

---切换玩家角色使用的全身骨骼体
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@param SkeletalMeshPath string @全身骨骼体路径
---@see UGCPlayerPawnSystem#ChangeAvatarMesh
_G._UGC.ChangeAvatarMesh = function(PlayerPawn, SkeletalMeshPath) end

---恢复玩家角色使用的全身骨骼体
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@see UGCPlayerPawnSystem#RecoverAvatarMesh
_G._UGC.RecoverAvatarMesh = function(PlayerPawn) end

---玩家死亡取消生成盒子
---生效范围：服务器
---@param PlayerPawn PlayerPawn @玩家角色
---@param bIsSkip bool @玩家是否取消生成死亡盒子
---@see UGCPlayerPawnSystem#SkipSpawnDeadTombBox
_G._UGC.SkipSpawnDeadTombBox = function(PlayerPawn, bIsSkip) end

---获取角色骨骼里所有的PartTypeSocket
---生效范围：服务器&客户端
---@param Character ACharacter @角色
---@return UPartTypeSocket[] @PartTypeSocket列表
---@see UGCPlayerPawnSystem#GetPartTypeSockets
_G._UGC.GetPartTypeSockets = function(Character) end

---设置玩家的默认复活方式
---生效范围：服务器
---@param Method EUGCPlayerRespawnPointSelectionMethod @复活方式
---@param RespawnMethodInfo FVector @指定复活位置（仅选择复活方式为指定复活点生效）
---@see UGCPlayerPawnSystem#SetDefaultPlayerRespawnPointSelectionMethod
_G._UGC.SetDefaultPlayerRespawnPointSelectionMethod = function(Method, RespawnMethodInfo) end

---设置玩家默认的出生方式
---生效范围：服务器
---@param Method EUGCPlayerSpawnPointSelectionMethod @出生方式
---@param SpawnMethodInfo FVector|uint8 @出生点类型
---@param PlayerStartInfo bool @是否随机出生点ID
---@see UGCPlayerPawnSystem#SetDefaultPlayerSpawnPointSelectionMethod
_G._UGC.SetDefaultPlayerSpawnPointSelectionMethod = function(Method, SpawnMethodInfo, PlayerStartInfo) end

---复活单个角色
---生效范围：服务器
---@param PlayerKey int32 @PlayerKey
---@param RespawnDelayTime float @复活延时时间，默认为0
---@param IsDestoryAlivePawn bool @是否销毁当前未死亡的角色
---@param DestroyDelayTime float @销毁未死亡角色的延时时间，默认为0.01，销毁时间不能设为零
---@see UGCPlayerPawnSystem#RespawnPlayer
_G._UGC.RespawnPlayer = function(PlayerKey, RespawnDelayTime, IsDestoryAlivePawn, DestroyDelayTime) end

---复活所有角色
---生效范围：服务器
---@param RespawnDelayTime float @复活延时时间，默认为0
---@param IsDestroyAlivePawn bool @是否销毁当前未死亡的角色
---@param DestroyDelayTime float @销毁未死亡角色的延时时间，默认为0
---@see UGCPlayerPawnSystem#RespawnAllPlayers
_G._UGC.RespawnAllPlayers = function(RespawnDelayTime, IsDestroyAlivePawn, DestroyDelayTime) end

---设置救援队友是否能被打断
---生效范围：服务器
---@param InPawn PlayerPawn @角色
---@param bCanBeInterrupt bool @是否能被打断
---@param CanBeInterruptWhenOverRadius float @施救者可以移动的范围半径(传入的bCanBeInterrupt为true时这个变量才生效)
---@see UGCPlayerPawnSystem#SetRescueInterruptable
_G._UGC.SetRescueInterruptable = function(InPawn, bCanBeInterrupt, CanBeInterruptWhenOverRadius) end

---设置救援队友的时长
---生效范围：服务器
---@param InPawn PlayerPawn @角色
---@param RescueOtherDuration float @救援队友的时长
---@see UGCPlayerPawnSystem#SetRescueOtherDuration
_G._UGC.SetRescueOtherDuration = function(InPawn, RescueOtherDuration) end

---设置自救的冷却时间
---生效范围：服务器
---@param InPawn PlayerPawn @角色
---@param RescuingSelfCDTime float @救援队友的冷却时间
---@see UGCPlayerPawnSystem#SetRescuingSelfCDTime
_G._UGC.SetRescuingSelfCDTime = function(InPawn, RescuingSelfCDTime) end

---确认救援队友
---生效范围：服务器
---@param InPawn PlayerPawn @角色
---@param InTargetPawn PlayerPawn @救援对象
---@see UGCPlayerPawnSystem#ConfirmRescueOther
_G._UGC.ConfirmRescueOther = function(InPawn, InTargetPawn) end

---确认救援队友并将队友立即救起
---生效范围：服务器
---@param InPawn PlayerPawn @角色
---@param InTargetPawn PlayerPawn @救援对象
---@see UGCPlayerPawnSystem#ConfirmRescueOtherImmediately
_G._UGC.ConfirmRescueOtherImmediately = function(InPawn, InTargetPawn) end

---设置玩家倒地后立即死亡
---生效范围：服务器
---@param InPawn PlayerPawn @角色
---@param bIsDirectlyDie bool @是否倒地后立即死亡
---@see UGCPlayerPawnSystem#SetIsDirectlyDie
_G._UGC.SetIsDirectlyDie = function(InPawn, bIsDirectlyDie) end

---设置玩家描边
---生效范围：客户端
---@param InPawn PlayerPawn @角色
---@param bIsDrawOutline bool @是否描边
---@param OutlineThickness float @描边粗细
---@param OutlineColor FLinearColor @描边颜色
---@see UGCPlayerPawnSystem#DrawOutline
_G._UGC.DrawOutline = function(InPawn, bIsDrawOutline, OutlineThickness, OutlineColor) end

---添加透视效果
---生效范围：客户端
---@param TargetCharacter ACharacter @被透视的角色或怪
---@param Causer AActor @透视的发起方
---@param Type EPEBuffOcclusionHighlightType @透视类型(仅Causer透视/Causer及其队友透视/所有人)
---@param Color FLinearColor @透视颜色
---@return int @透视ID，用于移除透视效果,<=0为无效值
---@see UGCPlayerPawnSystem#AddOcclusionHighlight
_G._UGC.AddOcclusionHighlight = function(TargetCharacter, Causer, Type, Color) end

---移除透视效果
---生效范围：客户端
---@param WorldContextObject UObject @世界上下文对象
---@param OcclusionID int @透视ID，AddOcclusionHighlight函数的返回值, <=0为无效值
---@see UGCPlayerPawnSystem#RemoveOcclusionHighlight
_G._UGC.RemoveOcclusionHighlight = function(WorldContextObject, OcclusionID) end

---修改角色发出的声音音量
---生效范围：客户端
---@param InPawn PlayerPawn @角色
---@param Volume float @音量大小
---@see UGCPlayerPawnSystem#SetOutputBusVolume
_G._UGC.SetOutputBusVolume = function(InPawn, Volume) end


--- UGCPlayerStateSystem.lua ---

---是否存活
---生效范围：服务器
---@param PlayerKey int
---@return bool
---@see UGCPlayerStateSystem#IsAlive
_G._UGC.IsAlive = function(PlayerKey) end

---是否离开游戏（主动退出，非断线）
---生效范围：服务器
---@param PlayerKey int
---@return bool
---@see UGCPlayerStateSystem#IsExit
_G._UGC.IsExit = function(PlayerKey) end

---获取 VIP Level
---生效范围：服务器
---@param PlayerKey int
---@return int
---@see UGCPlayerStateSystem#GetUGCVIPLevel
_G._UGC.GetUGCVIPLevel = function(PlayerKey) end

---获取玩家的账号数据
---生效范围：服务器 & 客户端
---@param PlayerKey int
---@return FPlayerAccountInfo
---@see UGCPlayerStateSystem#GetPlayerAccountInfo
_G._UGC.GetPlayerAccountInfo = function(PlayerKey) end

---获取玩家的战斗数据
---生效范围：服务器
---@param PlayerKey int
---@return FPlayerBattleInfo
---@see UGCPlayerStateSystem#GetPlayerBattleInfo
_G._UGC.GetPlayerBattleInfo = function(PlayerKey) end

---保存玩家存档数据（存档数据在 PIE 下无法跨对局保存和读取）!!!!注意，不能在对局结算之后保存存档数据，在对局结算后调用此接口无法成功保存存档数据
---生效范围：服务器
---@param UID int @玩家 UID
---@param ArchiveData table @存档数据
---@return bool
---@see UGCPlayerStateSystem#SavePlayerArchiveData
_G._UGC.SavePlayerArchiveData = function(UID, ArchiveData) end

---获取玩家存档数据（存档数据在 PIE 下无法跨对局保存和读取）
---生效范围：服务器
---@param UID int @玩家 UID
---@return table @存档数据
---@see UGCPlayerStateSystem#GetPlayerArchiveData
_G._UGC.GetPlayerArchiveData = function(UID) end

---清理玩家存档数据（GM 指令，仅开发环境生效）
---生效范围：客户端
---@see UGCPlayerStateSystem#ClearPlayerArchiveData
_G._UGC.ClearPlayerArchiveData = function() end

---获取玩家账号性别
---生效范围：客户端
---@param PlatformGender int32 @从DS获取的玩家性别
---@param UID uint64 @玩家UID
---@return number @玩家账号性别，0 - 隐藏，1 - 男，2 - 女
---@see UGCPlayerStateSystem#GetPlayerPlatformGender
_G._UGC.GetPlayerPlatformGender = function(PlatformGender, UID) end

---获取 TeamID
---生效范围：服务器&客户端
---@param PlayerKey int
---@return int
---@see UGCPlayerStateSystem#GetTeamID
_G._UGC.GetTeamID = function(PlayerKey) end

---获取 64 位玩家 PlayerKey
---生效范围：服务器&客户端
---@param PlayerState PlayerState
---@return int64
---@see UGCPlayerStateSystem#GetPlayerKeyInt64
_G._UGC.GetPlayerKeyInt64 = function(PlayerState) end

---获取字符串玩家 PlayerKey
---生效范围：服务器&客户端
---@param PlayerState PlayerState
---@return FString
---@see UGCPlayerStateSystem#GetPlayerKey
_G._UGC.GetPlayerKey = function(PlayerState) end


--- UGCPrivilegeSystem.lua ---

---获取玩家特权 ID 信息列表，如果玩家没有特权 ID 信息或者在 PIE 环境下返回 nil
---生效范围：服务器
---@param UID int @玩家UID
---@return table @玩家特权ID信息列表，table = { [id1] = { Description = "" }, [id2] = { Description = "" }, [id3] = { Description = "" }, ... }
---@see UGCPrivilegeSystem#GetPlayerPrivilegesInformation
_G._UGC.GetPlayerPrivilegesInformation = function(UID) end

---判断玩家是否拥有特权，没有特权或者在 PIE 环境下返回 false
---生效范围：服务器
---@param UID int @玩家UID
---@return bool @玩家是否拥有特权
---@see UGCPrivilegeSystem#DoesPlayerHavePrivileges
_G._UGC.DoesPlayerHavePrivileges = function(UID) end

---给指定队友（不包含主控玩家自己）添加绿洲特权徽章UI标记
---生效范围：客户端
---@param PlayerState PlayerState @队友PlayerState
---@param NameColorHexStr string @玩家名字颜色
---@param bHideTeammatePositionItemName bool @是否隐藏队友标记名
---@see UGCPrivilegeSystem#AddPrivilegeEmblemFlagUI
_G._UGC.AddPrivilegeEmblemFlagUI = function(PlayerState, NameColorHexStr, bHideTeammatePositionItemName) end

---给指定队友（不包含主控玩家自己）移除绿洲特权徽章UI标记
---生效范围：客户端
---@param PlayerState PlayerState @队友PlayerState
---@see UGCPrivilegeSystem#RemovePrivilegeEmblemFlagUI
_G._UGC.RemovePrivilegeEmblemFlagUI = function(PlayerState) end


--- UGCProjectileSystem.lua ---

---生成抛体
---生效范围：服务器
---@param ProjectileSpawnInfo ProjectileSpawnInfo @抛体生成参数
---@return APVEProjectileBase @抛体对象实例
---@see UGCProjectileSystem#SpawnProjectile
_G._UGC.SpawnProjectile = function(ProjectileSpawnInfo) end

---获取抛体命中之后是否销毁
---生效范围：服务器&客户端
---@param Projectile APVEProjectileBase @抛体
---@return bool @是否命中后销毁
---@see UGCProjectileSystem#GetDestroyAfterHit
_G._UGC.GetDestroyAfterHit = function(Projectile) end

---设置抛体命中之后是否销毁
---生效范围：服务器
---@param Projectile APVEProjectileBase @抛体
---@param bNewDestroyAfterHit bool @是否销毁
---@see UGCProjectileSystem#SetDestroyAfterHit
_G._UGC.SetDestroyAfterHit = function(Projectile, bNewDestroyAfterHit) end

---获取抛体运动组件
---生效范围：服务器&客户端
---@param Projectile APVEProjectileBase @抛体
---@return bool @抛体运动组件
---@see UGCProjectileSystem#GetPMComp
_G._UGC.GetPMComp = function(Projectile) end

---设置抛体命中之后是否继续移动
---生效范围：服务器
---@param Projectile APVEProjectileBase @抛体
---@param bNeedUpdateImmide bool @是否更新组件速度
---@see UGCProjectileSystem#SetMoveAfterImpactWithNoLost
_G._UGC.SetMoveAfterImpactWithNoLost = function(Projectile, bNeedUpdateImmide) end

---停止前最后更新的组件
---生效范围：服务器&客户端
---@param Projectile APVEProjectileBase @抛体
---@return bool @最后更新的组件
---@see UGCProjectileSystem#GetLastUpdateCompBeforeStop
_G._UGC.GetLastUpdateCompBeforeStop = function(Projectile) end


--- UGCProjectileSystemV2.lua ---

---发射技能抛体
---生效范围：服务器
---@param ProjectileClass UClass @抛体类型
---@param Owner AActor @新生成抛体的所属对象
---@param Location FVector @生成坐标
---@param Direction FVector @初始方向
---@param Speed float @初始速度
---@param GravityScale float @初始重力系数
---@param DamageValue float @抛体的伤害值
---@param DamageType ERestrictedDamageType @抛体的伤害类型
---@return APESkillProjectileBase @抛体实例
---@see UGCProjectileSystemV2#CreateProjectile
_G._UGC.CreateProjectile = function(ProjectileClass, Owner, Location, Direction, Speed, GravityScale, DamageValue, DamageType) end

---设置抛体速度方向
---生效范围：服务器
---@param Projectile APESkillProjectileBase @抛体实例
---@param NewDirection FVector @新方向
---@see UGCProjectileSystemV2#SetDirection
_G._UGC.SetDirection = function(Projectile, NewDirection) end

---设置抛体速度大小
---生效范围：服务器
---@param Projectile APESkillProjectileBase @抛体实例
---@param NewSpeed float @新速度
---@see UGCProjectileSystemV2#SetSpeed
_G._UGC.SetSpeed = function(Projectile, NewSpeed) end

---设置抛体重力系数
---生效范围：服务器
---@param Projectile APESkillProjectileBase @抛体实例
---@param NewGravityScale float @新重力系数
---@see UGCProjectileSystemV2#SetGravityScale
_G._UGC.SetGravityScale = function(Projectile, NewGravityScale) end

---设置抛体伤害，会覆盖所有的伤害值，伤害方式会调整为常量
---生效范围：服务器
---@param Projectile APESkillProjectileBase @抛体实例
---@param NewDamage float @伤害值
---@see UGCProjectileSystemV2#SetDamage
_G._UGC.SetDamage = function(Projectile, NewDamage) end

---设置抛体目标
---生效范围：服务器
---@param Projectile APESkillProjectileBase @抛体实例
---@param NewTarget APawn @新的目标单位
---@see UGCProjectileSystemV2#SetTarget
_G._UGC.SetTarget = function(Projectile, NewTarget) end

---获取抛体移动组件
---生效范围：服务器
---@param Projectile APESkillProjectileBase @抛体实例
---@return UProjectileMovementComponent @抛体组件类
---@see UGCProjectileSystemV2#GetProjectileMovementComponent
_G._UGC.GetProjectileMovementComponent = function(Projectile) end

---获取抛体速度方向
---生效范围：服务器
---@param Projectile APESkillProjectileBase @抛体实例
---@return FVector @当前速度方向
---@see UGCProjectileSystemV2#GetDirection
_G._UGC.GetDirection = function(Projectile) end

---获取抛体速度大小
---生效范围：服务器
---@param Projectile APESkillProjectileBase @抛体实例
---@return float @新速度
---@see UGCProjectileSystemV2#GetSpeed
_G._UGC.GetSpeed = function(Projectile) end

---获取抛体重力系数
---生效范围：服务器
---@param Projectile APESkillProjectileBase @抛体实例
---@return float @新重力系数
---@see UGCProjectileSystemV2#GetGravityScale
_G._UGC.GetGravityScale = function(Projectile) end

---获取抛体目标
---生效范围：服务器
---@param Projectile APESkillProjectileBase @抛体实例
---@return APawn @新的目标单位
---@see UGCProjectileSystemV2#GetTarget
_G._UGC.GetTarget = function(Projectile) end


--- UGCRankSystem.lua ---

---查询段位分
---调用 UGCRankSystem.AddRanktProgress 后，会获取到新段位分
---例：开局 2000 积分，中途调用 UGCRankSystem.AddRanktProgress 增加 100 积分，再调用 UGCRankSystem.GetUGCRank 则得到 2100 积分
---详细使用流程参考 wiki (https://developer.gp.qq.com/wiki/#/lvzhou_duanwei.html)
---生效范围：服务器
---@param PlayerKey int @玩家 PlayerKey
---@return float @段位分
---@see UGCRankSystem#GetUGCRank
_G._UGC.GetUGCRank = function(PlayerKey) end

---修改段位分
---生效范围：服务器
---@param PlayerKey int @玩家 PlayerKey
---@param Count int @段位分变化值
---@see UGCRankSystem#AddRanktProgress
_G._UGC.AddRanktProgress = function(PlayerKey, Count) end

---查询当前玩法段位赛 ID
---生效范围：服务器
---@return int @游戏赛季 ID
---@see UGCRankSystem#GetUGCGameSeasonId
_G._UGC.GetUGCGameSeasonId = function() end


--- UGCSceneQueryUtility.lua ---

---使用射线执行一次环境查询（单个目标）
---@param WorldContextObject UObject @世界上下文对象
---@param Start FVector @射线起点
---@param End FVector @射线终点
---@param QueryType ESceneQueryType @环境查询类型
---@param ActorsToIgnore AActor[] @忽略的 Actor 列表（默认值：空）
---@param IgnoreSelf bool @是否忽略自身（默认值：true）
---@return bool, FHitResult @查询结果，是否找到
---@see UGCSceneQueryUtility#QueryByLineSingle
_G._UGC.QueryByLineSingle = function(WorldContextObject, Start, End, QueryType, ActorsToIgnore, IgnoreSelf) end

---使用射线执行一次环境查询（多个目标）
---@param WorldContextObject UObject @世界上下文对象
---@param Start FVector @射线起点
---@param End FVector @射线终点
---@param QueryType ESceneQueryType @环境查询类型
---@param ActorsToIgnore AActor[] @忽略的 Actor 列表（默认值：空）
---@param IgnoreSelf bool @是否忽略自身（默认值：true）
---@return bool, FHitResult[] @查询结果数组，是否找到
---@see UGCSceneQueryUtility#QueryByLineMulti
_G._UGC.QueryByLineMulti = function(WorldContextObject, Start, End, QueryType, ActorsToIgnore, IgnoreSelf) end

---使用球体执行一次环境查询（单个目标）
---@param WorldContextObject UObject @世界上下文对象
---@param Start FVector @射线起点
---@param End FVector @射线终点
---@param QueryType ESceneQueryType @环境查询类型
---@param Radius float @球体半径（默认值：100）
---@param ActorsToIgnore AActor[] @忽略的 Actor 列表（默认值：空）
---@param IgnoreSelf bool @是否忽略自身（默认值：true）
---@return bool, FHitResult @查询结果数组，是否找到
---@see UGCSceneQueryUtility#QueryBySphereSingle
_G._UGC.QueryBySphereSingle = function(WorldContextObject, Start, End, QueryType, Radius, ActorsToIgnore, IgnoreSelf) end

---使用球体执行一次环境查询（多个目标）
---@param WorldContextObject UObject @世界上下文对象
---@param Start FVector @射线起点
---@param End FVector @射线终点
---@param QueryType ESceneQueryType @环境查询类型
---@param Radius float @球体半径（默认值：100）
---@param ActorsToIgnore AActor[] @忽略的 Actor 列表（默认值：空）
---@param IgnoreSelf bool @是否忽略自身（默认值：true）
---@return bool, FHitResult[] @查询结果数组，是否找到
---@see UGCSceneQueryUtility#QueryBySphereMulti
_G._UGC.QueryBySphereMulti = function(WorldContextObject, Start, End, QueryType, Radius, ActorsToIgnore, IgnoreSelf) end

---使用盒子执行一次环境查询（单个目标）
---@param WorldContextObject UObject @世界上下文对象
---@param Start FVector @射线起点
---@param End FVector @射线终点
---@param QueryType ESceneQueryType @环境查询类型
---@param HalfSize FVector @各轴到盒子中心的距离（默认值：X = 25, Y = 25, Z = 25）
---@param Orientation FRotator @盒子朝向（默认值：Pitch = 0, Yaw = 0, Roll = 0）
---@param ActorsToIgnore AActor[] @忽略的 Actor 列表（默认值：空）
---@param IgnoreSelf bool @是否忽略自身（默认值：true）
---@return bool, FHitResult @查询结果数组，是否找到
---@see UGCSceneQueryUtility#QueryByBoxSingle
_G._UGC.QueryByBoxSingle = function(WorldContextObject, Start, End, QueryType, HalfSize, Orientation, ActorsToIgnore, IgnoreSelf) end

---使用盒子执行一次环境查询（多个目标）
---@param WorldContextObject UObject @世界上下文对象
---@param Start FVector @射线起点
---@param End FVector @射线终点
---@param QueryType ESceneQueryType @环境查询类型
---@param HalfSize FVector @各轴到盒子中心的距离（默认值：X = 25, Y = 25, Z = 25）
---@param Orientation FRotator @盒子朝向（默认值：Pitch = 0, Yaw = 0, Roll = 0）
---@param ActorsToIgnore AActor[] @忽略的 Actor 列表（默认值：空）
---@param IgnoreSelf bool @是否忽略自身（默认值：true）
---@return bool, FHitResult[] @查询结果数组，是否找到
---@see UGCSceneQueryUtility#QueryByBoxMulti
_G._UGC.QueryByBoxMulti = function(WorldContextObject, Start, End, QueryType, HalfSize, Orientation, ActorsToIgnore, IgnoreSelf) end

---使用胶囊执行一次环境查询（单个目标）
---@param WorldContextObject UObject @世界上下文对象
---@param Start FVector @胶囊起点
---@param End FVector @胶囊终点
---@param QueryType ESceneQueryType @环境查询类型
---@param Radius float @胶囊半径（默认值：100）
---@param HalfHeight float @胶囊高度（默认值：50）
---@param ActorsToIgnore AActor[] @忽略的 Actor 列表（默认值：空）
---@param IgnoreSelf bool @是否忽略自身（默认值：true）
---@return bool, FHitResult @查询结果数组，是否找到
---@see UGCSceneQueryUtility#QueryByCapsuleSingle
_G._UGC.QueryByCapsuleSingle = function(WorldContextObject, Start, End, QueryType, Radius, HalfHeight, ActorsToIgnore, IgnoreSelf) end

---使用胶囊执行一次环境查询（多个目标）
---@param WorldContextObject UObject @世界上下文对象
---@param Start FVector @胶囊起点
---@param End FVector @胶囊终点
---@param QueryType ESceneQueryType @环境查询类型
---@param Radius float @胶囊半径（默认值：100）
---@param HalfHeight float @胶囊高度（默认值：50）
---@param ActorsToIgnore AActor[] @忽略的 Actor 列表（默认值：空）
---@param IgnoreSelf bool @是否忽略自身（默认值：true）
---@return bool, FHitResult[] @查询结果数组，是否找到
---@see UGCSceneQueryUtility#QueryByCapsuleMulti
_G._UGC.QueryByCapsuleMulti = function(WorldContextObject, Start, End, QueryType, Radius, HalfHeight, ActorsToIgnore, IgnoreSelf) end

---使用球体检测重叠的Actor
---@param WorldContextObject UObject @世界上下文对象
---@param Position FVector @球体中心位置
---@param QueryType ESceneQueryType @环境查询类型
---@param Radius float @球体半径（默认值：100）
---@param ActorsToIgnore AActor[] @忽略的 Actor 列表（默认值：空）
---@param ActorClassFilter UClass @Actor类型过滤器（默认值：nil）
---@param OutActors AActor[] @输出的Actor数组（如果为nil则创建新数组）
---@return bool, AActor[] @是否找到重叠的Actor，重叠的Actor数组
---@see UGCSceneQueryUtility#QueryOverlapActorsBySphere
_G._UGC.QueryOverlapActorsBySphere = function(WorldContextObject, Position, QueryType, Radius, ActorsToIgnore, ActorClassFilter, OutActors) end

---返回所有跟Box沿射线移动扫过区域碰撞物体的碰撞信息，只查询指定对象类型
---@param WorldContext UObject @世界上下文对象
---@param Start FVector @射线检测起点
---@param End FVector @射线检测终点
---@param HalfSize FVector @Box边的半长尺寸
---@param Orientation FRotator @Box的朝向
---@param ObjectTypes EObjectTypeQuery[] @要检测的对象类型数组
---@param bTraceComplex bool @true为复杂碰撞检测，false为简单碰撞检测
---@param ActorsToIgnore AActor[] @需要忽略的Actor列表
---@param DrawDebugType EDrawDebugTrace @绘制调试类型
---@param OutHits FHitResult[] @存储所有碰撞结果
---@param bIgnoreSelf bool @是否忽略自身
---@param TraceColor FLinearColor @未命中时的调试线颜色
---@param TraceHitColor FLinearColor @命中时的调试线颜色
---@param DrawTime float @绘制时间
---@return bool, FHitResult[] @是否检测到碰撞，碰撞结果数组
---@see UGCSceneQueryUtility#QueryByBoxMultiForObjects
_G._UGC.QueryByBoxMultiForObjects = function(WorldContextObject, Start, End, HalfSize, Orientation, ObjectTypes, bTraceComplex, ActorsToIgnore, DrawDebugType, OutHits, bIgnoreSelf, TraceColor, TraceHitColor, DrawTime) end

---在指定位置和半径的球体范围内检测所有重叠的Actor对象
---@param WorldContextObject UObject @世界上下文对象
---@param Finder AActor @检测发起者，不被检测
---@param Origin FVector @球体中心位置
---@param Radius float @球体半径
---@param Channel ECollisionChannel @碰撞通道，默认为ECollisionChannel.ECC_WorldDynamic
---@return FHitResult[] @碰撞结果数组
---@see UGCSceneQueryUtility#QueryOverlapActorsBySphereWithFinder
_G._UGC.QueryOverlapActorsBySphereWithFinder = function(WorldContextObject, Finder, Origin, Radius, Channel) end

---检测从起点到终点之间所有阻挡物体的碰撞信息
---@param WorldContextObject UObject @世界上下文对象
---@param Start FVector @射线检测起点
---@param End FVector @射线检测终点
---@param OutHits FHitResult[] @存储所有碰撞结果
---@param IgnoreActors AActor[] @需要忽略的Actor列表
---@param TraceChannels ECollisionChannel[] @需要检测的碰撞通道数组
---@return bool, FHitResult[] @是否检测到碰撞，碰撞结果数组
---@see UGCSceneQueryUtility#QueryBlocksByChannel
_G._UGC.QueryBlocksByChannel = function(WorldContextObject, Start, End, OutHits, IgnoreActors, TraceChannels) end


--- UGCSimpleCharacterSystem.lua ---

---获取当前血量
---生效范围：服务器&客户端
---@param SimpleCharacter ASTExtraSimpleCharacterBase @小动物/ ASTExtraSimpleCharacter @怪物 
---@return float @血量
---@see UGCSimpleCharacterSystem#GetHealth
_G._UGC.GetHealth = function(SimpleCharacter) end

---设置当前血量（不会超过血量最大值）
---生效范围：服务器
---@param SimpleCharacter ASTExtraSimpleCharacterBase @小动物/ ASTExtraSimpleCharacter @怪物
---@param Health float @血量
---@see UGCSimpleCharacterSystem#SetHealth
_G._UGC.SetHealth = function(SimpleCharacter, Health) end

---获取当前最大血量
---生效范围：服务器&客户端
---@param SimpleCharacter ASTExtraSimpleCharacterBase @小动物/ ASTExtraSimpleCharacter @怪物
---@return float @血量
---@see UGCSimpleCharacterSystem#GetHealthMax
_G._UGC.GetHealthMax = function(SimpleCharacter) end

---设置当前最大血量（当前血量不会随之变大，但如果超过最大血量，则会变小）
---生效范围：服务器
---@param SimpleCharacter ASTExtraSimpleCharacterBase @小动物/ ASTExtraSimpleCharacter @怪物
---@param HealthMax float @最大血量
---@see UGCSimpleCharacterSystem#SetHealthMax
_G._UGC.SetHealthMax = function(SimpleCharacter, HealthMax) end

---获取移动速度系数
---生效范围：服务器&客户端
---@param SimpleCharacter ASTExtraSimpleCharacterBase @小动物/ ASTExtraSimpleCharacter @怪物
---@return float @移动系数
---@see UGCSimpleCharacterSystem#GetSpeedScale
_G._UGC.GetSpeedScale = function(SimpleCharacter) end

---设置移动速度系数
---生效范围：服务器
---@param SimpleCharacter ASTExtraSimpleCharacterBase @小动物/ ASTExtraSimpleCharacter @怪物
---@param SpeedScale float @移动系数
---@see UGCSimpleCharacterSystem#SetSpeedScale
_G._UGC.SetSpeedScale = function(SimpleCharacter, SpeedScale) end

---获取是否无敌
---生效范围：服务器&客户端
---@param SimpleCharacter ASTExtraSimpleCharacterBase @小动物/ ASTExtraSimpleCharacter @怪物
---@return bool @是否无敌
---@see UGCSimpleCharacterSystem#IsInvincible
_G._UGC.IsInvincible = function(SimpleCharacter) end

---设置是否无敌
---生效范围：服务器
---@param SimpleCharacter ASTExtraSimpleCharacterBase @小动物/ ASTExtraSimpleCharacter @怪物
---@param IsInvincible bool @是否无敌
---@see UGCSimpleCharacterSystem#SetInvincible
_G._UGC.SetInvincible = function(SimpleCharacter, IsInvincible) end

---获取是否存活
---生效范围：服务器&客户端
---@param SimpleCharacter ASTExtraSimpleCharacterBase @小动物/ ASTExtraSimpleCharacter @怪物
---@return bool @是否存活
---@see UGCSimpleCharacterSystem#IsAlive
_G._UGC.IsAlive = function(SimpleCharacter) end


--- UGCSkillManagerSystem.lua ---

---【废弃】请使用 UGCPersistEffectSystem
---获取技能组件
---生效范围：服务器&客户端
---@param Actor Actor @Actor 对象
---@return SkillManagerComponent @技能组件
---@see UGCSkillManagerSystem#GetSkillManagerComponent
_G._UGC.GetSkillManagerComponent = function(Actor) end

---【废弃】请使用 UGCPersistEffectSystem
---使用技能（技能列表中，技能需配置 SET_KEY_DOWN 事件触发）
---生效范围：服务器&客户端
---@param Actor Actor @Actor 对象
---@param SkillName string @技能短名
---@see UGCSkillManagerSystem#UseSkill
_G._UGC.UseSkill = function(Actor, SkillName) end

---【废弃】请使用 UGCPersistEffectSystem
---停止技能
---生效范围：服务器&客户端
---@param Actor Actor @Actor 对象
---@param SkillName string @技能短名
---@see UGCSkillManagerSystem#StopSkill
_G._UGC.StopSkill = function(Actor, SkillName) end

---【废弃】请使用 UGCPersistEffectSystem
---使用技能（自定义触发事件类型）
---生效范围：服务器&客户端
---@param Actor Actor @Actor 对象
---@param SkillName string @技能短名
---@param EventType UTSkillEventType @事件类型
---@see UGCSkillManagerSystem#TriggerSkillEvent
_G._UGC.TriggerSkillEvent = function(Actor, SkillName, EventType) end

---【废弃】请使用 UGCPersistEffectSystem
---根据技能路径使用技能（技能列表中，技能需配置 SET_KEY_DOWN 事件触发）
---生效范围：服务器&客户端
---@param Actor Actor @Actor 对象
---@param SkillPath string @技能完整路径
---@see UGCSkillManagerSystem#UseSkillByPath
_G._UGC.UseSkillByPath = function(Actor, SkillPath) end

---【废弃】请使用 UGCPersistEffectSystem
---根据技能路径停止技能
---生效范围：服务器&客户端
---@param Actor Actor @Actor 对象
---@param SkillPath string @技能完整路径
---@see UGCSkillManagerSystem#StopSkillByPath
_G._UGC.StopSkillByPath = function(Actor, SkillPath) end

---【废弃】请使用 UGCPersistEffectSystem
---生效范围：服务器&客户端
---@param Actor Actor @Actor 对象
---@param SkillPath string @技能完整路径
---@param EventType UTSkillEventType @事件类型
---@see UGCSkillManagerSystem#TriggerSkillEventByPath
_G._UGC.TriggerSkillEventByPath = function(Actor, SkillPath, EventType) end

---【废弃】请使用 UGCPersistEffectSystem
---停止所有技能
---生效范围：服务器
---@param Actor Actor @Actor 对象
---@see UGCSkillManagerSystem#StopAllSkill
_G._UGC.StopAllSkill = function(Actor) end

---【废弃】请使用 UGCPersistEffectSystem
---添加技能
---生效范围：服务器
---@param Actor Actor @Actor 对象
---@param SkillClassPath string @技能完整路径
---@see UGCSkillManagerSystem#AddSkill
_G._UGC.AddSkill = function(Actor, SkillClassPath) end

---【废弃】请使用 UGCPersistEffectSystem
---移除技能
---生效范围：服务器
---@param Actor Actor @Actor 对象
---@param SkillClassPath string @技能完整路径
---@see UGCSkillManagerSystem#RemoveSkill
_G._UGC.RemoveSkill = function(Actor, SkillClassPath) end

---【废弃】请使用 UGCPersistEffectSystem
---当前是否有技能在执行
---生效范围：服务器&客户端
---@param Actor Actor @Actor 对象
---@return bool @是否有技能在执行
---@see UGCSkillManagerSystem#IsSkillRunning
_G._UGC.IsSkillRunning = function(Actor) end

---【废弃】请使用 UGCPersistEffectSystem
---获取技能冷却
---生效范围：服务器
---@param Actor Actor @Actor 对象
---@param SkillPath string @技能完整路径
---@return float @技能冷却时间
---@see UGCSkillManagerSystem#GetSkillCD
_G._UGC.GetSkillCD = function(Actor, SkillPath) end

---【废弃】请使用 UGCPersistEffectSystem
---激活技能
---生效范围：服务器
---@param Actor Actor @Actor 对象
---@param SkillPath string @技能完整路径
---@param NewActive bool @技能状态
---@see UGCSkillManagerSystem#SetSkillActive
_G._UGC.SetSkillActive = function(Actor, SkillPath, NewActive) end

---【废弃】请使用 UGCPersistEffectSystem
---向技能抛出一个字符串类型的事件
---生效范围：服务器
---@param Actor Actor @Actor 对象
---@param SkillPath string @技能完整路径
---@param EventString string @字符串事件
---@see UGCSkillManagerSystem#TriggerStringEvent
_G._UGC.TriggerStringEvent = function(Actor, SkillPath, EventString) end

---【废弃】请使用 UGCPersistEffectSystem
---向技能抛出一个预定义的事件
---生效范围：服务器
---@param Actor Actor @Actor 对象
---@param SkillPath string @技能完整路径
---@param EventType UAESkillEvent @预定义事件
---@see UGCSkillManagerSystem#TriggerUAEEvent
_G._UGC.TriggerUAEEvent = function(Actor, SkillPath, EventType) end


--- UGCSoundMangerSystem.lua ---

---播放 2D 音效
---生效范围：客户端
---@param AKEvent UAkAudioEvent @音效资源（通过 UE.LoadObject(SoundPath) 获取）
---@return int @ 音效 ID
---@see UGCSoundManagerSystem#PlaySound2D
_G._UGC.PlaySound2D = function(AKEvent) end

---在指定位置播放音效
---生效范围：客户端
---@param AKEvent UAkAudioEvent @音效资源（通过 UE.LoadObject(SoundPath) 获取），需要导入音效时选 3D
---@param Location Vector @位置
---@param Orientation Rotator @旋转 可使用 Rotator.New(Roll,Pitch,Yaw) 创建,结构 {Roll=Roll, Pitch=Pitch, Yaw=Yaw}
---@return int @ 音效 ID
---@see UGCSoundManagerSystem#PlaySoundAtLocation
_G._UGC.PlaySoundAtLocation = function(AKEvent, Location, Orientation) end

---依附于 Actor 播放音效
---生效范围：客户端
---@param AKEvent UAkAudioEvent @音效资源（通过 UE.LoadObject(SoundPath) 获取）
---@param AttachedActor Actor @依附的 Actor
---@param StopWhenAttachedToDestroyed bool @依附的 Actor 销毁时是否停止音效播放
---@return int @ 音效 ID
---@see UGCSoundManagerSystem#PlaySoundAttachActor
_G._UGC.PlaySoundAttachActor = function(AKEvent, AttachedActor, StopWhenAttachedToDestroyed) end

---停止全部音效
---生效范围：客户端
---@see UGCSoundManagerSystem#StopAllSound
_G._UGC.StopAllSound = function() end

---停止指定 Actor 上的所有音效
---生效范围：客户端
---@param Actor Actor @指定的Actor
---@see UGCSoundManagerSystem#StopSoundByActor
_G._UGC.StopSoundByActor = function(Actor) end

---停止指定 ID 的音效
---生效范围：客户端
---@param ID int @音效 ID
---@see UGCSoundManagerSystem#StopSoundByID
_G._UGC.StopSoundByID = function(ID) end


--- UGCTeamSystem.lua ---

---【废弃】获取队伍组件
---生效范围：服务器
---@return TeamModeComponent @队伍组件
---@see UGCTeamSystem#GetTeamComponent
_G._UGC.GetTeamComponent = function() end

---改变玩家 TeamID
---生效范围：服务器
---@param PlayerKey int @玩家 PlayerKey
---@param TeamID int @队伍 ID
---@see UGCTeamSystem#ChangePlayerTeamID
_G._UGC.ChangePlayerTeamID = function(PlayerKey, TeamID) end

---根据TeamID获取对应队伍里所有的玩家UID
---生效范围：服务器
---@param TeamID int @队伍 ID
---@return int[] @UID 列表
---@see UGCTeamSystem#GetUIDsByTeamID
_G._UGC.GetUIDsByTeamID = function(TeamID) end

---根据TeamID获取对应队伍里所有的玩家PlayerKey，PlayerKey需要客户端连上DS后，才会被初始化，若在客户端连上DS前调用该接口，返回的PlayerKey列表不准确
---生效范围：服务器
---@param TeamID int @队伍 ID
---@param bReturnAsLuaTable bool @是否以LuaTable返回
---@return int[] @PlayerKey 列表
---@see UGCTeamSystem#GetPlayerKeysByTeamID
_G._UGC.GetPlayerKeysByTeamID = function(TeamID, bReturnAsLuaTable) end

---根据 TeamID 获取对应队伍里所有的假人玩家 AIPlayerKey，PlayerKey需要客户端连上DS后，才会被初始化，若在客户端连上DS前调用该接口，返回的PlayerKey列表不准确
---生效范围：服务器
---@param TeamID int @队伍 ID
---@return int[] @PlayerKey 列表
---@see UGCTeamSystem#GetAIPlayerKeysByTeamID
_G._UGC.GetAIPlayerKeysByTeamID = function(TeamID) end

---根据TeamID获取对应队伍里所有的玩家PlayerController
---生效范围：服务器
---@param TeamID int @队伍 ID
---@return ASTExtraPlayerController[] @PlayerController 列表
---@see UGCTeamSystem#GetPlayerControllersByTeamID
_G._UGC.GetPlayerControllersByTeamID = function(TeamID) end

---根据TeamID获取对应队伍里所有的玩家PlayerPawn
---生效范围：服务器&客户端
---@param TeamID int @队伍 ID
---@return PlayerPawn[] @PlayerPawn 列表
---@see UGCTeamSystem#GetPlayerPawnsByTeamID
_G._UGC.GetPlayerPawnsByTeamID = function(TeamID) end

---根据TeamID获取对应队伍里所有的玩家PlayerState
---生效范围：服务器&客户端
---@param TeamID int @队伍 ID
---@return ASTExtraPlayerState[] @PlayerState 列表
---@see UGCTeamSystem#GetPlayerStatesByTeamID
_G._UGC.GetPlayerStatesByTeamID = function(TeamID) end

---【废弃】请使用 UGCTeamSystem.GetLobbyTeammateUIDsByUID
---根据玩家的UID获取其大厅里组队的成员 UID 列表
---生效范围：服务器
---@param UID int @玩家 UID
---@return int[] @玩家 UID 列表
---@see UGCTeamSystem#GetLobbyTeamUIDsByUID
_G._UGC.GetLobbyTeamUIDsByUID = function(UID) end

---根据玩家的UID获取其大厅里组队的成员 UID 列表
---生效范围：服务器
---@param UID int @玩家 UID
---@return int[] @玩家 UID 列表
---@see UGCTeamSystem#GetLobbyTeammateUIDsByUID
_G._UGC.GetLobbyTeammateUIDsByUID = function(UID) end

---根据玩家的UID获取其大厅里组队的成员 UID 列表。跟 UGCTeamSystem.GetLobbyTeammateUIDsByUID 不同的是，此接口会返回动态组队（UGCTeamSystem.InviteToJoinLobbyTeam、UGCTeamSystem.RequestToJoinLobbyTeam）的成员 UID 列表，而 UGCTeamSystem.GetLobbyTeammateUIDsByUID 以及其他接口只会返回从大厅进入战斗对局那一刻的该玩家在大厅组队的成员 UID 列表。
---生效范围：客户端
---@param UID int @玩家 UID
---@return int[] @玩家 UID 列表
---@see UGCTeamSystem#GetDynamicLobbyTeammateUIDsByUID
_G._UGC.GetDynamicLobbyTeammateUIDsByUID = function(UID) end

---【废弃】请使用 UGCTeamSystem.GetLobbyTeammatePlayerKeysByPlayerKey
---根据玩家的 PlayerKey 获取其大厅里组队的成员 PlayerKey 列表，PlayerKey需要客户端连上DS后，才会被初始化，若在客户端连上DS前调用该接口，返回的PlayerKey列表不准确
---生效范围：服务器
---@param PlayerKey int @玩家 PlayerKey
---@return int[] @PlayerKey 列表
---@see UGCTeamSystem#GetLobbyTeamKeysByPlayerKey
_G._UGC.GetLobbyTeamKeysByPlayerKey = function(PlayerKey) end

---根据玩家的 PlayerKey 获取其大厅里组队的成员 PlayerKey 列表，PlayerKey需要客户端连上DS后，才会被初始化，若在客户端连上DS前调用该接口，返回的PlayerKey列表不准确
---生效范围：服务器
---@param PlayerKey int @玩家 PlayerKey
---@return int[] @PlayerKey 列表
---@see UGCTeamSystem#GetLobbyTeammatePlayerKeysByPlayerKey
_G._UGC.GetLobbyTeammatePlayerKeysByPlayerKey = function(PlayerKey) end

---邀请玩家加入（我的）大厅队伍
---生效范围：客户端
---@param InviteeUID int @被邀请玩家 UID
---@see UGCTeamSystem#InviteToJoinLobbyTeam
_G._UGC.InviteToJoinLobbyTeam = function(InviteeUID) end

---响应加入大厅队伍的邀请
---生效范围：客户端
---@param ResponseOfBeingInvitedToJoinLobby EResponseOfBeingInvitedToJoinLobby @被邀请加入大厅队伍的响应类型：EResponseOfBeingInvitedToJoinLobby
---@param InviteToJoinLobbyTeamToken table @邀请到大厅队伍的 Token
---@see UGCTeamSystem#RespondToInvitingToJoinLobbyTeam
_G._UGC.RespondToInvitingToJoinLobbyTeam = function(ResponseOfBeingInvitedToJoinLobby, InviteToJoinLobbyTeamToken) end

---请求加入大厅队伍
---生效范围：客户端
---@param TeamMemberUID int @大厅队伍中的玩家 UID
---@see UGCTeamSystem#RequestToJoinLobbyTeam
_G._UGC.RequestToJoinLobbyTeam = function(TeamMemberUID) end

---响应被加入大厅队伍的请求
---生效范围：客户端
---@param ResponseOfBeingRequestedToJoinLobby EResponseOfBeingRequestedToJoinLobby @被请求加入大厅队伍的响应类型：EResponseOfBeingRequestedToJoinLobby
---@param RequestToJoinLobbyTeamToken table @请求加入大厅队伍的 Token
---@see UGCTeamSystem#RespondToRequestingToJoinLobbyTeam
_G._UGC.RespondToRequestingToJoinLobbyTeam = function(ResponseOfBeingRequestedToJoinLobby, RequestToJoinLobbyTeamToken) end

---获取所有队伍的 ID
---生效范围：服务器
---@return int[] @TeamID 列表
---@see UGCTeamSystem#GetTeamIDs
_G._UGC.GetTeamIDs = function() end

---获取所有玩家信息列表
---生效范围：服务器
---@param bWithOB? bool @是否包含 OB
---@return int[] @玩家信息列表
---@see UGCTeamSystem#GetPlayerList
_G._UGC.GetPlayerList = function(bWithOB) end

---【废弃】请使用 UGCTeamSystem.GetTeamSizeByTeamID
---获取队伍中的玩家数量
---生效范围：服务器
---@param TeamID int @队伍 ID
---@return int @玩家数量
---@see UGCTeamSystem#GetTeamSizeByID
_G._UGC.GetTeamSizeByID = function(TeamID) end

---获取队伍中的玩家数量
---生效范围：服务器
---@param TeamID int @队伍 ID
---@return int @玩家数量
---@see UGCTeamSystem#GetTeamSizeByTeamID
_G._UGC.GetTeamSizeByTeamID = function(TeamID) end

---通过队伍编号获取队长PlayerKey列表（每个在大厅点击开始游戏的玩家都会被设置为队长，例如四人匹配，队伍里只有一个队长，三人匹配，再随机匹配一个队友，三人里面点击开始游戏的是队长，随机匹配的那个队友也是队长，属于他自己那个小队的队长）
---生效范围：服务器
---@param TeamID int @队伍 ID
---@return int[] @队长PlayerKey
---@see UGCTeamSystem#GetTeamLeaderKeyByTeamID
_G._UGC.GetTeamLeaderKeyByTeamID = function(TeamID) end

---通过玩家PlayerKey查询身份
---生效范围：服务器
---@param PlayerKey int @玩家 PlayerKey
---@return bool @是否是队长
---@see UGCTeamSystem#GetIsLeaderOrNotByPlayerKey
_G._UGC.GetIsLeaderOrNotByPlayerKey = function(PlayerKey) end

---获取所有队友的的PlayerState
---生效范围：客户端
---@param bExcludeSelf bool @是否排除玩家自身
---@return ASTExtraPlayerState[]
---@see UGCTeamSystem#GetAllTeammatePlayerState
_G._UGC.GetAllTeammatePlayerState = function(bExcludeSelf) end

---获取指定PlayerKey队友的的PlayerState
---生效范围：客户端
---@param PlayerKey int @玩家 PlayerKey
---@return ASTExtraPlayerState
---@see UGCTeamSystem#GetTeammatePlayerStateByPlayerKey
_G._UGC.GetTeammatePlayerStateByPlayerKey = function(PlayerKey) end

---判断TeamID是否合法
---生效范围：服务器
---@param TeamID int @TeamID
---@return ASTExtraPlayerState
---@see UGCTeamSystem#IsTeamIDValid
_G._UGC.IsTeamIDValid = function(TeamID) end

---根据PlayerKey获取队伍ID
---生效范围：服务器&客户端
---@param PlayerKey int @玩家 PlayerKey
---@return int @队伍 ID
---@see UGCTeamSystem#GetTeamIDByPlayerKey
_G._UGC.GetTeamIDByPlayerKey = function(PlayerKey) end


--- UGCTimerUtility.lua ---

---创建 Lua 计时器
--- 1. TimeOffset > 0，则 TimeOffset 单位是秒。
--- 2. TimeOffset == 0，遇到 tick 就会执行。
--- 3. TimeOffset < 0，是负数如 -N 的话，会在间隔 N 帧后执行第一次。如果传入了 InitDelay，则此条略过，按下面 InitDelay 参数说明来执行：
--- 	a) 如果 InitDelay ~= nil(即传入 InitDelay 参数)，则计时器会在 InitDelay 秒后执行第一次；后面根据 TimeOffset 的设置，循环调用。
--- 	b) 如果 InitDelay == 0，则 InsertTimer 时，会立即执行第一次；后面根据 TimeOffset 的设置，循环调用。
---		c) 如果 InitDelay == nil(即未传入 InitDelay 参数)，则会在 TimeOffset 后，执行第一次；后面根据 TimeOffset 的设置，循环调用。
---生效范围：服务器&客户端
---@param TimeOffset number @间隔时间
---@param Callback function @回调函数
---@param bLoop boolean @是否循环
---@param TimerName string @计时器名称
---@param InitDelay number @第一次执行延迟时间
---@param bLog boolean @是否记录日志
---@param bCoroutine boolean @是否是协程
---@return UGCLuaTimerInstance @创建的计时器实例
---@see UGCTimerUtility#CreateLuaTimer
_G._UGC.CreateLuaTimer = function(TimeOffset, Callback, bLoop, TimerName, InitDelay, bLog, bCoroutine) end

---移除 Lua 计时器
---生效范围：服务器&客户端
---@param TimerInstance UGCLuaTimerInstance @计时器实例
---@see UGCTimerUtility#RemoveLuaTimer
_G._UGC.RemoveLuaTimer = function(TimerInstance) end

---根据名称移除 Lua 计时器
---生效范围：服务器&客户端
---@param TimerName string @计时器名称
---@see UGCTimerUtility#RemoveLuaTimerByName
_G._UGC.RemoveLuaTimerByName = function(TimerName) end

---根据名称判断 Lua 计时器是否存在
---生效范围：服务器&客户端
---@param TimerName string @计时器名称
---@return bool @是否存在
---@see UGCTimerUtility#IsLuaTimerExistByName
_G._UGC.IsLuaTimerExistByName = function(TimerName) end

---设置 UE 计时器
---生效范围：服务器&客户端
---@param CallbackFunction LuaFunction @Lua 回调函数
---@param Time Float @定时时长
---@param IsLooping bool @是否循环
---@return FTimerHandle, ULuaSingleDelegate @计时器句柄，计时器回调
---@see UGCTimerUtility#CreateUETimer
_G._UGC.CreateUETimer = function(CallbackFunction, Time, IsLooping) end

---移除 UE 计时器
---生效范围：服务器&客户端
---@param TimerHandle FTimerHandle @计时器句柄
---@see UGCTimerUtility#RemoveUETimer
_G._UGC.RemoveUETimer = function(TimerHandle) end


--- UGCVehicleCommonSystem.lua ---

---设置载具最大血量
---本接口不会自动改变载具血量，游戏逻辑中改变载具血量时（比如收到伤害、载具维修等）会考虑载具最大血量
---生效范围：服务器
---@param Vehicle ASTExtraVehicleBase @载具
---@param MaxHP float @最大血量
---@see UGCVehicleCommonSystem#SetVehicleHPMax
_G._UGC.SetVehicleHPMax = function(Vehicle, MaxHP) end

---设置载具血量
---生效范围：服务器
---@param Vehicle ASTExtraVehicleBase @载具
---@param HP float @血量
---@see UGCVehicleCommonSystem#SetVehicleHP
_G._UGC.SetVehicleHP = function(Vehicle, HP) end

---设置载具油量（按照百分比设置）
---生效范围：服务器
---@param Vehicle ASTExtraVehicleBase @载具
---@param FuelPercent float @油量百分比
---@see UGCVehicleCommonSystem#SetVehicleFuelPercent
_G._UGC.SetVehicleFuelPercent = function(Vehicle, FuelPercent) end

---获得载具最大血量
---生效范围：服务器&客户端
---@param Vehicle ASTExtraVehicleBase @载具
---@return float @载具最大血量
---@see UGCVehicleCommonSystem#GetVehicleHPMax
_G._UGC.GetVehicleHPMax = function(Vehicle) end

---获得载具当前血量
---生效范围：服务器&客户端
---@param Vehicle ASTExtraVehicleBase @载具
---@return float @载具当前血量
---@see UGCVehicleCommonSystem#GetVehicleHP
_G._UGC.GetVehicleHP = function(Vehicle) end

---获得载具最大油量
---生效范围：服务器&客户端
---@param Vehicle ASTExtraVehicleBase @载具
---@return float @载具最大油量
---@see UGCVehicleCommonSystem#GetVehicleFuelMax
_G._UGC.GetVehicleFuelMax = function(Vehicle) end

---获得当前油耗系数
---生效范围：服务器&客户端
---@param Vehicle ASTExtraVehicleBase @载具
---@return float @当前油耗系数
---@see UGCVehicleCommonSystem#GetVehicleFuelConsumeFactor
_G._UGC.GetVehicleFuelConsumeFactor = function(Vehicle) end

---获得当前油量
---生效范围：服务器&客户端
---@param Vehicle ASTExtraVehicleBase @载具
---@return float @当前油量
---@see UGCVehicleCommonSystem#GetVehicleFuel
_G._UGC.GetVehicleFuel = function(Vehicle) end

---获得当前是否不耗油
---生效范围：服务器&客户端
---@param Vehicle ASTExtraVehicleBase @载具
---@return bool @当前是否不耗油
---@see UGCVehicleCommonSystem#IsDontConsumeFuel
_G._UGC.IsDontConsumeFuel = function(Vehicle) end

---获得当前是否不受到伤害
---生效范围：服务器&客户端
---@param Vehicle ASTExtraVehicleBase @载具
---@return bool @当前是否不受到伤害
---@see UGCVehicleCommonSystem#IsDontDamage
_G._UGC.IsDontDamage = function(Vehicle) end

---获得轮胎血量
---生效范围：服务器&客户端
---@param Vehicle ASTExtraVehicleBase @载具
---@param WheelIndex int32 @轮胎 ID（从 1 开始）
---@return float @载具轮子血量
---@see UGCVehicleCommonSystem#GetWheelHP
_G._UGC.GetWheelHP = function(Vehicle, WheelIndex) end

---设置轮胎血量
---生效范围：服务器
---@param Vehicle ASTExtraVehicleBase @载具
---@param WheelIndex int32 @轮胎 ID（从 1 开始）
---@param HP float @载具轮子血量
---@return bool @设置是否成功
---@see UGCVehicleCommonSystem#SetWheelHP
_G._UGC.SetWheelHP = function(Vehicle, WheelIndex, HP) end


--- UGCVehicleSeatSystem.lua ---

---在目标座位上没有乘客时更换乘客座位
---生效范围：客户端&服务器
---@param Vehicle ASTExtraVehicleBase @载具
---@param Passenger ASTExtraBaseCharacter @乘客
---@param SeatIndex int32 @座位 ID
---@see UGCVehicleSeatSystem#ChangePassengerSeat
_G._UGC.ChangePassengerSeat = function(Vehicle, Passenger, SeatIndex) end

---在目标座位上有乘客时更换乘客座位
---生效范围：服务器
---@param Vehicle ASTExtraVehicleBase @载具
---@param Passenger ASTExtraBaseCharacter @乘客
---@param SeatIndex int32 @座位 ID
---@see UGCVehicleSeatSystem#ForceChangePassengerSeat
_G._UGC.ForceChangePassengerSeat = function(Vehicle, Passenger, SeatIndex) end

---获得载具座位个数
---生效范围：服务器&客户端
---@param Vehicle ASTExtraVehicleBase @载具
---@return int32 @载具座位个数
---@see UGCVehicleSeatSystem#GetSeatNum
_G._UGC.GetSeatNum = function(Vehicle) end

---获得空闲的载具座位个数
---生效范围：服务器&客户端
---@param Vehicle ASTExtraVehicleBase @载具
---@return int32 @空闲的载具座位个数
---@see UGCVehicleSeatSystem#GetAvailableSeatNum
_G._UGC.GetAvailableSeatNum = function(Vehicle) end

---获得对应座位的乘客
---生效范围：服务器&客户端
---@param Vehicle ASTExtraVehicleBase @载具
---@param SeatIndex int32 @座位 ID
---@return ASTExtraBaseCharacter @对应座位的乘客
---@see UGCVehicleSeatSystem#GetPassenger
_G._UGC.GetPassenger = function(Vehicle, SeatIndex) end

---获得对应座位是否空着
---生效范围：服务器&客户端
---@param Vehicle ASTExtraVehicleBase @载具
---@param SeatIndex int32 @座位 ID
---@return bool @对应座位是否空着
---@see UGCVehicleSeatSystem#IsSeatIndexAvailable
_G._UGC.IsSeatIndexAvailable = function(Vehicle, SeatIndex) end

---获得指定乘客的座位 ID
---生效范围：服务器&客户端
---@param Vehicle ASTExtraVehicleBase @载具
---@param Passenger ASTExtraBaseCharacter @乘客
---@param GetBySocket bool @BySocket
---@return int32 @指定乘客的座位 ID
---@see UGCVehicleSeatSystem#GetCharacterSeatIndex
_G._UGC.GetCharacterSeatIndex = function(Vehicle, Passenger, GetBySocket) end

---获得司机
---生效范围：服务器&客户端
---@param Vehicle ASTExtraVehicleBase @载具
---@return ASTExtraBaseCharacter @司机
---@see UGCVehicleSeatSystem#GetDriver
_G._UGC.GetDriver = function(Vehicle) end

---获得所有乘客
---生效范围：服务器&客户端
---@param Vehicle ASTExtraVehicleBase @载具
---@return ASTExtraBaseCharacter[] @所有乘客
---@see UGCVehicleSeatSystem#GetPassengers
_G._UGC.GetPassengers = function(Vehicle) end

---获得所有空闲座位的 Index
---生效范围：服务器&客户端
---@param Vehicle ASTExtraVehicleBase @载具
---@return int32[] @所有空闲座位的索引
---@see UGCVehicleSeatSystem#GetAvailableSeatIndexs
_G._UGC.GetAvailableSeatIndexs = function(Vehicle) end

---座位上是否可以探头
---生效范围：服务器&客户端
---@param Vehicle ASTExtraVehicleBase @载具
---@param SeatIndex int32 @座位 ID
---@return bool @是否可以探头
---@see UGCVehicleSeatSystem#CanLeanOut
_G._UGC.CanLeanOut = function(Vehicle, SeatIndex) end

---移除指定座位上对应 ID 的车载武器
---需要这个座位原来也配置了载具武器，且这个载具武器不在使用中
---生效范围：服务器
---@param Vehicle ASTExtraVehicleBase @载具
---@param SeatIndex int32 @座位 ID
---@param WeaponIndex int32 @车载武器 ID
---@see UGCVehicleSeatSystem#RemoveVehicleWeapon
_G._UGC.RemoveVehicleWeapon = function(Vehicle, SeatIndex, WeaponIndex) end

---将座位武器库中的武器装备到座位武器孔上
---需要这个座位原来也配置了载具武器，且这个载具武器不在使用中
---生效范围：服务器
---@param Vehicle ASTExtraVehicleBase @载具
---@param SeatIndex int32 @座位 ID
---@param WeaponIndex int32 @车载武器 ID
---@param WeaponIndexSupport int32 @武器库武器 ID
---@see UGCVehicleSeatSystem#AddVehicleWeaponFromSupportKit
_G._UGC.AddVehicleWeaponFromSupportKit = function(Vehicle, SeatIndex, WeaponIndex, WeaponIndexSupport) end

---设置当前座位上的车载武器是否能使用
---需要这个座位原来也配置了载具武器，且乘客正在该座位上
---生效范围：服务器
---@param Vehicle ASTExtraVehicleBase @载具
---@param SeatIndex int32 @座位 ID
---@param bControlVehicleWeapon bool @是否能控制车载武器
---@see UGCVehicleSeatSystem#SetPassengerVehicleWeapon
_G._UGC.SetPassengerVehicleWeapon = function(Vehicle, SeatIndex, bControlVehicleWeapon) end


--- UGCVehicleSystem.lua ---

---【废弃】请使用 UGCVehicleSystem.SpawnVehicleNew
---生成载具
---生效范围：服务器
---@param VehicleID int @载具表ID
---@param Location Vector @生成位置
---@param Rotation Rotator @旋转
---@param IsForce bool @是否无视碰撞强行生成
---@return ASTExtraVehicleBase @载具
---@see UGCVehicleSystem#SpawnVehicle
_G._UGC.SpawnVehicle = function(VehicleID, Location, Rotation, IsForce) end

---进入载具
---仅限普通玩家控制的角色（Character）可以用
---生效范围：服务器&客户端
---@param Pawn ASTExtraBaseCharacter @普通玩家
---@param Vehicle ASTExtraVehicleBase @载具
---@param SeatType ESTExtraVehicleSeatType @座位类型
---@param IsForce bool @是否无视距离和阻挡
---@see UGCVehicleSystem#EnterVehicle
_G._UGC.EnterVehicle = function(Pawn, Vehicle, SeatType, IsForce) end

---离开载具
---仅限普通玩家控制的角色可以用
---生效范围：服务器&客户端
---@param Pawn ASTExtraBaseCharacter @普通玩家
---@see UGCVehicleSystem#ExitVehicle
_G._UGC.ExitVehicle = function(Pawn) end

---获取载具的座位数量
---生效范围：服务器&客户端
---@param Vehicle ASTExtraVehicleBase @载具
---@return int @载具的座位数量
---@see UGCVehicleSystem#GetVehicleSeatCount
_G._UGC.GetVehicleSeatCount = function(Vehicle) end

---获取载具座位上的乘客列表（包括司机）
---生效范围：服务器&客户端
---@param Vehicle ASTExtraVehicleBase @对应的载具
---@return ASTExtraBaseCharacter[] @载具上的乘客们（包括司机）
---@see UGCVehicleSystem#GetVehicleSeatOccupiers
_G._UGC.GetVehicleSeatOccupiers = function(Vehicle) end

---获取载具对应 SeatIndex 编号的座位类型
---生效范围：服务器&客户端
---@param Vehicle ASTExtraVehicleBase @载具
---@param SeatIndex int @座位编号(从1开始)
---@return ESTExtraVehicleSeatType @载具座位类型
---@see UGCVehicleSystem#GetVehicleSeatType
_G._UGC.GetVehicleSeatType = function(Vehicle, SeatIndex) end

---获取 SeatIndex 编号获取对应座位上的乘客 Pawn
---生效范围：服务器&客户端
---@param Vehicle ASTExtraVehicleBase @载具
---@param SeatIndex int @座位编号（从 1 开始）
---@return ASTExtraBaseCharacter @对应乘客，如果没有则返回 nil
---@see UGCVehicleSystem#GetOccupierBySeatIndex
_G._UGC.GetOccupierBySeatIndex = function(Vehicle, SeatIndex) end

---使用蓝图路径生成载具
---不要在 Spawn 之后立马修改载具位置，等载具落地停稳后再修改，不然位置修改会失败（如果有类似需求，建议直接创建在对应点）
---生效范围：服务器
---@param VehicleBlueprintPath string @载具蓝图路径，格式类似 /Game/Arts_PlayerBluePrints/Vehicle/VH_Buggy/BP_VH_Buggy.BP_VH_Buggy_C
---@param Location Vector @生成位置
---@param Rotation Rotator @旋转
---@param SnapFloor bool @是否贴地
---@param IsForce bool @是否无视碰撞强行生成
---@return ASTExtraVehicleBase @载具
---@see UGCVehicleSystem#SpawnVehicleNew
_G._UGC.SpawnVehicleNew = function(VehicleBlueprintPath, Location, Rotation, SnapFloor, IsForce) end

---乘客进入载具
---仅限普通玩家控制的角色可以用
---生效范围：服务器
---@param Character ASTExtraBaseCharacter @乘客
---@param Vehicle ASTExtraVehicleBase @载具
---@param SeatType ESTExtraVehicleSeatType @座位类型
---@param IsForce bool @是否无视距离和阻挡
---@return bool @是否成功
---@see UGCVehicleSystem#CharacterEnterVehicle
_G._UGC.CharacterEnterVehicle = function(Character, Vehicle, SeatType, IsForce) end

---乘客离开当前所在载具
---仅限普通玩家控制的角色可以用
---生效范围：服务器
---@param Character ASTExtraBaseCharacter @乘客
---@see UGCVehicleSystem#CharacterLeaveVehicle
_G._UGC.CharacterLeaveVehicle = function(Character) end

---传送载具
---不要在 Spawn 之后立马传送载具，等载具落地停稳后再传送，不然传送会失败（如果有类似需求，建议直接创建在对应点）
---生效范围：服务器
---@param Vehicle ASTExtraVehicleBase @载具
---@param Location Vector @位置
---@param Rotator Rotator @旋转
---@see UGCVehicleSystem#TeleportVehicleTo
_G._UGC.TeleportVehicleTo = function(Vehicle, Location, Rotator) end

---获得载具当前速度(单位是cm/s)
---生效范围：服务器&客户端
---@param Vehicle ASTExtraVehicleBase @载具
---@return float @载具当前速度
---@see UGCVehicleSystem#GetForwardSpeed
_G._UGC.GetForwardSpeed = function(Vehicle) end

---载具是否静止
---生效范围：服务器&客户端
---@param Vehicle ASTExtraVehicleBase @载具
---@return bool @载具是否静止
---@see UGCVehicleSystem#IsStoped
_G._UGC.IsStoped = function(Vehicle) end

---载具引擎是否启动
---生效范围：服务器&客户端
---@param Vehicle ASTExtraVehicleBase @载具
---@return bool @载具引擎是否启动
---@see UGCVehicleSystem#IsEngineStarted
_G._UGC.IsEngineStarted = function(Vehicle) end

---获得当前载具健康状态
---生效范围：服务器&客户端
---@param Vehicle ASTExtraVehicleBase @载具
---@return ESTExtraVehicleHealthState @载具当前健康状态
---@see UGCVehicleSystem#GetVehicleHealthState
_G._UGC.GetVehicleHealthState = function(Vehicle) end

---摧毁载具
---生效范围：服务器
---@param Vehicle ASTExtraVehicleBase @载具
---@see UGCVehicleSystem#DestroySelf
_G._UGC.DestroySelf = function(Vehicle) end

---重生载具
---生效范围：服务器
---@param Vehicle ASTExtraVehicleBase @载具
---@see UGCVehicleSystem#Respawn
_G._UGC.Respawn = function(Vehicle) end

---指定座位上是否有人
---生效范围：服务器&客户端
---@param Vehicle ASTExtraVehicleBase @载具
---@param SeatIndex int32 @座位 ID
---@return bool @指定座位上是否有人
---@see UGCVehicleSystem#GetSeatState
_G._UGC.GetSeatState = function(Vehicle, SeatIndex) end

---获得载具座位个数
---生效范围：服务器&客户端
---@param Vehicle ASTExtraVehicleBase @载具
---@return int32 @载具座位个数
---@see UGCVehicleSystem#GetSeatNum
_G._UGC.GetSeatNum = function(Vehicle) end

---获得轮胎数量
---生效范围：服务器&客户端
---@param Vehicle ASTExtraVehicleBase @载具
---@return int32 @载具轮子数量
---@see UGCVehicleSystem#GetWheelNum
_G._UGC.GetWheelNum = function(Vehicle) end

---获得轮胎是否可以被摧毁
---生效范围：服务器
---@param Vehicle ASTExtraVehicleBase @载具
---@param WheelIndex int32 @轮胎 ID（从 1 开始）
---@return bool @轮胎是否可以被摧毁
---@see UGCVehicleSystem#IsWheelDamageable
_G._UGC.IsWheelDamageable = function(Vehicle, WheelIndex) end

---设置轮胎是否可以被摧毁
---生效范围：服务器
---@param Vehicle ASTExtraVehicleBase @载具
---@param WheelIndex int32 @轮胎ID（从1开始）
---@param Damageable bool @是否可以被摧毁
---@see UGCVehicleSystem#SetWheelDamageable
_G._UGC.SetWheelDamageable = function(Vehicle, WheelIndex, Damageable) end

---车载武器停止攻击
---仅限驾驶位车载武器生效
---生效范围：客户端
---@param Vehicle ASTExtraVehicleBase @载具
---@param VehicleWeapon AVehicleShootWeapon @车载武器
---@see UGCVehicleSystem#StopFireVehicleWeapon
_G._UGC.StopFireVehicleWeapon = function(Vehicle, VehicleWeapon) end

---车载武器开始攻击
---仅限驾驶位车载武器生效
---生效范围：客户端
---@param Vehicle ASTExtraVehicleBase @载具
---@param VehicleWeapon AVehicleShootWeapon @车载武器
---@param Character ASTExtraBaseCharacter @攻击者(传入 nil 视为 Driver)
---@see UGCVehicleSystem#StartFireVehicleWeapon
_G._UGC.StartFireVehicleWeapon = function(Vehicle, VehicleWeapon, Character) end

---获得指定座位上指定 ID 的武器实例
---武器 ID 指载具蓝图中，座位上配置的武器序号
---生效范围：服务器&客户端
---@param Vehicle ASTExtraVehicleBase @载具
---@param SeatIndex int32 @座位ID（从 1 开始）
---@param WeaponID int32 @武器ID（从 1 开始）
---@return AVehicleShootWeapon @武器实例
---@see UGCVehicleSystem#GetVehicleWeapon
_G._UGC.GetVehicleWeapon = function(Vehicle, SeatIndex, WeaponID) end

---获得所有车载武器的列表
---生效范围：服务器&客户端
---@param Vehicle ASTExtraVehicleBase @载具
---@return AVehicleShootWeapon[] @武器列表
---@see UGCVehicleSystem#GetAllVehicleWeaponList
_G._UGC.GetAllVehicleWeaponList = function(Vehicle) end

---暂停播放车载音乐
---生效范围：服务器
---@param Vehicle ASTExtraVehicleBase @载具
---@see UGCVehicleSystem#StopMusic
_G._UGC.StopMusic = function(Vehicle) end

---获得载具类型
---生效范围：服务器&客户端
---@param Vehicle ASTExtraVehicleBase @载具
---@return ESTExtraVehicleType @载具类型
---@see UGCVehicleSystem#GetVehicleType
_G._UGC.GetVehicleType = function(Vehicle) end

---载具拉起手刹
---仅在主控端（驾驶员端）调用有效
---生效范围：客户端
---@param Vehicle ASTExtraVehicleBase @载具
---@see UGCVehicleSystem#StartBrake
_G._UGC.StartBrake = function(Vehicle) end

---载具放下手刹
---仅在主控端（驾驶员端）调用有效
---生效范围：客户端
---@param Vehicle ASTExtraVehicleBase @载具
---@see UGCVehicleSystem#StopBrake
_G._UGC.StopBrake = function(Vehicle) end

---获得载具是否能够加速
---生效范围：服务器&客户端
---@param Vehicle ASTExtraVehicleBase @载具
---@return bool @载具是否能够加速
---@see UGCVehicleSystem#CanDriverBoosting
_G._UGC.CanDriverBoosting = function(Vehicle) end

---载具加速
---生效范围：客户端
---@param Vehicle ASTExtraVehicleBase @载具
---@see UGCVehicleSystem#StartBoosting
_G._UGC.StartBoosting = function(Vehicle) end

---载具取消加速
---生效范围：客户端
---@param Vehicle ASTExtraVehicleBase @载具
---@see UGCVehicleSystem#StopBoosting
_G._UGC.StopBoosting = function(Vehicle) end

---是否能按喇叭
---生效范围：服务器
---@param Vehicle ASTExtraVehicleBase @载具
---@return bool @是否能按喇叭
---@see UGCVehicleSystem#CanDriverUsingHorn
_G._UGC.CanDriverUsingHorn = function(Vehicle) end

---载具长按喇叭（按下）
---生效范围：客户端
---@param Vehicle ASTExtraVehicleBase @载具
---@see UGCVehicleSystem#StartHorn
_G._UGC.StartHorn = function(Vehicle) end

---载具长按喇叭（抬起）
---生效范围：客户端
---@param Vehicle ASTExtraVehicleBase @载具
---@see UGCVehicleSystem#StopHorn
_G._UGC.StopHorn = function(Vehicle) end

---载具前进/后退
---需要在驾驶员所在客户端每帧调用
---生效范围：客户端
---@param Vehicle ASTExtraVehicleBase @载具
---@param Throttle float @取值范围[-1,1]，负值代表后退，正值代表前进
---@see UGCVehicleSystem#MoveForward
_G._UGC.MoveForward = function(Vehicle, Throttle) end

---驾驶员是否可以操控载具
---生效范围：服务器&客户端
---@param Vehicle ASTExtraVehicleBase @载具
---@return bool @是否可以操控载具
---@see UGCVehicleSystem#CanDrive
_G._UGC.CanDrive = function(Vehicle) end

---播放车载音乐
---注意，武装载具不支持车载音乐功能
---生效范围：服务器&客户端
---@param Vehicle ASTExtraVehicleBase @载具
---@param MusicIndex int32 @曲目ID（取值范围[1,8]）
---@see UGCVehicleSystem#PlayMusic
_G._UGC.PlayMusic = function(Vehicle, MusicIndex) end

---获取载具的基础类型
---生效范围：服务器&客户端
---@param Vehicle ASTExtraVehicleBase @载具
---@return ESTExtraVehicleBaseType @载具基础类型
---@see UGCVehicleSystem#GetVehicleBaseType
_G._UGC.GetVehicleBaseType = function(Vehicle) end

---修改空气阻力的倍率
---生效范围：服务器
---@param Vehicle ASTExtraVehicleBase @载具
---@param Scale float @空气阻力的修改倍率
---@see UGCVehicleSystem#ModifyWheeledVehicleDragCoefficientScale
_G._UGC.ModifyWheeledVehicleDragCoefficientScale = function(Vehicle, Scale) end

---修改引擎最大转速的倍率
---生效范围：服务器
---@param Vehicle ASTExtraVehicleBase @载具
---@param Scale float @引擎最大转速的修改倍率
---@see UGCVehicleSystem#ModifyWheeledVehicleMaxRPMScale
_G._UGC.ModifyWheeledVehicleMaxRPMScale = function(Vehicle, Scale) end

---修改引擎扭矩的倍率
---生效范围：服务器
---@param Vehicle ASTExtraVehicleBase @载具
---@param Scale float @引擎扭矩的修改倍率
---@see UGCVehicleSystem#ModifyWheeledVehicleTorqueScale
_G._UGC.ModifyWheeledVehicleTorqueScale = function(Vehicle, Scale) end

---用自定义倍率刹车
---生效范围：服务器
---@param Vehicle ASTExtraVehicleBase @载具
---@param Scale float @自定义刹车倍率
---@see UGCVehicleSystem#BrakeInCustomizeScale
_G._UGC.BrakeInCustomizeScale = function(Vehicle, Scale) end

---通过 PlayerController 获取 Vehicle
---生效范围：服务器&客户端
---@param PlayerController APlayerController @对应的玩家控制器
---@return ASTExtraVehicleBase @对应的载具
---@see UGCVehicleSystem#GetVehicleByPlayerController
_G._UGC.GetVehicleByPlayerController = function(PlayerController) end


--- UGCVoiceSystem.lua ---

---获取 Voice 组件
---生效范围：客户端
---@return UGVoiceInterface @对应语音管理类的指针
---@see UGCVoiceManagerSystem#GetGVoiceInterface
_G._UGC.GetGVoiceInterface = function() end

---获取玩家的语音房间 MemberID
---生效范围：服务器
---@param PlayerKey int @角色的 PlayerKey
---@return int @角色语音房间的 MemberID
---@see UGCVoiceManagerSystem#GetPlayerMemberID
_G._UGC.GetPlayerMemberID = function(PlayerKey) end

---加入语音房间
---RoomKey 为语音房间唯一标识，可由自己进行拼接
---生效范围：客户端
---@param RoomKey string @语音房间 Key
---@see UGCVoiceManagerSystem#JoinVoiceRoom
_G._UGC.JoinVoiceRoom = function(RoomKey) end

---退出 UGC 语音房间
---生效范围：客户端
---@see UGCVoiceManagerSystem#QuitVoiceRoom
_G._UGC.QuitVoiceRoom = function() end

---获取当前房间 RoomKey
---生效范围：客户端
---@return string @语音房间 Key
---@see UGCVoiceManagerSystem#GetVoiceRoomKey
_G._UGC.GetVoiceRoomKey = function() end

---设置全局语音生效范围
---生效范围：客户端
---@param Radius int @全局语音半径（单位：cm）
---@see UGCVoiceManagerSystem#SetGlobalVoiceRadius
_G._UGC.SetGlobalVoiceRadius = function(Radius) end

---开启/关闭语音房间喇叭
---生效范围：客户端
---@param IsEnable bool @开启或者关闭喇叭
---@see UGCVoiceManagerSystem#SetVoiceRoomSoundEnable
_G._UGC.SetVoiceRoomSoundEnable = function(IsEnable) end

---开启/关闭语音房间麦克风
---生效范围：客户端
---@param IsEnable bool @开启或者关闭麦克风
---@see UGCVoiceManagerSystem#SetVoiceRoomMicphoneEnable
_G._UGC.SetVoiceRoomMicphoneEnable = function(IsEnable) end

---开启/关闭全局语音喇叭
---生效范围：客户端
---@param IsEnable bool @开启或者关闭喇叭
---@see UGCVoiceManagerSystem#SetGlobalVoiceSoundEnable
_G._UGC.SetGlobalVoiceSoundEnable = function(IsEnable) end

---开启/关闭 全局语音麦克风
---生效范围：客户端
---@param IsEnable bool @开启或者关闭麦克风
---@see UGCVoiceManagerSystem#SeGlobalVoiceMicrophoneEnable
_G._UGC.SeGlobalVoiceMicrophoneEnable = function(IsEnable) end

---设置语音房间指定玩家语音屏蔽（静音）状态
---生效范围：客户端
---@param MemberID int @当前房间要被屏蔽的玩家的 UID
---@param IsMute bool @是否屏蔽
---@see UGCVoiceManagerSystem#SetVoiceRoomPlayerMuteState
_G._UGC.SetVoiceRoomPlayerMuteState = function(MemberID, IsMute) end

---设置全局房间指定玩家语音屏蔽（静音）状态
---生效范围：客户端
---@param MemberID int @当前房间要被屏蔽的玩家的 MemberID
---@param IsMute bool @是否屏蔽
---@see UGCVoiceManagerSystem#SetGlobalVoicePlayerMuteState
_G._UGC.SetGlobalVoicePlayerMuteState = function(MemberID, IsMute) end

---获得语音房间声音（喇叭）开关状态
---生效范围：客户端
---@return bool @当前房间喇叭状态
---@see UGCVoiceManagerSystem#IsVoiceRoomSoundEnable
_G._UGC.IsVoiceRoomSoundEnable = function() end

---获得语音房间麦克风开关状态
---生效范围：客户端
---@return bool @当前房间麦克风状态
---@see UGCVoiceManagerSystem#IsVoiceRoomMicrophoneEnable
_G._UGC.IsVoiceRoomMicrophoneEnable = function() end

---获得全局语音声音（喇叭）开关状态
---生效范围：客户端
---@return bool @当前房间喇叭状态
---@see UGCVoiceManagerSystem#IsGlobalVoiceSoundEnable
_G._UGC.IsGlobalVoiceSoundEnable = function() end

---获得全局语音麦克风开关状态
---生效范围：客户端
---@return bool @当前房间麦克风状态
---@see UGCVoiceManagerSystem#IsGlobalVoiceMicrophoneEnable
_G._UGC.IsGlobalVoiceMicrophoneEnable = function() end

---加入全局语音房间（依赖于全局语音房间的某个范围可听可说,区域语音，包厢等等）
---生效范围：客户端
---@param GlobalVoiceRoomId int @区域小房间的 index
---@see UGCVoiceManagerSystem#JoinGlobalVoiceRoom
_G._UGC.JoinGlobalVoiceRoom = function(GlobalVoiceRoomId) end

---退出全局语音房间（区域语音，包厢等等）
---生效范围：客户端
---@see UGCVoiceManagerSystem#QuitGlobalVoiceRoom
_G._UGC.QuitGlobalVoiceRoom = function() end

---关闭文明语音检测和 lbs 小号限制
---生效范围：客户端
---@see UGCVoiceManagerSystem#CloseCivilVoiceDetect
_G._UGC.CloseCivilVoiceDetect = function() end


--- UGCWeaponManagerSystem.lua ---

---获取武器管理组件
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return UWeaponManagerComponent @武器管理组件
---@see UGCWeaponManagerSystem#GetWeaponManagerComponent
_G._UGC.GetWeaponManagerComponent = function(PlayerPawn) end

---获取对应插槽的武器实例
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@param Slot ESurviveWeaponPropSlot @武器槽位
---@return ASTExtraWeapon @武器
---@see UGCWeaponManagerSystem#GetWeaponBySlot
_G._UGC.GetWeaponBySlot = function(PlayerPawn, Slot) end

---获取当前使用的武器实例
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return ASTExtraWeapon @武器
---@see UGCWeaponManagerSystem#GetCurrentWeapon
_G._UGC.GetCurrentWeapon = function(PlayerPawn) end

---获取上一把武器
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return ASTExtraWeapon @武器
---@see UGCWeaponManagerSystem#GetLastUsedWeapon
_G._UGC.GetLastUsedWeapon = function(PlayerPawn) end

---获取当前使用武器插槽
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return ESurviveWeaponPropSlot @武器槽位
---@see UGCWeaponManagerSystem#GetCurrentWeaponSlot
_G._UGC.GetCurrentWeaponSlot = function(PlayerPawn) end

---切换对应槽位的武器
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@param Slot ESurviveWeaponPropSlot @武器槽位
---@param IsUseAnimation bool @是否播放使用动画
---@see UGCWeaponManagerSystem#SwitchWeaponBySlot
_G._UGC.SwitchWeaponBySlot = function(PlayerPawn, Slot, IsUseAnimation) end

---收起武器
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@see UGCWeaponManagerSystem#CurrentWeaponAttachToBack
_G._UGC.CurrentWeaponAttachToBack = function(PlayerPawn) end

---获取武器ItemID
---生效范围：服务器&客户端
---@param Weapon ASTExtraWeapon @武器
---@return int @物品ID,对应物品表中ID
---@see UGCWeaponManagerSystem#GetWeaponItemID
_G._UGC.GetWeaponItemID = function(Weapon) end

---获取武器名
---生效范围：服务器&客户端
---@param Weapon ASTExtraWeapon @武器
---@return string @武器名称
---@see UGCWeaponManagerSystem#GetWeaponName
_G._UGC.GetWeaponName = function(Weapon) end

---获取当前消耗弹药
---生效范围：服务器&客户端
---@param PlayerPawn PlayerPawn @玩家角色
---@return int @弹药ID
---@see UGCWeaponManagerSystem#GetCurrentUsingAmmoID
_G._UGC.GetCurrentUsingAmmoID = function(PlayerPawn) end


--- UGCWeatherSystem.lua ---

---加载天气序列
---生效范围：服务器
---@param PlayerController PlayerController @玩家控制器
---@param WeatherSequence WeatherSequence @天气序列资源
---@param BlendTime float @过渡时间
---@see UGCWeatherSystem#LoadWeatherSequence
_G._UGC.LoadWeatherSequence = function(PlayerController, WeatherSequence, BlendTime) end

---卸载天气序列
---生效范围：服务器
---@param PlayerController PlayerController @玩家控制器
---@param WeatherSequence WeatherSequence @天气序列资源
---@see UGCWeatherSystem#UnloadWeatherSequence
_G._UGC.UnloadWeatherSequence = function(PlayerController, WeatherSequence) end

---设置天气序列播放进度
---生效范围：服务器&客户端
---@param PlayerController PlayerController @玩家控制器
---@param WeatherSequence WeatherSequence @天气序列资源
---@param Time float @目标时间
---@see UGCWeatherSystem#SeekWeatherSequence
_G._UGC.SeekWeatherSequence = function(PlayerController, WeatherSequence, Time) end

---暂停天气序列
---生效范围：服务器&客户端
---@param PlayerController PlayerController @玩家控制器
---@param WeatherSequence WeatherSequence @天气序列资源
---@see UGCWeatherSystem#PauseWeatherSequence
_G._UGC.PauseWeatherSequence = function(PlayerController, WeatherSequence) end

---继续天气序列
---生效范围：服务器&客户端
---@param PlayerController PlayerController @玩家控制器
---@param WeatherSequence WeatherSequence @天气序列资源
---@see UGCWeatherSystem#ResumeWeatherSequence
_G._UGC.ResumeWeatherSequence = function(PlayerController, WeatherSequence) end

---获取当前天气序列
---生效范围：服务器&客户端
---@param PlayerController PlayerController @玩家控制器
---@return WeatherSequence @天气序列资源
---@see UGCWeatherSystem#GetCurrentWeatherSequence
_G._UGC.GetCurrentWeatherSequence = function(PlayerController) end

---获取当前天气播放进度
---生效范围：服务器&客户端
---@param PlayerController PlayerController @玩家控制器
---@return float @播放进度（0~1）
---@see UGCWeatherSystem#GetCurrentWeatherPlayPercentage
_G._UGC.GetCurrentWeatherPlayPercentage = function(PlayerController) end

---获取当前天气时间
---生效范围：服务器&客户端
---@param PlayerController PlayerController @玩家控制器
---@return float @天气时间（0~24）
---@see UGCWeatherSystem#GetCurrentWeatherTime
_G._UGC.GetCurrentWeatherTime = function(PlayerController) end


--- UGCWidgetManagerSystem.lua ---

---异步创建一个控件，返回控件实例
---@param WidgetClassPath string|FSoftObjectPath @控件类路径
---@param OnCreatedCallback fun(Widget:UUserWidget) @创建完成回调
---@see UGCWidgetManagerSystem#CreateWidgetAsync
_G._UGC.CreateWidgetAsync = function(WidgetClassPath, OnCreatedCallback) end

---销毁一个控件
---@param Widget UUserWidget @控件实例
---@see UGCWidgetManagerSystem#DestroyWidget
_G._UGC.DestroyWidget = function(Widget) end

---添加一个控件到指定 UI 挂点槽位
---@param Widget UUserWidget @控件实例
---@param SlotName string @控件槽位名称，默认为 UI.UISlot.MainUISlot_Low
---@param ZOrder number @控件层级，默认为 0
---@param AnchorData FAnchorData @控件锚点，默认为 { Anchors = { Minimum = Vector2D.New(0, 0), Maximum = Vector2D.New(1, 1) } }
---@see UGCWidgetManagerSystem#AddToSlot
_G._UGC.AddToSlot = function(Widget, SlotName, ZOrder, AnchorData) end

---从 UI 挂点槽位移除控件
---@param Widget UUserWidget @控件实例
---@see UGCWidgetManagerSystem#RemoveFromSlot
_G._UGC.RemoveFromSlot = function(Widget) end

---异步加载并设置当前的 WidgetLayout，同时只能设置一个，旧的 WidgetLayout 会被卸载。传入 “Default” 可卸载 WidgetLayout 回到默认状态。（主要用于可视化屏蔽玩法中不需要的和平 UI，UI 会强制隐藏）
---@param LayoutPath string @WidgetLayout 引用路径
---@see UGCWidgetManagerSystem#SetWidgetLayout
_G._UGC.SetWidgetLayout = function(LayoutPath) end

---显示一个控件，需要控件已经挂载到挂点槽上
---@param Widget UUserWidget @控件实例
---@see UGCWidgetManagerSystem#ShowWidget
_G._UGC.ShowWidget = function(Widget) end

---隐藏一个控件
---@param Widget UUserWidget @控件实例
---@see UGCWidgetManagerSystem#HideWidget
_G._UGC.HideWidget = function(Widget) end

---判断一个控件是否已经挂载在 UI 挂点上
---@param Widget UUserWidget @控件实例
---@return boolean @是否已经挂载
---@see UGCWidgetManagerSystem#IsWidgetAddedToSlot
_G._UGC.IsWidgetAddedToSlot = function(Widget) end

---判断一个控件是否可见
---@param Widget UUserWidget @控件实例
---@return boolean @是否可见
---@see UGCWidgetManagerSystem#IsWidgetVisible
_G._UGC.IsWidgetVisible = function(Widget) end

---获取子控件，可用于获取 UMG 蓝图里的子控件
---@param Widget UUserWidget @控件实例
---@param SubWidgetName string @子控件名称
---@return UWidget @子控件实例
---@see UGCWidgetManagerSystem#GetSubWidget
_G._UGC.GetSubWidget = function(Widget, SubWidgetName) end

---获取指定类别的所有控件，可筛选只获取已被添加到挂点的控件
---生效范围：客户端
---@param WidgetClass UClass @控件类（UUserWidget）
---@param bAddedToSlotOnly boolean @是否只获取已添加到挂点的控件
---@return UUserWidget[] @控件实例列表
---@see UGCWidgetManagerSystem#GetAllWidgetsOfClass
_G._UGC.GetAllWidgetsOfClass = function(WidgetClass, bAddedToSlotOnly) end

---获取主 UI 面板实例（MainControlPanelTochButton）
---生效范围：客户端
---@return UserWidget
---@see UGCWidgetManagerSystem#GetMainUI
_G._UGC.GetMainUI = function() end

---获取主控制 UI 面板实例（MainControlBaseUI）
---生效范围：客户端
---@return UserWidget
---@see UGCWidgetManagerSystem#GetMainControlUI
_G._UGC.GetMainControlUI = function() end

---获取射击相关UI面板实例（ShootingUIPanel）
---生效范围：客户端
---@return UserWidget
---@see UGCWidgetManagerSystem#GetShootingUIPanel
_G._UGC.GetShootingUIPanel = function() end

---获取技能相关UI面板实例（SkillRootPanel_BP）
---生效范围：客户端
---@return UserWidget
---@see UGCWidgetManagerSystem#GetSkillRootPanel
_G._UGC.GetSkillRootPanel = function() end

---获取通过WidgetLayout加载的自定义UserWidget
---生效范围：客户端
---@param WidgetLayoutPath string @控件 ClassPath, 控件需继承自 UUserWidgetLayout
---@param UserWidgetName string @控件 Name
---@return UserWidget
---@see UGCWidgetManagerSystem#GetUserWidgetByWidgetLayout
_G._UGC.GetUserWidgetByWidgetLayout = function(WidgetLayoutPath, UserWidgetName) end

---【废弃】请使用 UGCWidgetManagerSystem.ShowWidget
---SubWidgetHiddenLayer为控件减少隐藏层数（主要用于屏蔽玩法中不需要的和平 UI，HiddenLayer>=1，UI 会强制隐藏）
---生效范围：客户端
---@param Widget UserWidget
---@see UGCWidgetManagerSystem#SubWidgetHiddenLayer
_G._UGC.SubWidgetHiddenLayer = function(Widget) end

---设置摇杆是否可见
---生效范围：客户端
---@param IsVisibility bool @是否可见（true 为显示，false 为隐藏）
---@see UGCWidgetManagerSystem#SetVirtualJoystickVisibility
_G._UGC.SetVirtualJoystickVisibility = function(IsVisibility) end

---设置准星是否可见
---生效范围：客户端
---@param IsVisibility bool @是否可见（true 为显示，false 为隐藏，在没有被隐藏的情况下禁止将其显示）
---@see UGCWidgetManagerSystem#SetCrosshairVisibility
_G._UGC.SetCrosshairVisibility = function(IsVisibility) end

---弹出分享界面
---生效范围：客户端
---@param CloseCallBack function @关闭分享界面回调函数
---@return bool @分享调用是否成功
---@see UGCWidgetManagerSystem#Share
_G._UGC.Share = function(CloseCallBack) end

---把自定义 UI 挂到和平 UI 上并应用自定义布局
---生效范围：客户端
---@param Widget UserWidget
---@see UGCWidgetManagerSystem#AddChildToTochButton
_G._UGC.AddChildToTochButton = function(Widget) end

---加载大厅聊天框 UI
---生效范围：客户端
---@see UGCWidgetManagerSystem#LoadLobbyChatFrameUI
_G._UGC.LoadLobbyChatFrameUI = function() end

---添加对象位置 UI,头顶 UI（类似血条，玩家名）
---生效范围：服务器&客户端
---@param Actor Actor @需要添加位置 UI 的 Actor 对象
---@param WidgetClassPath string @控件 ClassPath 控件需继承自 UObjectPositionWidget
---@param Offset FVector @偏移量
---@param SizeAutoContent bool @大小适配
---@param OutViewHide bool @控件离开镜头后是否隐藏（比如在背后）
---@param BeOcclusionHide bool @被遮挡后是否隐藏
---@param ShowSelf bool @是否显示自己的
---@return int @实例 Index
---@see UGCWidgetManagerSystem#AddObjectPositionUI
_G._UGC.AddObjectPositionUI = function(Actor, WidgetClassPath, Offset, SizeAutoContent, OutViewHide, BeOcclusionHide, ShowSelf) end

---添加对象位置 UI,头顶 UI（类似血条，玩家名），自定义版本，提供更多参数配置。（ObjectPosUIInfo 可在蓝图中添加参数使用带有默认值的版本）
---生效范围：服务器&客户端
---@param Actor Actor @需要添加位置 UI 的 Actor 对象
---@param WidgetClassPath string @控件 ClassPath 控件需继承自 UObjectPositionWidget
---@param ObjectPosUIInfo FObjectPosUIInfo @配置属性结构体，可以在蓝图中定义该变量传入
---@return int @实例 Index
---@see UGCWidgetManagerSystem#AddObjectPositionUI_Custom
_G._UGC.AddObjectPositionUI_Custom = function(Actor, WidgetClassPath, ObjectPosUIInfo) end

---移除对象位置 UI
---生效范围：服务器&客户端
---@param WorldContent UObject @世界中对象
---@param InstanceIndex int @实例 Index
---@see UGCWidgetManagerSystem#RemoveObjectPositionUI
_G._UGC.RemoveObjectPositionUI = function(WorldContent, InstanceIndex) end

---根据 InstanceIndex 获取 Widget 实例（Add 之后不能立刻获取到，Widget 有可能还在加载）
---生效范围：客户端
---@param WorldContent UObject @世界中对象
---@param InstanceIndex int @实例 Index
---@return UObjectPositionWidget @Widget 实例
---@see UGCWidgetManagerSystem#GetObjectPositionUI
_G._UGC.GetObjectPositionUI = function(WorldContent, InstanceIndex) end

---在屏幕中间上方显示 Tips 内容
---生效范围：客户端
---@param TipsContent string @Tips 文字内容
---@see UGCWidgetManagerSystem#ShowTipsUI
_G._UGC.ShowTipsUI = function(TipsContent) end

---获取全局观战 UI，仅全局观战模式下生效
---生效范围：客户端
---@return UserWidget
---@see UGCWidgetManagerSystem#GetGlobalOBUI
_G._UGC.GetGlobalOBUI = function() end

---修改右上角地图
---生效范围：客户端
---@param MapPath string @地图文件路径
---@param MapCentre FVector @地图中心点坐标
---@param MapSize float @地图实际大小
---@param MapScale float @地图缩放比
---@see UGCWidgetManagerSystem#ChangeMap
_G._UGC.ChangeMap = function(MapPath, MapCentre, MapSize, MapScale) end

---将世界坐标转换为控件坐标
---生效范围：客户端
---@param WorldLocation FVector @世界坐标
---@return FVector2D @控件坐标
---@see UGCWidgetManagerSystem#ProjectWorldLocationToWidgetPosition
_G._UGC.ProjectWorldLocationToWidgetPosition = function(WorldLocation) end

---获取 Canvas 插槽
---生效范围：客户端
---@param Widget UUserWidget @控件实例
---@return UCanvasPanelSlot @ Canvas 插槽实例
---@see UGCWidgetManagerSystem#SlotAsCanvasSlot
_G._UGC.SlotAsCanvasSlot = function(Widget) end

---获取 Overlay 插槽
---生效范围：客户端
---@param Widget UUserWidget @控件实例
---@return UOverlaySlot @Overlay 插槽实例
---@see UGCWidgetManagerSystem#SlotAsOverlaySlot
_G._UGC.SlotAsOverlaySlot = function(Widget) end

---获取 HorizontalBox 插槽
---生效范围：客户端
---@param Widget UUserWidget @控件实例
---@return UVerticalBoxSlot @HorizontalBox 插槽实例
---@see UGCWidgetManagerSystem#SlotAsVerticalBoxSlot
_G._UGC.SlotAsVerticalBoxSlot = function(Widget) end

---获取视口缩放比例
---生效范围：客户端
---@return float @缩放比例
---@see UGCWidgetManagerSystem#GetViewportScale
_G._UGC.GetViewportScale = function() end

---获取视口尺寸
---生效范围：客户端
---@return FVector2D @视口尺寸
---@see UGCWidgetManagerSystem#GetViewportSize
_G._UGC.GetViewportSize = function() end

---获取视口 Widget 几何信息
---生效范围：客户端
---@return FGeometry @几何信息
---@see UGCWidgetManagerSystem#GetViewportWidgetGeometry
_G._UGC.GetViewportWidgetGeometry = function() end

---绝对坐标转本地坐标
---生效范围：客户端
---@param Geometry FGeometry @控件几何信息
---@param AbsoluteCoordinate FVector2D @绝对坐标
---@return FVector2D @本地坐标
---@see UGCWidgetManagerSystem#AbsoluteToLocal
_G._UGC.AbsoluteToLocal = function(Geometry, AbsoluteCoordinate) end

---本地坐标转绝对坐标
---生效范围：客户端
---@param Geometry FGeometry @控件几何信息
---@param LocalCoordinate FVector2D @本地坐标
---@return FVector2D @绝对坐标
---@see UGCWidgetManagerSystem#LocalToAbsolute
_G._UGC.LocalToAbsolute = function(Geometry, LocalCoordinate) end

---获取控件的本地尺寸
---生效范围：客户端
---@param Geometry FGeometry @控件几何信息
---@return FVector2D @本地尺寸
---@see UGCWidgetManagerSystem#GetLocalSize
_G._UGC.GetLocalSize = function(Geometry) end

---获取控件的绝对尺寸
---生效范围：客户端
---@param Geometry FGeometry @控件几何信息
---@return FVector2D @绝对尺寸
---@see UGCWidgetManagerSystem#GetAbsoluteSize
_G._UGC.GetAbsoluteSize = function(Geometry) end

---获取控件的绝对位置
---生效范围：客户端
---@param Geometry FGeometry @控件几何信息
---@return FVector2D @绝对位置
---@see UGCWidgetManagerSystem#GetAbsolutePosition
_G._UGC.GetAbsolutePosition = function(Geometry) end

---【废弃】请使用 UGCWidgetManagerSystem.GetSubWidget
---通过控件名获取某一控件的子控件
---生效范围：客户端
---@param Widget UserWidget
---@param UserWidgetName string @控件 Name
---@return UserWidget
---@see UGCWidgetManagerSystem#GetWidgetFromName
_G._UGC.GetWidgetFromName = function(Widget, UserWidgetName) end

---【废弃】请使用 UGCWidgetManagerSystem.SetWidgetLayout
---可视化设置主 UI 控件是否可见（主要用于可视化屏蔽玩法中不需要的和平 UI，UI 会强制隐藏）
---生效范围：客户端
---@param WidgetLayoutPath string @控件 ClassPath, 控件需继承自 UUserWidgetLayout
---@see UGCWidgetManagerSystem#LoadMainUIWidgetLayoutByPath
_G._UGC.LoadMainUIWidgetLayoutByPath = function(WidgetLayoutPath) end

---【废弃】请使用 UGCWidgetManagerSystem.SetWidgetLayout
---可视化设置主 UI 控件是否可见（主要用于可视化屏蔽玩法中不需要的和平 UI，UI 会强制隐藏）
---生效范围：客户端
---@param WidgetLayoutPath string @控件 ClassPath, 控件需继承自 UUserWidgetLayout
---@see UGCWidgetManagerSystem#UnloadMainUIWidgetLayoutByPath
_G._UGC.UnloadMainUIWidgetLayoutByPath = function(WidgetLayoutPath) end

---【废弃】请使用 UGCWidgetManagerSystem.CreateWidgetAsync() + UGCWidgetManagerSystem.AddToSlot()
---把自定义 UI 挂到和平 UI 挂点上
---生效范围：客户端
---@param WidgetPath string @控件 ClassPath
---@param UISlotName string @挂点标识
---@param ZOrder int @层级
---@param AnchorData FAnchorData @控件布局信息
---@return PromiseFuture @PromiseFuture对象
---@see UGCWidgetManagerSystem#AddChildToUISlotByPath
_G._UGC.AddChildToUISlotByPath = function(WidgetPath, UISlotName, ZOrder, AnchorData) end

---【废弃】请使用 UGCWidgetManagerSystem.AddToSlot
---把自定义 UI 挂到和平 UI 挂点上
---生效范围：客户端
---@param Widget UserWidget @UI
---@param UISlotName string @挂点标识
---@param ZOrder int @层级
---@param AnchorData FAnchorData @控件布局信息
---@see UGCWidgetManagerSystem#AddChildToUISlotByWidget
_G._UGC.AddChildToUISlotByWidget = function(Widget, UISlotName, ZOrder, AnchorData) end

---【废弃】请使用 UGCWidgetManagerSystem.HideWidget
---为控件添加隐藏层数（主要用于屏蔽玩法中不需要的和平 UI，HiddenLayer>=1，UI 会强制隐藏）
---生效范围：客户端
---@param Widget UserWidget
---@see UGCWidgetManagerSystem#AddWidgetHiddenLayer
_G._UGC.AddWidgetHiddenLayer = function(Widget) end

---【废弃】请使用 UGCWidgetManagerSystem.CreateWidgetAsync() + UGCWidgetManagerSystem.AddToSlot()
---添加新 UI，将会自动完成 AddViewport 显示
---生效范围：客户端
---@param WidgetClassPath string @Widget 路径
---@param IsAdaptation bool @是否屏幕适配
---@return UserWidget
---@see UGCWidgetManagerSystem#AddNewUI
_G._UGC.AddNewUI = function(WidgetClassPath, IsAdaptation) end

---【废弃】请使用 UGCWidgetManagerSystem.CreateWidgetAsync
---创建新控件
---生效范围：客户端
---@param WidgetClassPath string @Widget 路径
---@return UserWidget
---@see UGCWidgetManagerSystem#CreateNewWidget
_G._UGC.CreateNewWidget = function(WidgetClassPath) end

---【废弃】请使用 UGCWidgetManagerSystem.CreateWidgetAsync
---异步创建新控件，并绑定回调
---生效范围：客户端
---@param WidgetClassPath string @Widget 路径
---@param InCreatedDelegate ULuaSingleDelegate @回调
---@see UGCWidgetManagerSystem#CreateNewWidgetAsync
_G._UGC.CreateNewWidgetAsync = function(WidgetClassPath, InCreatedDelegate) end


--- BP_CommodityOperationManager_GlobalActor.lua ---

---发起商品购买
---生效范围：客户端
---@param ProductID int @商品的ID
---@param Num int @购买商品数量，如果是绿洲币商品始终认为是1
---@param CurrentPrice int @发起购买时的价格，用于校验
---@param bCheckPrivilege bool @是否检查玩家特权（即当前商品为仅特权可购买），默认false
---@return PromiseFuture @绿洲币购买UI界面的PromiseFuture实例，非绿洲币商品则返回nil
---@see CommodityOperationManager#BuyProduct
_G._UGC.BuyProduct = function(ProductID, CurrentPrice, Num, bCheckPrivilege) end

---发起自定义货币商品购买
---生效范围：服务端
---@param PlayerKey int @发起购买者的 PlayerKey
---@param ProductID int @商品的ID
---@param Num int @购买商品数量
---@param bCheckPrivilege bool @是否检查玩家特权（即当前商品为仅特权可购买），默认false
---@param CurrentPrice int @发起购买时的价格，用于校验
---@see CommodityOperationManager#ServerBuyProduct
_G._UGC.ServerBuyProduct = function(PlayerKey, ProductID, Num, CurrentPrice, bCheckPrivilege) end

---检查是否买得起指定数量的商品
---生效范围：客户端&&服务端
---@param ProductID int @商品的ID
---@param Num int @购买的商品数量
---@param PlayerController UUGCPlayerController @玩家控制器，客户端可以不传
---@return bool
---@see CommodityOperationManager#CanAfford
_G._UGC.CanAfford = function(ProductID, Num, PlayerController) end

---获得限购商品的购买次数
---生效范围：客户端&&服务端
---@param ProductID int @商品的ID
---@param PlayerController UUGCPlayerController @玩家控制器，客户端可以不传
---@return int
---@see CommodityOperationManager#GetLimitPurchasedTimes
_G._UGC.GetLimitPurchasedTimes = function(ProductID, PlayerController) end

---获取所有已购买的限购商品
---生效范围：客户端&&服务端
---@param PlayerController UUGCPlayerController @玩家控制器，客户端可以不传
---@return table
---@see CommodityOperationManager#GetAllLimitPurchasedProducts
_G._UGC.GetAllLimitPurchasedProducts = function(PlayerController) end

---获得商品的累计购买次数
---生效范围：客户端&&服务端
---@param ProductID int @商品的ID
---@param PlayerController UUGCPlayerController @玩家控制器，客户端可以不传
---@return int
---@see CommodityOperationManager#GetPurchasedTimes
_G._UGC.GetPurchasedTimes = function(ProductID, PlayerController) end

---获取所有已购买的商品
---生效范围：客户端&&服务端
---@param PlayerController UUGCPlayerController @玩家控制器，客户端可以不传
---@return table
---@see CommodityOperationManager#GetAllPurchasedProducts
_G._UGC.GetAllPurchasedProducts = function(PlayerController) end

---获取所有商品信息
---生效范围：客户端&&服务器
---@return table
---@see CommodityOperationManager#GetAllProductData
_G._UGC.GetAllProductData = function() end

---获取指定商品信息
---生效范围：客户端&&服务端
---@param ProductID int @商品的ID
---@return table
---@see CommodityOperationManager#GetProductData
_G._UGC.GetProductData = function(ProductID) end


--- BP_RankingListManager_GlobalActor.lua ---

---更新排行榜分数
---生效范围：客户端&服务端
---@param PlayerController BP_UGCPlayerController_C @玩家控制器
---@param UID number @玩家UID
---@param RankID number @排行榜ID
---@param Score number @更新分数
---@param IsIncremental boolean @是否增量更新
---@see RankingListManager#UpdateScore
_G._UGC.UpdateScore = function(PlayerController, UID, RankID, Score, IsIncremental) end

---获取玩家信息
---生效范围：客户端
---@param RankID number @排行榜ID
---@param UID number @玩家UID
---@return RankListProfileData
---@see RankingListManager#GetProfileData
_G._UGC.GetProfileData = function(RankID, UID) end

---领取排行榜奖励
---生效范围：客户端&服务端
---@param PlayerController BP_UGCPlayerController_C @玩家控制器
---@param RankID number @排行榜ID
---@see RankingListManager#ClaimRankListAward
_G._UGC.ClaimRankListAward = function(PlayerController, RankID) end

---判断是否可以领取奖励
---生效范围：客户端&服务端
---@param PlayerController BP_UGCPlayerController_C @玩家控制器
---@param RankID number @排行榜ID
---@return UGCRankListAwardState
---@see RankingListManager#CanClaimRankListAward
_G._UGC.CanClaimRankListAward = function(PlayerController, RankID) end

---获取当前DS内玩家排行榜数据
---生效范围：客户端&服务端
---@param UID number @玩家UID
---@param RankID number @排行榜ID
---@param RankingCycles number @排行榜周期，0为当期，1为上期
---@return PlayerRankData @玩家排行榜数据
---@see RankingListManager#GetPlayerRankData
_G._UGC.GetPlayerRankData = function(UID, RankID, RankingCycles) end

---获取排行榜数据
---生效范围：客户端&服务端
---@param RankID number @排行榜ID
---@param RankingCycles number @排行榜周期，0为当期，1为上期
---@return table<number, RankListData>
---@see RankingListManager#GetRankListData
_G._UGC.GetRankListData = function(RankID, RankingCycles) end

---获取全部排行榜数据
---生效范围：客户端&服务端
---@return table
---@see RankingListManager#GetShowRankData
_G._UGC.GetShowRankData = function() end


--- BP_RankingListManager_PlayerComponent.lua ---

---打开举报界面
---生效范围：客户端
---@param UID number @举报玩家UID
---@param PlayerName string @举报玩家姓名
---@param RankID number @排行榜ID
---@param ShowUID bool @是否显示UID
---@see RankingListPlayerComponent#OpenReportUI
_G._UGC.OpenReportUI = function(UID, PlayerName, RankID, ShowUID) end

---批量获取玩家信息
---生效范围：客户端
---@param UIDList table @玩家UID列表
---@param RankID number @排行榜ID
---@param CallBack function @函数回调
---@see RankingListPlayerComponent#GetProfileDataList
_G._UGC.GetProfileDataList = function(UIDList, RankID, CallBack) end


--- BP_TaskManager_GlobalActor.lua ---

---获取任务线配置
---生效范围：客户端&&服务端
---@param TaskLineName string
---@return FUGCTaskLineConfig
---@see TaskManager#GetTaskLineConfig
_G._UGC.GetTaskLineConfig = function(TaskLineName) end

---获取任务配置
---生效范围：客户端&&服务端
---@param TaskID number
---@return FUGCTaskConfig
---@see TaskManager#GetTaskConfig
_G._UGC.GetTaskConfig = function(TaskID) end

---获取任务类型
---生效范围：客户端&&服务端
---@param TaskID number
---@return EUGCTaskType
---@see TaskManager#GetTaskType
_G._UGC.GetTaskType = function(TaskID) end

---获取任务目标进度
---生效范围：客户端&&服务端
---@param TaskID number
---@return number
---@see TaskManager#GetTaskTarget
_G._UGC.GetTaskTarget = function(TaskID) end

---通用更新任务进度
---生效范围：客户端&&服务端
---@param TaskIndex FUGCTaskIndex
---@param PlayerController Controller
---@param Progress number
---@see TaskManager#UpdateTaskProgress
_G._UGC.UpdateTaskProgress = function(TaskIndex, PlayerController, Progress) end

---生效范围：服务端
---@param TaskIndex FUGCTaskIndex
---@param PlayerController Controller
---@param Progress number
---@see TaskManager#Server_UpdateTaskProgress
_G._UGC.Server_UpdateTaskProgress = function(TaskIndex, PlayerController, Progress) end

---获取活跃任务完成后获得的活跃度数量
---生效范围：客户端&&服务端
---@param TaskLineName string
---@param TaskID number
---@return number
---@see TaskManager#GetPercentTaskPercent
_G._UGC.GetPercentTaskPercent = function(TaskLineName, TaskID) end


--- BP_TaskManager_PlayerComponent.lua ---

---重置活跃任务线
---生效范围：客户端&&服务端
---@param TaskLineName string
---@see TaskPlayerComponent#ResetPercentTaskLine
_G._UGC.ResetPercentTaskLine = function(TaskLineName) end

---领取成长任务奖励
---生效范围：客户端&&服务端
---@param TaskLineName string
---@param LevelIndex number
---@param TaskIndex number
---@see TaskPlayerComponent#ClaimLevelTaskAward
_G._UGC.ClaimLevelTaskAward = function(TaskLineName, LevelIndex, TaskIndex) end

---领取活跃任务奖励
---生效范围：客户端&&服务端
---@param TaskLineName string
---@param TaskIndex number
---@see TaskPlayerComponent#ClaimPercentTaskAward
_G._UGC.ClaimPercentTaskAward = function(TaskLineName, TaskIndex) end

---获取任务线进度
---生效范围：客户端&&服务端
---@param TaskLineName string
---@return number
---@see TaskPlayerComponent#GetTaskLineProgress
_G._UGC.GetTaskLineProgress = function(TaskLineName) end

---获取成长任务线的任务信息列表
---生效范围：客户端&&服务端
---@param TaskLineName string
---@return FUGCLevelTaskPlayerData[]
---@see TaskPlayerComponent#GetLevelTaskInfoList
_G._UGC.GetLevelTaskInfoList = function(TaskLineName) end

---获取活跃任务线的任务信息列表
---生效范围：客户端&&服务端
---@param TaskLineName string
---@return FUGCTaskInfo[]
---@see TaskPlayerComponent#GetPercentTaskInfoList
_G._UGC.GetPercentTaskInfoList = function(TaskLineName) end

---获取活跃任务线的奖励状态列表
---生效范围：客户端&&服务端
---@param TaskLineName string
---@return table
---@see TaskPlayerComponent#GetPercentTaskLineAwardStateList
_G._UGC.GetPercentTaskLineAwardStateList = function(TaskLineName) end

---获取任务线奖励状态
---生效范围：客户端&&服务端
---@param TaskLineName string
---@param Index number
---@return EUGCTaskLineAwardState
---@see TaskPlayerComponent#GetTaskLineAwardState
_G._UGC.GetTaskLineAwardState = function(TaskLineName, Index) end

---领取任务线的全部奖励
---生效范围：客户端&&服务端
---@param TaskLineName string
---@see TaskPlayerComponent#ClaimAllAward
_G._UGC.ClaimAllAward = function(TaskLineName) end

---领取任务线奖励
---生效范围：客户端&&服务端
---@param TaskLineName string
---@param Index number
---@see TaskPlayerComponent#ClaimTaskLineAward
_G._UGC.ClaimTaskLineAward = function(TaskLineName, Index) end

---设置任务线进度
---生效范围：客户端&&服务端
---@param TaskLineName string
---@param Progress number
---@see TaskPlayerComponent#SetTaskLineProgress
_G._UGC.SetTaskLineProgress = function(TaskLineName, Progress) end

---获取活跃任务进度
---生效范围：客户端&&服务端
---@param TaskLineName string
---@param Index number
---@return number
---@see TaskPlayerComponent#GetPercentTaskProgress
_G._UGC.GetPercentTaskProgress = function(TaskLineName, Index) end

---获取活跃任务状态
---生效范围：客户端&&服务端
---@param TaskLineName string
---@param Index number
---@return EUGCTaskState
---@see TaskPlayerComponent#GetPercentTaskState
_G._UGC.GetPercentTaskState = function(TaskLineName, Index) end

---获取成长任务进度
---生效范围：客户端&&服务端
---@param TaskLineName string
---@param LevelIndex number
---@param TaskIndex number
---@return number
---@see TaskPlayerComponent#GetLevelTaskProgress
_G._UGC.GetLevelTaskProgress = function(TaskLineName, LevelIndex, TaskIndex) end

---获取成长任务状态
---生效范围：客户端&&服务端
---@param TaskLineName string
---@param LevelIndex number
---@param TaskIndex number
---@return EUGCTaskState
---@see TaskPlayerComponent#GetLevelTaskState
_G._UGC.GetLevelTaskState = function(TaskLineName, LevelIndex, TaskIndex) end


--- BP_VirtualItemManager_GlobalActor.lua ---

---添加多种虚拟物品
---生效范围：服务端
---@param PlayerController UUGCPlayerController @玩家控制器
---@param ItemList table @物品列表，key为物品ID，value为数量
---@param RequestMark string @发起请求标记。会传回AddItemResultDelegate的Result中，可以省略
---@return bool @是否添加成功
---@see VirtualItemManager#AddVirtualItems
_G._UGC.AddVirtualItems = function(PlayerController, ItemList, RequestMark) end

---添加虚拟物品 
---生效范围：服务端
---@param PlayerController UUGCPlayerController @玩家控制器
---@param ItemID int @虚拟物品ID
---@param Num int @添加的物品数量
---@param RequestMark string @发起请求标记。会传回AddItemResultDelegate的Result中，可以省略
---@return bool @是否添加成功
---@see VirtualItemManager#AddVirtualItem
_G._UGC.AddVirtualItem = function(PlayerController, ItemID, Num, RequestMark) end

---移除虚拟物品 
---生效范围：服务端
---@param PlayerController UUGCPlayerController @玩家控制器
---@param ItemID int @虚拟物品ID
---@param Num int @移除的物品数量
---@param Callback Delegate @回调，可不传参
---@see VirtualItemManager#RemoveVirtualItem
_G._UGC.RemoveVirtualItem = function(PlayerController, ItemID, Num, Callback) end

---移除物品 (包括已映射到背包的物品)
---生效范围：服务端
---@param PlayerController UUGCPlayerController @玩家控制器
---@param ItemID int @虚拟物品ID
---@param Num int @移除的物品数量
---@param Callback Delegate @回调，可不传参
---@see VirtualItemManager#RemoveItem
_G._UGC.RemoveItem = function(PlayerController, ItemID, Num, Callback) end

--- 获取虚拟物品数量
--- 生效范围：客户端&&服务器
---@param ItemID int @物品ID
---@param PlayerController UUGCPlayerController @玩家控制器，客户端调用可以不传参，即默认主控玩家控制器
---@return int
---@see VirtualItemManager#GetVirtualItemNum
_G._UGC.GetVirtualItemNum = function(ItemID, PlayerController) end

--- 获取物品数量（包括已映射到背包的经典物品）
--- 生效范围：客户端&&服务器
---@param ItemID int @物品ID
---@param PlayerController UUGCPlayerController @玩家控制器，客户端调用可以不传参，即默认主控玩家控制器
---@return int
---@see VirtualItemManager#GetItemNum
_G._UGC.GetItemNum = function(ItemID, PlayerController) end

--- 获取非绿洲币购买的物品数量
--- 生效范围：客户端&&服务器
---@param ItemID int @物品ID
---@param PlayerController UUGCPlayerController @玩家控制器，客户端调用可以不传参，即默认主控玩家控制器
---@return int
---@see VirtualItemManager#GetFreeItemNum
_G._UGC.GetFreeItemNum = function(ItemID, PlayerController) end

--- 获取绿洲币购买的物品数量
--- 生效范围：客户端&&服务器
---@param ItemID int @物品ID
---@param PlayerController UUGCPlayerController @玩家控制器，客户端调用可以不传参，即默认主控玩家控制器
---@return int
---@see VirtualItemManager#GetOasisItemNum
_G._UGC.GetOasisItemNum = function(ItemID, PlayerController) end

--- 获取已映射到背包的物品数量
--- 生效范围：客户端&&服务器
---@param ItemID int @物品ID
---@param PlayerController UUGCPlayerController @玩家控制器，客户端调用可以不传参，即默认主控玩家控制器
---@return int
---@see VirtualItemManager#GetMappedItemNum
_G._UGC.GetMappedItemNum = function(ItemID, PlayerController) end

--- 将虚拟物品转移到背包（需配置映射表UGCObjectMapping）
--- 生效范围：服务器
---@param PlayerController PlayerController @玩家控制器
---@param ItemID int @物品ID
---@param ItemNum int @数量
---@return bool @是否转换成功
---@see VirtualItemManager#MapItemToClassic
_G._UGC.MapItemToClassic = function(PlayerController, ItemID, ItemNum) end

--- 获取所有虚拟物品ID的信息
--- 生效范围：客户端&&服务器
---@return table
---@see VirtualItemManager#GetItemDatas
_G._UGC.GetItemDatas = function() end

--- 获取虚拟物品ID的信息
--- 生效范围：客户端&&服务器
---@param ItemID int
---@return table @如果没有对应的值则返回nil
---@see VirtualItemManager#GetItemData
_G._UGC.GetItemData = function(ItemID) end

--- 获取经典物品ID
--- 生效范围：客户端&&服务器
---@param ItemID int @虚拟物品ID
---@return int @如果没有对应的值则返回nil
---@see VirtualItemManager#GetClassicItemID
_G._UGC.GetClassicItemID = function(ItemID) end

--- 获取所有经典物品ID到虚拟物品ID映射数据
--- 生效范围：客户端&&服务器
---@return table
---@see VirtualItemManager#GetReverseMappingDatas
_G._UGC.GetReverseMappingDatas = function() end

--- 获取是否已启用虚拟物品到背包物品的映射
--- 生效范围：客户端&&服务器
---@return bool
---@see VirtualItemManager#GetIsEnableMappingItem
_G._UGC.GetIsEnableMappingItem = function() end

--- 获取虚拟物品ID
--- 生效范围：客户端&&服务器
---@param ClassicItemID int @经典物品ID
---@return int @如果没有对应的值则返回nil
---@see VirtualItemManager#GetVirtualItemID
_G._UGC.GetVirtualItemID = function(ClassicItemID) end

--- 获取所有已持有的虚拟物品
--- 生效范围：客户端&&服务器
---@param PlayerController UUGCPlayerController @玩家控制器，客户端调用可以不传参，即默认主控玩家控制器
---@return table
---@see VirtualItemManager#GetOwnedVirtualItems
_G._UGC.GetOwnedVirtualItems = function(PlayerController) end

--- 获取所有已持有的物品（包括已映射到背包的经典物品）
--- 生效范围：客户端&&服务器
---@param PlayerController UUGCPlayerController @玩家控制器，客户端调用可以不传参，即默认主控玩家控制器
---@return table
---@see VirtualItemManager#GetOwnedItems
_G._UGC.GetOwnedItems = function(PlayerController) end


--- UGCCharAvatarShowcaseActor.lua ---

---显示PlayerUID的Avatar
---生效范围：客户端
---@param PlayerUID number @玩家的 PlayerUID
---@see UGCCharAvatarShowcaseActor#ClientShowAvatar
_G._UGC.ClientShowAvatar = function(PlayerUID) end

---显示PlayerUID的Avatar
---生效范围：服务端
---@param PlayerUID number @玩家的 PlayerUID
---@see UGCCharAvatarShowcaseActor#ServerShowAvatar
_G._UGC.ServerShowAvatar = function(PlayerUID) end

---播放动画
---生效范围：客户端
---@param NewAnimToPlay UAnimationAsset @动画资源
---@param bLooping boolean @是否循环播放
---@see UGCCharAvatarShowcaseActor#PlayAnim
_G._UGC.PlayAnim = function(NewAnimToPlay, bLooping) end


--- UGCCharAvatarShowcaseComp.lua ---

---显示PlayerUID的Avatar
---生效范围：客户端
---@param PlayerUID number @玩家的 PlayerUID
---@see UGCCharAvatarShowcaseComp#ClientRefreshAvatarByPlayerUID
_G._UGC.ClientRefreshAvatarByPlayerUID = function(PlayerUID) end

---显示PlayerUID的Avatar
---生效范围：服务端
---@param PlayerUID number @玩家的 PlayerUID
---@see UGCCharAvatarShowcaseComp#ServerRefreshAvatarByPlayerUID
_G._UGC.ServerRefreshAvatarByPlayerUID = function(PlayerUID) end


--- UGCItemSpawnerManager.lua ---

---监听GMP
---@see UGCItemSpawnerManager#RegisterEvent
_G._UGC.RegisterEvent = function() end


--- UGCMobSpawnerManager.lua ---

---监听GMP
---@see UGCMobSpawnerManager#RegisterEvent
_G._UGC.RegisterEvent = function() end


--- UGC_SecondaryConfirmation_UIBP.lua ---


--- UGCSystemWrapper.lua ---


--- Delegate.lua ---

---绑定可调用对象
---第一个参数为可调用对象（函数），第二个参数为定义了对应函数的表实例
---例：Delegate:Add(self.foo, self)
---生效范围：服务器&客户端
---@see Delegate#Add
_G._UGC.Add = function(...) end

---移除可调用对象
---第一个参数为可调用对象（函数），第二个参数为定义了对应函数的表实例
---例：Delegate:Remove(self.foo, self)
---生效范围：服务器&客户端
---@return nil
---@see Delegate#Remove
_G._UGC.Remove = function(...) end

---移除可调用对象（函数）上绑定的所有监听函数
---例：Delegate:RemoveAll()
---生效范围：服务器&客户端
---@param callable function @【可选】可调用对象（函数）
---@see Delegate#RemoveAll
_G._UGC.RemoveAll = function(callable) end

---广播调用监听此委托的所有函数
---例：Delegate:Broadcast(param1, param2 ...)
---生效范围：服务器&客户端
---@see Delegate#Broadcast
_G._UGC.Broadcast = function(...) end


--- PromiseFuture.lua ---

---手动恢复 PromiseFuture 的执行
---@vararg any @vararg any @可选的参数，将传递给恢复的协程
---@return boolean @当 IsPrerequisitesEstablished() && IsEstablished() 时返回 true，否则返回 false
---@see PromiseFuture#Resume
_G._UGC.Resume = function(...) end

---检查所有先决条件是否已建立
---@return boolean @如果所有先决条件都已建立则返回 true，否则返回 false
---@see PromiseFuture#IsPrerequisitesEstablished
_G._UGC.IsPrerequisitesEstablished = function() end

---检查任意先决条件是否已被取消
---@return boolean @如果任意先决条件已被取消则返回 true，否则返回 false
---@see PromiseFuture#IsAnyPrerequisiteCancellationRequested
_G._UGC.IsAnyPrerequisiteCancellationRequested = function() end

---检查当前 PromiseFuture 是否已建立
---@return boolean @如果已建立则返回 true，否则返回 false
---@see PromiseFuture#IsEstablished
_G._UGC.IsEstablished = function() end

---等待所有前置条件变为已建立状态
---如果前置条件未完成，则会自动 Yield
---只能在 Set 回调函数中使用
---@return PromiseFuture @当前 PromiseFuture 实例，以支持链式调用
---@see PromiseFuture#WaitForPrerequisites
_G._UGC.WaitForPrerequisites = function() end

---添加前置条件
---@param Prerequisite PromiseFuture @前置条件
---@vararg any @vararg PromiseFuture @可选的前置条件
---@return PromiseFuture @当前 PromiseFuture 实例，以支持链式调用
---@see PromiseFuture#AddPrerequisites
_G._UGC.AddPrerequisites = function(Prerequisite, ...) end

---检查当前 PromiseFuture 是否已被取消
---@return boolean @如果已被取消则返回 true，否则返回 false
---@see PromiseFuture#IsCancellationRequested
_G._UGC.IsCancellationRequested = function() end

---取消当前 PromiseFuture 的执行
---@return PromiseFuture @当前 PromiseFuture 实例，以支持链式调用
---@see PromiseFuture#Cancel
_G._UGC.Cancel = function() end

---取消当前 PromiseFuture 及其所有前置条件的执行
---@return PromiseFuture @当前 PromiseFuture 实例，以支持链式调用
---@see PromiseFuture#CancelAll
_G._UGC.CancelAll = function() end

---获取 Set 回调函数的返回值
---只能在 Set、Then 回调函数中使用
---@return any @返回 Set 回调函数的所有返回值
---@see PromiseFuture#Get
_G._UGC.Get = function() end

---设置成功回调函数
---@param Callable function @回调函数
---@vararg any @vararg any @可选的参数，将传递给回调函数
---@return PromiseFuture @当前 PromiseFuture 实例，以支持链式调用
---@see PromiseFuture#Then
_G._UGC.Then = function(Callable, ...) end

---设置失败回调函数
---@param Callable function @回调函数
---@vararg any @vararg any @可选的参数，将传递给回调函数
---@return PromiseFuture @当前 PromiseFuture 实例，以支持链式调用
---@see PromiseFuture#Else
_G._UGC.Else = function(Callable, ...) end

---设置执行逻辑
---@param Setter function @回调函数
---@param SetterValue any
---@vararg any @vararg any @其他可选参数
---@return PromiseFuture @当前 PromiseFuture 实例，以支持链式调用
---@see PromiseFuture#Set
_G._UGC.Set = function(Setter, SetterValue, ...) end

---暂停当前 PromiseFuture 的执行
---只能在 Set 回调函数中使用
---@vararg any @vararg any @可选的参数，将传递给 yield(...) 方法
---@return PromiseFuture @当前 PromiseFuture 实例，以支持链式调用
---@see PromiseFuture#Yield
_G._UGC.Yield = function(...) end

---设置自动恢复功能
---@param WatchedObject UObject @监控的对象，如果对象被销毁则停止自动恢复
---@param Interval number @自动恢复的间隔，单位为秒
---@param Timeout number @自动恢复的超时时间，单位为秒
---@return PromiseFuture @当前 PromiseFuture 实例，以支持链式调用
---@see PromiseFuture#AutoResume
_G._UGC.AutoResume = function(WatchedObject, Interval, Timeout) end


--- taglog.lua ---

---输出格式化的日志，
---有三种使用方式，1.原始日志字符串，2.格式化字符串和参数，3.日志类别和日志详细级别、格式、参数。默认日志类别："LogTagLog"，默认详细级别：Log。
---生效范围：服务器&客户端
---@vararg any @vararg any @输入参数 格式1 string log；格式2 string format, vararg params；格式3 string category, ELogVerbosity verbosity, string format, vararg params 
---@see #TagLogFormatPrint
_G._UGC.TagLogFormatPrint = function(...) end

---输出原始日志
---@param LogCategory string @日志类别
---@param LogVerbosity ELogVerbosity @日志详细级别
---@param LogContent string @日志内容
---@see #TagLogRawPrint
_G._UGC.TagLogRawPrint = function(LogCategory, LogVerbosity, LogContent) end


--- unrealnetwork.lua ---

---对声明为复制的Lazy属性执行复制
---@param TargetObject AActor | UActorComponent @属性所在的Actor或Component
---@param PropertyName string @属性名或路径
---@see UnrealNetwork#RepLazyProperty
_G._UGC.RepLazyProperty = function(TargetObject, PropertyName) end

---发送可靠单播RPC
---@param TargetPlayerController APlayerController @目标玩家
---@param TargetObject AActor | UActorComponent @目标Actor或Component
---@param FunctionName string @RPC函数名
---@see UnrealNetwork#CallUnrealRPC
_G._UGC.CallUnrealRPC = function(TargetPlayerController, TargetObject, FunctionName, ...) end

---发送不可靠单播RPC
---@param TargetPlayerController APlayerController @目标玩家
---@param TargetObject AActor | UActorComponent @目标Actor或Component
---@param FunctionName string @RPC函数名
---@see UnrealNetwork#CallUnrealRPC_Unreliable
_G._UGC.CallUnrealRPC_Unreliable = function(TargetPlayerController, TargetObject, FunctionName, ...) end

---发送可靠广播RPC
---@param TargetObject AActor | UActorComponent @目标Actor或Component
---@param FunctionName string @RPC函数名
---@see UnrealNetwork#CallUnrealRPC_Multicast
_G._UGC.CallUnrealRPC_Multicast = function(TargetObject, FunctionName, ...) end

---发送不可靠广播RPC
---@param TargetObject AActor | UActorComponent @目标Actor或Component
---@param FunctionName string @RPC函数名
---@see UnrealNetwork#CallUnrealRPC_Multicast_Unreliable
_G._UGC.CallUnrealRPC_Multicast_Unreliable = function(TargetObject, FunctionName, ...) end


