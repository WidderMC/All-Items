scoreboard players set #running allitempool 0
bossbar remove all-items:progress
tellraw @a [{"selector":"@s"},{"text":" stopped the All-Items challenge.","color":"red"}]