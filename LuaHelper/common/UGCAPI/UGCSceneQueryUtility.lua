---Experimental
---@class UGCSceneQueryUtility @环境查询工具库
_G.UGCSceneQueryUtility = {}

---Experimental
---@class ESceneQueryType @环境检测类型枚举
---@field Teleport uint8
---@field TraceTeleport uint8
---@field PlayerPawn uint8
---@field PlayerHand uint8
---@field Trigger uint8
---@field Bullet uint8
---@field PlayerApplyDamage uint8
---@field BotApplyDamage uint8
---@field STEMesh uint8
---@field PropMesh uint8
---@field Footstep uint8
---@field TestHeight uint8
---@field PickUpVisible uint8
---@field WheelCollision uint8
---@field VaultMesh uint8
---@field AutoAim uint8
---@field Projectile uint8
---@field SpreadingBlockerOverlap uint8
ESceneQueryType = {
	Teleport = nil,
	TraceTeleport = nil,
	PlayerPawn = nil,
	PlayerHand = nil,
	Trigger = nil,
	Bullet = nil,
	PlayerApplyDamage = nil,
	BotApplyDamage = nil,
	STEMesh = nil,
	PropMesh = nil,
	Footstep = nil,
	TestHeight = nil,
	PickUpVisible = nil,
	WheelCollision = nil,
	VaultMesh = nil,
	AutoAim = nil,
	Projectile = nil,
	SpreadingBlockerOverlap = nil
}

---Experimental
---使用射线执行一次环境查询（单个目标）
---@param WorldContextObject UObject @世界上下文对象
---@param Start FVector @射线起点
---@param End FVector @射线终点
---@param QueryType ESceneQueryType @环境查询类型
---@param ActorsToIgnore AActor[] @忽略的 Actor 列表（默认值：空）
---@param IgnoreSelf bool @是否忽略自身（默认值：true）
---@return bool, FHitResult @查询结果，是否找到
function UGCSceneQueryUtility.QueryByLineSingle(WorldContextObject, Start, End, QueryType, ActorsToIgnore, IgnoreSelf)
end

---Experimental
---使用射线执行一次环境查询（多个目标）
---@param WorldContextObject UObject @世界上下文对象
---@param Start FVector @射线起点
---@param End FVector @射线终点
---@param QueryType ESceneQueryType @环境查询类型
---@param ActorsToIgnore AActor[] @忽略的 Actor 列表（默认值：空）
---@param IgnoreSelf bool @是否忽略自身（默认值：true）
---@return bool, FHitResult[] @查询结果数组，是否找到
function UGCSceneQueryUtility.QueryByLineMulti(WorldContextObject, Start, End, QueryType, ActorsToIgnore, IgnoreSelf)
end

---Experimental
---使用球体执行一次环境查询（单个目标）
---@param WorldContextObject UObject @世界上下文对象
---@param Start FVector @射线起点
---@param End FVector @射线终点
---@param QueryType ESceneQueryType @环境查询类型
---@param Radius float @球体半径（默认值：100）
---@param ActorsToIgnore AActor[] @忽略的 Actor 列表（默认值：空）
---@param IgnoreSelf bool @是否忽略自身（默认值：true）
---@return bool, FHitResult @查询结果数组，是否找到
function UGCSceneQueryUtility.QueryBySphereSingle(WorldContextObject, Start, End, QueryType, Radius, ActorsToIgnore, IgnoreSelf)
end

---Experimental
---使用球体执行一次环境查询（多个目标）
---@param WorldContextObject UObject @世界上下文对象
---@param Start FVector @射线起点
---@param End FVector @射线终点
---@param QueryType ESceneQueryType @环境查询类型
---@param Radius float @球体半径（默认值：100）
---@param ActorsToIgnore AActor[] @忽略的 Actor 列表（默认值：空）
---@param IgnoreSelf bool @是否忽略自身（默认值：true）
---@return bool, FHitResult[] @查询结果数组，是否找到
function UGCSceneQueryUtility.QueryBySphereMulti(WorldContextObject, Start, End, QueryType, Radius, ActorsToIgnore, IgnoreSelf)
end

---Experimental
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
function UGCSceneQueryUtility.QueryByBoxSingle(WorldContextObject, Start, End, QueryType, HalfSize, Orientation, ActorsToIgnore, IgnoreSelf)
end

---Experimental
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
function UGCSceneQueryUtility.QueryByBoxMulti(WorldContextObject, Start, End, QueryType, HalfSize, Orientation, ActorsToIgnore, IgnoreSelf)
end

---Experimental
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
function UGCSceneQueryUtility.QueryByCapsuleSingle(WorldContextObject, Start, End, QueryType, Radius, HalfHeight, ActorsToIgnore, IgnoreSelf)
end

---Experimental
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
function UGCSceneQueryUtility.QueryByCapsuleMulti(WorldContextObject, Start, End, QueryType, Radius, HalfHeight, ActorsToIgnore, IgnoreSelf)
end

---Experimental
---使用球体检测重叠的Actor
---@param WorldContextObject UObject @世界上下文对象
---@param Position FVector @球体中心位置
---@param QueryType ESceneQueryType @环境查询类型
---@param Radius float @球体半径（默认值：100）
---@param ActorsToIgnore AActor[] @忽略的 Actor 列表（默认值：空）
---@param ActorClassFilter UClass @Actor类型过滤器（默认值：nil）
---@param OutActors AActor[] @输出的Actor数组（如果为nil则创建新数组）
---@return bool, AActor[] @是否找到重叠的Actor，重叠的Actor数组
function UGCSceneQueryUtility.QueryOverlapActorsBySphere(WorldContextObject, Position, QueryType, Radius, ActorsToIgnore, ActorClassFilter, OutActors)
end

---Experimental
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
function UGCSceneQueryUtility.QueryByBoxMultiForObjects(WorldContextObject, Start, End, HalfSize, Orientation, ObjectTypes, bTraceComplex, ActorsToIgnore, DrawDebugType, OutHits, bIgnoreSelf, TraceColor, TraceHitColor, DrawTime)
end

---Experimental
---在指定位置和半径的球体范围内检测所有重叠的Actor对象
---@param WorldContextObject UObject @世界上下文对象
---@param Finder AActor @检测发起者，不被检测
---@param Origin FVector @球体中心位置
---@param Radius float @球体半径
---@param Channel ECollisionChannel @碰撞通道，默认为ECollisionChannel.ECC_WorldDynamic
---@return FHitResult[] @碰撞结果数组
function UGCSceneQueryUtility.QueryOverlapActorsBySphereWithFinder(WorldContextObject, Finder, Origin, Radius, Channel)
end

---Experimental
---检测从起点到终点之间所有阻挡物体的碰撞信息
---@param WorldContextObject UObject @世界上下文对象
---@param Start FVector @射线检测起点
---@param End FVector @射线检测终点
---@param OutHits FHitResult[] @存储所有碰撞结果
---@param IgnoreActors AActor[] @需要忽略的Actor列表
---@param TraceChannels ECollisionChannel[] @需要检测的碰撞通道数组
---@return bool, FHitResult[] @是否检测到碰撞，碰撞结果数组
function UGCSceneQueryUtility.QueryBlocksByChannel(WorldContextObject, Start, End, OutHits, IgnoreActors, TraceChannels)
end