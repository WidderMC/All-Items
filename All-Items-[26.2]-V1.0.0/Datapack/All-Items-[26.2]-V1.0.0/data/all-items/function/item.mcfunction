#Get all left items
execute store result score #size allitempool run data get storage all-item-pool:data items
execute if score #size allitempool matches 0 run return run function all-items:finish

#Get index
execute store result score #r allitempool run random value 0..2147483646
scoreboard players operation #r allitempool %= #size allitempool

#Pick item
execute store result storage all-item-pool:data args.i int 1 run scoreboard players get #r allitempool
function all-items:pick with storage all-item-pool:data args