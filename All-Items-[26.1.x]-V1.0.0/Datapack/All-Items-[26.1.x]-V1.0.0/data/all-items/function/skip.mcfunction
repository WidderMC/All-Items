$data remove storage all-item-pool:data items[$(i)]
$tellraw @a [{"selector":"@s"},{"text":" skipped "},{"translate":"item.minecraft.$(name)","fallback":"%s","with":[{"translate":"block.minecraft.$(name)"}],"color":"gray"}]
execute as @a at @s run playsound minecraft:entity.enderman.teleport master @s ~ ~ ~ 1 1
function all-items:item