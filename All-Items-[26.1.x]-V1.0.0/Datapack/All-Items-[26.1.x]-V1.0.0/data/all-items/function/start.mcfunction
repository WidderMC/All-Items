execute if score #running allitempool matches 1 run return fail
function all-items:26.1.x-items
execute store result score #total allitempool run data get storage all-item-pool:data items

#Setup bossbar
bossbar add all-items:progress {"text":"Items"}
bossbar set all-items:progress color yellow
bossbar set all-items:progress style progress
execute store result bossbar all-items:progress max run scoreboard players get #total allitempool
bossbar set all-items:progress players @a
bossbar set all-items:progress visible true

scoreboard players set #running allitempool 1
function all-items:item