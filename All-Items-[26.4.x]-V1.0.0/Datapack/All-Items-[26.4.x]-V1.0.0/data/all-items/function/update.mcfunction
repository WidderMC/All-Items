#Get left items count
execute store result score #left allitempool run data get storage all-item-pool:data items
scoreboard players operation #done allitempool = #total allitempool
scoreboard players operation #done allitempool -= #left allitempool
execute store result bossbar all-items:progress value run scoreboard players get #done allitempool

#Set item name
$bossbar set all-items:progress name  \
[{"translate":"item.minecraft.$(name)","fallback":"%s","with":[{"translate":"block.minecraft.$(name)"}], \
"color":"gold"},{"text":" "},{"translate":"allitems.icon.$(name)","fallback":"","font":"all-items:icons","color":"white","shadow_color":0}, \
{"text":" ("},{"score":{"name":"#done","objective":"allitempool"}},{"text":" / "},{"score":{"name":"#total","objective":"allitempool"}}, \
{"text":")"}]