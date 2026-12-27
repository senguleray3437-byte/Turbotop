scoreboard players operation #vx tt = #sx tt
scoreboard players operation #vx tt *= #13 tt
scoreboard players operation #vx tt /= #10 tt
scoreboard players operation #vz tt = #sz tt
scoreboard players operation #vz tt *= #13 tt
scoreboard players operation #vz tt /= #10 tt
scoreboard players operation #dx tt *= #15 tt
scoreboard players operation #dx tt /= #100 tt
scoreboard players operation #vx tt += #dx tt
scoreboard players operation #dz tt *= #15 tt
scoreboard players operation #dz tt /= #100 tt
scoreboard players operation #vz tt += #dz tt
execute if score #sx tt matches ..-1 run scoreboard players operation #sx tt *= #-1 tt
execute if score #sz tt matches ..-1 run scoreboard players operation #sz tt *= #-1 tt
scoreboard players operation #vy tt = #sx tt
scoreboard players operation #vy tt += #sz tt
scoreboard players operation #vy tt /= #3 tt
scoreboard players add #vy tt 15
