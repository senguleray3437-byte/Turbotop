execute store result score #cx tt run data get entity @e[tag=tt_c,limit=1] Pos[0] 100
execute store result score #cy tt run data get entity @e[tag=tt_c,limit=1] Pos[1] 100
execute store result score #cz tt run data get entity @e[tag=tt_c,limit=1] Pos[2] 100
execute as @a run function turbotop:vur
scoreboard players remove #vy tt 4
scoreboard players operation #vx tt *= #99 tt
scoreboard players operation #vx tt /= #100 tt
scoreboard players operation #vz tt *= #99 tt
scoreboard players operation #vz tt /= #100 tt
execute if score #vx tt matches 150.. run scoreboard players set #vx tt 150
execute if score #vx tt matches ..-150 run scoreboard players set #vx tt -150
execute if score #vz tt matches 150.. run scoreboard players set #vz tt 150
execute if score #vz tt matches ..-150 run scoreboard players set #vz tt -150
scoreboard players operation #bx tt += #vx tt
scoreboard players operation #by tt += #vy tt
scoreboard players operation #bz tt += #vz tt
execute if score #by tt matches ..99 run function turbotop:zemin
execute if score #bx tt matches 1900.. run function turbotop:duvar_x {s:1900,yon:"1.."}
execute if score #bx tt matches ..-1900 run function turbotop:duvar_x {s:-1900,yon:"..-1"}
scoreboard players set #agiz tt 0
execute if score #bx tt matches -400..400 if score #by tt matches ..300 run scoreboard players set #agiz tt 1
execute if score #agiz tt matches 0 if score #bz tt matches 3100.. run function turbotop:duvar_z {s:3100,yon:"1.."}
execute if score #agiz tt matches 0 if score #bz tt matches ..-3100 run function turbotop:duvar_z {s:-3100,yon:"..-1"}
execute store result storage turbotop:m x double 0.01 run scoreboard players get #bx tt
execute store result storage turbotop:m y double 0.01 run scoreboard players get #by tt
execute store result storage turbotop:m z double 0.01 run scoreboard players get #bz tt
function turbotop:tasi with storage turbotop:m
execute if score #bz tt matches 3350.. run function turbotop:gol {takim:"Mavi",renk:"aqua"}
execute if score #bz tt matches ..-3350 run function turbotop:gol {takim:"Turuncu",renk:"gold"}
