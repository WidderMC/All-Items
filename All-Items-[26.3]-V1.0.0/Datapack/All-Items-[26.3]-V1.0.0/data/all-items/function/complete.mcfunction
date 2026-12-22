$data remove storage all-item-pool:data items[$(i)]
execute as @a at @s run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 1 1
function all-items:item
return 1