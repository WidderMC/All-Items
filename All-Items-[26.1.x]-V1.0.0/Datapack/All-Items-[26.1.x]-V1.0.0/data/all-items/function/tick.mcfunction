#Help
scoreboard players enable @a all-items-info
execute if score #running allitempool matches 1 as @a[scores={all-items-info=1..}] run tellraw @s [{"text":"Current item: ","color":"gold"},{"nbt":"args.item","storage":"all-item-pool:data","color":"white"}]
execute unless score #running allitempool matches 1 as @a[scores={all-items-info=1..}] run tellraw @s {"text":"No challenge is running.","color":"red"}
scoreboard players reset @a[scores={all-items-info=1..}] all-items-info

#Stop via Trigger
execute as @a[scores={stop-all-items=1..}] run function all-items:stop
scoreboard players reset @a[scores={stop-all-items=1..}] stop-all-items
scoreboard players enable @a stop-all-items

#Start via Trigger
execute if score #running allitempool matches 1 as @a[scores={enable-all-items=64},limit=1] run function all-items:skip with storage all-item-pool:data args
execute as @a[scores={enable-all-items=1}] run function all-items:start
scoreboard players reset @a[scores={enable-all-items=1..}] enable-all-items
scoreboard players enable @a enable-all-items
execute unless score #running allitempool matches 1 run return 0

#Update bosbar and chack player hand
bossbar set all-items:progress players @a
function all-items:check with storage all-item-pool:data args