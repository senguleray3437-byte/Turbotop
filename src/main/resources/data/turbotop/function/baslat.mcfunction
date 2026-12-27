kill @e[tag=tt_ball]
kill @e[type=minecraft:oak_boat,tag=tt_car]
scoreboard players set #bx tt 0
scoreboard players set #by tt 500
scoreboard players set #bz tt 0
scoreboard players set #vx tt 0
scoreboard players set #vy tt 0
scoreboard players set #vz tt 0
scoreboard players set #bekle tt 0
execute at @e[tag=tt_c,limit=1] run summon minecraft:block_display ~ ~5 ~ {Tags:["tt_ball"],teleport_duration:2,block_state:{Name:"minecraft:sea_lantern"},transformation:{translation:[-1f,-1f,-1f],scale:[2f,2f,2f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute at @e[tag=tt_c,limit=1] run tp @a ~ ~ ~-12 0 0
execute at @e[tag=tt_c,limit=1] run summon minecraft:oak_boat ~ ~ ~-12 {Tags:["tt_car"]}
