---Experimental
---@class UGCGameplayTagSystem @GameplayTag接口库
UGCGameplayTagSystem = {}

---Experimental
---@class UGCGameplayTag @UGCGameplayTag
local UGCGameplayTag = {}

---Experimental
---返回 UGCGamePlayTag 的字符串
---@return string
function UGCGameplayTag.__tostring()
end

---Experimental
---检查当前这个 UGCGameplayTag 是否合法
---@return boolean
function UGCGameplayTag.IsValid()
end

---Experimental
---根据字符串获取FGameplayTag
---生效范围：服务器&客户端
---@param TagString string @Tag的字符串
---@return FGameplayTag @是否为合法的Tag
function UGCGameplayTagSystem.RequestGameplayTag(TagString)
end

---Experimental
---检查一个Tag是否合法
---生效范围：服务器&客户端
---@param Tag UGCGameplayTag|string|FGameplayTag @Tag
---@return bool @是否为合法的Tag
function UGCGameplayTagSystem.IsValidTag(Tag)
end

---Experimental
---检查一个Tag是否是UGCGameplayTag
---生效范围：服务器&客户端
---@param Tag UGCGameplayTag @UGCGameplayTag的lua对象
---@return bool @是否为UGCGameplayTag
function UGCGameplayTagSystem.IsUGCGameplayTag(Tag)
end

---Experimental
---检查TagA是否与TagB匹配
---生效范围：服务器&客户端
---@param TagA UGCGameplayTag|string|FGameplayTag @Tag
---@param TagB UGCGameplayTag|string|FGameplayTag @Tag
---@param bExactMatch bool @是否精确匹配
---@return bool @是否匹配
function UGCGameplayTagSystem.MatchesTag(TagA, TagB, bExactMatch)
end

---Experimental
---检查TagA是否与TagB相等
---生效范围：服务器&客户端
---@param TagA UGCGameplayTag|string|FGameplayTag @Tag
---@param TagB UGCGameplayTag|string|FGameplayTag @Tag
---@return bool @是否相等
function UGCGameplayTagSystem.EqualsTag(TagA, TagB)
end

---Experimental
---创建一个空的FFGameplayTagContainer
---生效范围：服务器&客户端
---@return FGameplayTagContainer @空的FGameplayTagContainer
function UGCGameplayTagSystem.CreateGameplayTagContainer()
end

---Experimental
---创建一个包含指定FGameplayTag的FGameplayTagContainer
---生效范围：服务器&客户端
---@param SingleTag UGCGameplayTag|string|FGameplayTag @传入FGameplayTagContainer中的FGameplayTag
---@return FGameplayTagContainer @包含传入FGameplayTag的GameplayTagContainer
function UGCGameplayTagSystem.CreateGameplayTagContainerFromTag(SingleTag)
end

---Experimental
---创建一个包含一组FGameplayTag的FGameplayTagContainer
---生效范围：服务器&客户端
---@param GameplayTags FGameplayTag[] @传入FGameplayTagContainer中的FGameplayTags
---@return FGameplayTagContainer @包含传入FGameplayTags的GameplayTagContainer
function UGCGameplayTagSystem.CreateGameplayTagContainerFromArray(GameplayTags)
end

---Experimental
---将单个FGameplayTag添加到传入的FGameplayTagContainer中
---生效范围：服务器&客户端
---@param TagContainer FGameplayTagContainer @要追加到的FGameplayTagContainer
---@param Tag FGameplayTag @要添加到FGameplayTagContainer中的FGameplayTag
function UGCGameplayTagSystem.AddGameplayTagToContainer(TagContainer, Tag)
end

---Experimental
---从传入的FGameplayTagContainer中移除单个FGameplayTag，若找到并移除则返回 true ，否则返回 false
---生效范围：服务器&客户端
---@param TagContainer FGameplayTagContainer @要从中移除的FGameplayTagContainer
---@param Tag FGameplayTag @要从FGameplayTagContainer中移除的FGameplayTag
---@return bool @是否成功移除
function UGCGameplayTagSystem.RemoveGameplayTagFromContainer(TagContainer, Tag)
end

