scoreboard players set #by tt 100
scoreboard players operation #vy tt *= #-1 tt
scoreboard players operation #vy tt *= #7 tt
scoreboard players operation #vy tt /= #10 tt
execute if score #vy tt matches ..7 run scoreboard players set #vy tt 0
