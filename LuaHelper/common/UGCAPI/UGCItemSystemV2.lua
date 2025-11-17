---Experimental
---@class UGCItemSystemV2 @V2道具系统接口库
_G.UGCItemSystemV2 = {}

---Experimental
---获取物品 ItemHandle 配置
---可以通过它取得所有物品中配置的数据（只读）
---生效范围：服务器&客户端
---@param ItemID int @物品 ID
---@return UBattleItemHandleBase @配置数据
function UGCItemSystemV2.GetConfigItemHandle(ItemID)
end

---Experimental
---是否为绿洲物品（物资编辑器中自定义物品）
---生效范围：服务器&客户端
---@param ItemID int @物品 ID
---@return bool @是否为绿洲物品
function UGCItemSystemV2.IsUGCItemV2(ItemID)
end

---Experimental
---是否持久化
---生效范围：服务器&客户端
---@param ItemID int @物品 ID
---@return bool @是否持久化
function UGCItemSystemV2.IsShouldPersist(ItemID)
end

---Experimental
---是否为V2版本物编创建的物品
---生效范围：服务器&客户端
---@param ItemID int @物品 ID
---@return bool @是否为V2版本物编创建的物品
function UGCItemSystemV2.IsObjEditorItemV2(ItemID)
end

---Experimental
---返回物品名称
---生效范围：服务器&客户端
---@param ItemID int @物品 ID
---@return string @物品名称
function UGCItemSystemV2.GetItemNameV2(ItemID)
end

---Experimental
---返回物品子类型SubType，(比如武器类别为1，M146子类型为101)
---生效范围：服务器&客户端
---@param ItemID int @物品 ID
---@return int @物品子类型
function UGCItemSystemV2.GetItemSubTypeV2(ItemID)
end

---Experimental
---返回物品图标路径
---生效范围：服务器&客户端
---@param ItemID int @物品 ID
---@return FSoftObjectPath @物品图标路径
function UGCItemSystemV2.GetItemIconTextureV2(ItemID)
end

---Experimental
---返回物品图标路径(带玩家皮肤)
---生效范围：服务器&客户端
---@param ItemID int @物品 ID
---@param PlayerController PlayerController @玩家 PlayerController
---@return FSoftObjectPath @物品图标路径
function UGCItemSystemV2.GetItemIconWithPlayerSkinV2(ItemID, PlayerController)
end

---Experimental
---返回物品剪影图标路径
---生效范围：服务器&客户端
---@param ItemID int @物品 ID
---@return FSoftObjectPath @剪影图标路径
function UGCItemSystemV2.GetWhiteIconTextureV2(ItemID)
end

---Experimental
---返回物品装备栏图标路径
---生效范围：服务器&客户端
---@param ItemID int @物品 ID
---@return FSoftObjectPath @装备栏图标路径
function UGCItemSystemV2.GetBigIconTextureV2(ItemID)
end

---Experimental
---返回物品装备栏图标路径(带玩家皮肤)
---生效范围：服务器&客户端
---@param ItemID int @物品 ID
---@param PlayerController PlayerController @玩家 PlayerController
---@return FSoftObjectPath @装备栏图标路径
function UGCItemSystemV2.GetBigIconTextureWithPlayerSkinV2(ItemID, PlayerController)
end

---Experimental
---返回物品详情
---生效范围：服务器&客户端
---@param ItemID int @物品 ID
---@return string @物品详情
function UGCItemSystemV2.GetItemDetailV2(ItemID)
end

---Experimental
---返回物品拾取描述
---生效范围：服务器&客户端
---@param ItemID int @物品 ID
---@return string @物品拾取描述
function UGCItemSystemV2.GetItemPickupDetailV2(ItemID)
end

---Experimental
---是否含有某个 Tag
---生效范围：服务器&客户端
---@param ItemID int @物品 ID
---@param Tag FName @物品 Tag
---@return bool @是否含有 Tag
function UGCItemSystemV2.ItemHasTagV2(ItemID, Tag)
end

---Experimental
---返回物品所有 Tag
---生效范围：服务器&客户端
---@param ItemID int @物品 ID
---@return FName[] @物品所有 Tag
function UGCItemSystemV2.GetItemTagsV2(ItemID)
end

