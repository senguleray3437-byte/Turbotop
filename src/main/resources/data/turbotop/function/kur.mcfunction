kill @e[tag=tt_c]
kill @e[tag=tt_ball]
kill @e[type=minecraft:oak_boat,tag=tt_car]
execute align xyz positioned ~0.5 ~ ~0.5 run summon minecraft:marker ~ ~ ~ {Tags:["tt_c"]}
execute at @e[tag=tt_c,limit=1] run function turbotop:saha
scoreboard players set Mavi tt.gol 0
scoreboard players set Turuncu tt.gol 0
scoreboard objectives setdisplay sidebar tt.gol
function turbotop:baslat
