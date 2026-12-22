scoreboard players set #running allitempool 0
execute store result bossbar all-items:progress value run scoreboard players get #total allitempool
bossbar set all-items:progress name {"text":"All items collected!","color":"green"}
tellraw @a {"text":"You have collected all the items!","color":"green"}
execute as @a at @s run playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 1 1
return 1