---Experimental
---返回物品是否可丢弃
---生效范围：服务器&客户端
---@param ItemID int @物品 ID
---@return bool @物品是否可丢弃
function UGCItemSystemV2.ItemCanDropV2(ItemID)
end

---Experimental
---返回物品是否可销毁
---生效范围：服务器&客户端
---@param ItemID int @物品 ID
---@return bool @物品是否可销毁
function UGCItemSystemV2.ItemCanRemoveV2(ItemID)
end

---Experimental
---返回物品在背包中是否可以使用
---生效范围：服务器&客户端
---@param ItemID int @物品 ID
---@return bool @是否可以使用
function UGCItemSystemV2.IsCanUseV2(ItemID)
end

---Experimental
---返回物品最大堆叠数量
---生效范围：服务器&客户端
---@param ItemID int @物品 ID
---@return int @物品最大堆叠数量
function UGCItemSystemV2.GetItemMaxNumberOfStacksV2(ItemID)
end

---Experimental
---返回物品品质
---生效范围：服务器&客户端
---@param ItemID int @物品 ID
---@return int @物品品质
function UGCItemSystemV2.GetItemQualityV2(ItemID)
end

---Experimental
---返回物品自定义类型
---生效范围：服务器&客户端
---@param ItemID int @物品 ID
---@return string @物品自定义类型
function UGCItemSystemV2.GetItemCustomizedTypeV2(ItemID)
end

---Experimental
---获取物品自定义实例化数据
---生效范围：服务器&客户端
---@param ItemDefineID FItemDefineID @物品DefineID
---@return table @物品自定义实例化数据table
function UGCItemSystemV2.LoadItemCustomData(ItemDefineID)
end

---Experimental
---保存物品自定义实例化数据
---如果在设置了自定义数据后，需要完全清空数据，可以将 ItemCustomData 设为 nil
---生效范围：服务器
---@param ItemDefineID FItemDefineID @物品DefineID
---@param ItemCustomData table @物品自定义实例化数据table
---@return bool @保存成功or失败
function UGCItemSystemV2.SaveItemCustomData(ItemDefineID, ItemCustomData)
end

---Experimental
---通过物品ID创建一个全新的物品实例，并返回 DefineID
---生效范围：服务器
---@param ItemID int @物品 ID
---@return FItemDefineID @物品 DefineID
function UGCItemSystemV2.GetItemDefineID(ItemID)
end

---Experimental
---设置物品通用 Reason
---用于操作物品时指定其中一些行为
---生效范围：服务器
---@param ItemDefineID FItemDefineID @物品 DefineID
---@param Reason int @Reason
function UGCItemSystemV2.SetItemCommonReason(ItemDefineID, Reason)
end

---Experimental
---获取物品通用 Reason
---用于操作物品时指定其中一些行为
---生效范围：服务器
---@param ItemDefineID FItemDefineID @物品 DefineID
---@return int @Reason
function UGCItemSystemV2.GetItemCommonReason(ItemDefineID)
end

---Experimental
---获取装备物品拥有的槽位列表
---生效范围：服务器&客户端
---@param ItemID int @物品ID
---@return FName[] @物品拥有的所有槽位
function UGCItemSystemV2.GetEquipTargetSlots(ItemID)
end

---Experimental
---获取槽位对应的展示名
---生效范围：服务器&客户端
---@param ItemID int @物品ID
---@param SlotName FName @槽位名
---@return FName @物品槽位的展示名称
function UGCItemSystemV2.GetDisplayNameBySlotName(ItemID, SlotName)
end

---Experimental
---获取物品附加在哪个物品上
---生效范围：服务器&客户端
---@param ItemDefineID ItemDefineID @物品 DefineID
---@return bool, ItemDefineID, FName @物品是否正附加在另一个物品上,物品附加的目标物品 DefineID,物品附加的目标物品槽位
function UGCItemSystemV2.GetAttachTargetItem(ItemDefineID)
end

---Experimental
---获取附加在物品上的子物品
---生效范围：服务器&客户端
---@param AttachParentID ItemDefineID @父物品的 DefineID
---@param AttachSlot FName @父物品的槽位名
---@return ItemDefineID @附加在此槽位上的子物品 DefineID
function UGCItemSystemV2.GetAttachChildItem(AttachParentID, AttachSlot)
end