---Experimental
---检查FGameplayTagContainer是否包含特定的FGameplayTag
---生效范围：服务器&客户端
---@param TagContainer FGameplayTagContainer @要从中查找指定FGameplayTag的FGameplayTagContainer
---@param Tag FGameplayTag @要从FGameplayTagContainer中检查的FGameplayTag
---@param bExactMatch bool @是否精确匹配
---@return bool @是否包含Tag
function UGCGameplayTagSystem.HasTag(TagContainer, Tag, bExactMatch)
end

UGCGameplayTagSystem.Tags.PawnState = nil
UGCGameplayTagSystem.Tags.PawnState.Action = nil
UGCGameplayTagSystem.Tags.PawnState.Action.HoldGrenade = nil
UGCGameplayTagSystem.Tags.PawnState.Action.HoldWeapon = nil
UGCGameplayTagSystem.Tags.PawnState.Action.Jump = nil
UGCGameplayTagSystem.Tags.PawnState.Action.MeleeAttack = nil
UGCGameplayTagSystem.Tags.PawnState.Action.Sprint = nil
UGCGameplayTagSystem.Tags.PawnState.Action.SwitchWeapon = nil
UGCGameplayTagSystem.Tags.PawnState.Action.UseConsumables = nil
UGCGameplayTagSystem.Tags.PawnState.Action.Vault = nil
UGCGameplayTagSystem.Tags.PawnState.ActivatingSkill = nil
UGCGameplayTagSystem.Tags.PawnState.ActivatingSkill.Casting = nil
UGCGameplayTagSystem.Tags.PawnState.ActivatingSkill.Casting.NoAnimation = nil
UGCGameplayTagSystem.Tags.PawnState.ActivatingSkill.Casting.NoAnimation.Active = nil
UGCGameplayTagSystem.Tags.PawnState.ActivatingSkill.Casting.NoAnimation.Passive = nil
UGCGameplayTagSystem.Tags.PawnState.ActivatingSkill.Casting.HasAnimation = nil
UGCGameplayTagSystem.Tags.PawnState.ActivatingSkill.Casting.HasAnimation.Move = nil
UGCGameplayTagSystem.Tags.PawnState.ActivatingSkill.Casting.HasAnimation.Limit = nil
UGCGameplayTagSystem.Tags.PawnState.ActivatingSkill.Selecting = nil
UGCGameplayTagSystem.Tags.PawnState.ActivatingSkill.Charging = nil
UGCGameplayTagSystem.Tags.PawnState.ActivatingSkill.Charging.Move = nil
UGCGameplayTagSystem.Tags.PawnState.ActivatingSkill.Charging.Limit = nil
UGCGameplayTagSystem.Tags.PawnState.ActivatingSkill.Passive = nil
UGCGameplayTagSystem.Tags.PawnState.Dead = nil
UGCGameplayTagSystem.Tags.PawnState.Dying = nil
UGCGameplayTagSystem.Tags.PawnState.Gun = nil
UGCGameplayTagSystem.Tags.PawnState.Gun.GunADS = nil
UGCGameplayTagSystem.Tags.PawnState.Gun.GunFire = nil
UGCGameplayTagSystem.Tags.PawnState.Gun.GunRelod = nil
UGCGameplayTagSystem.Tags.PawnState.Interacting = nil
UGCGameplayTagSystem.Tags.PawnState.Movement = nil
UGCGameplayTagSystem.Tags.PawnState.Movement.Flying = nil
UGCGameplayTagSystem.Tags.PawnState.Movement.Swimming = nil
UGCGameplayTagSystem.Tags.PawnState.Movement.Walking = nil
UGCGameplayTagSystem.Tags.PawnState.Pose = nil
UGCGameplayTagSystem.Tags.PawnState.Pose.Crouch = nil
UGCGameplayTagSystem.Tags.PawnState.Pose.Prone = nil
UGCGameplayTagSystem.Tags.PawnState.Pose.Stand = nil
UGCGameplayTagSystem.Tags.PawnState.SwitchPP = nil
UGCGameplayTagSystem.Tags.PawnState.Vehicle = nil
UGCGameplayTagSystem.Tags.PawnState.Vehicle.DriveVehicle = nil
UGCGameplayTagSystem.Tags.PawnState.Vehicle.InVehicle = nil
UGCGameplayTagSystem.Tags.PawnState.Vehicle.LeanOutVehicle = nil