---Experimental
---获取所有附加在物品上的子物品
---生效范围：服务器&客户端
---@param AttachParentID ItemDefineID @父物品的 DefineID
---@return ItemDefineID[] @所有子物品 DefineID, 数组元素与父物品槽位一一对应，可能存在无效的 ItemDefineID
function UGCItemSystemV2.GetAttachChildrenItem(AttachParentID)
end

---Experimental
---获取子物品可以 Attach 到父物品的哪些 Slot(不考虑槽位启用状态)
---生效范围：服务器&客户端
---@param AttachParentID int @父物品的 ItemID
---@param AttachChildID int @子物品的 ItemID
---@return FName[] @所有可装备槽位 FName
function UGCItemSystemV2.GetAttachAllowSlots(AttachParentID, AttachChildID)
end

---Experimental
---获取子物品可以 Attach 到父物品`实例` 的哪些 Slot(考虑槽位启用状态)
---生效范围：服务器&客户端
---@param AttachParentDefineID ItemDefineID @父物品的 ItemID
---@param AttachChildID int @子物品的 ItemID
---@return FName[] @所有可装备槽位 FName
function UGCItemSystemV2.GetAttachAllowSlotsByDefineID(Player, AttachParentDefineID, AttachChildID)
end

---Experimental
---获取品质色的128*128纹理路径
---生效范围：服务器&客户端
---@param QualityRank int @品质等级
---@return string @品质纹理路径
function UGCItemSystemV2.GetQualityTexturePath(QualityRank)
end

---Experimental
---返回物品背包简述
---生效范围：服务器&客户端
---@param ItemID int @物品 ID
---@return string @物品背包简写
function UGCItemSystemV2.GetBackpackSimpleNameV2(ItemID)
end

---Experimental
---获取品质色的128*256纹理路径
---生效范围：服务器&客户端
---@param QualityRank int @品质等级
---@return string @品质纹理路径string
function UGCItemSystemV2.GetBigQualityTexturePath(QualityRank)
end

---Experimental
---获取品质色条纹理路径
---生效范围：服务器&客户端
---@param QualityRank int @品质等级
---@return string @品质纹理路径string
function UGCItemSystemV2.GetQualityBarTexturePath(QualityRank)
end

---Experimental
---获取装备品质色条纹理路径
---生效范围：服务器&客户端
---@param QualityRank int @品质等级
---@return string @品质纹理路径string
function UGCItemSystemV2.GetEquipmentQualityTexturePath(QualityRank)
end

---Experimental
---获取武器配件槽位可用配件的物品ID
---生效范围：服务器&客户端
---@param ItemID int @武器的物品ID
---@param SlotName string @武器槽位名
---@return int[] @可用的配件物品ID
function UGCItemSystemV2.GetWeaponSlotAttachItemIDs(ItemID, SlotName)
end

---Experimental
---根据物品ID查询拾取物
---生效范围：服务器&客户端, 客户端仅查询本地生成的
---@param ItemID int @物品ID
---@return AUGCPickUpWrapperActor[] @拾取物列表
function UGCItemSystemV2.GetPickupWrapperListByItemID(ItemID)
end

---Experimental
---根据自定义类型查询拾取物
---生效范围：服务器&客户端, 客户端仅查询本地生成的
---@param CustomType string @自定义类型
---@return AUGCPickUpWrapperActor[] @拾取物列表
function UGCItemSystemV2.GetPickupWrapperListByCustomType(CustomType)
end

---Experimental
---根据物品Tag查询拾取物
---生效范围：服务器&客户端, 客户端仅查询本地生成的
---@param ItemTag FName @物品Tag
---@return AUGCPickUpWrapperActor[] @拾取物列表
function UGCItemSystemV2.GetPickupWrapperListByItemTag(ItemTag)
end

---Experimental
---启用物品槽位
---生效范围：服务器
---@param DefineID FItemDefineID @物品DefineID
---@param SlotName FName @槽位名
function UGCItemSystemV2.SetEquipSlotEnable(DefineID, SlotName)
end

---Experimental
---获取物品槽位是否启用
---生效范围：服务器&客户端
---@param DefineID FItemDefineID @物品DefineID
---@param SlotName FName @槽位名
---@return bool @是否启用
function UGCItemSystemV2.GetEquipSlotEnable(DefineID, SlotName)
end