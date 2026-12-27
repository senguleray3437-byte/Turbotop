execute store result score @s tt run data get entity @s Pos[0] 100
scoreboard players operation #px tt = @s tt
scoreboard players operation #px tt -= #cx tt
execute store result score #py tt run data get entity @s Pos[1] 100
scoreboard players operation #py tt -= #cy tt
execute store result score #pz tt run data get entity @s Pos[2] 100
scoreboard players operation #pz tt -= #cz tt
execute unless score @s tt.x = @s tt.x run scoreboard players operation @s tt.x = #px tt
execute unless score @s tt.z = @s tt.z run scoreboard players operation @s tt.z = #pz tt
scoreboard players operation #sx tt = #px tt
scoreboard players operation #sx tt -= @s tt.x
scoreboard players operation #sz tt = #pz tt
scoreboard players operation #sz tt -= @s tt.z
scoreboard players operation @s tt.x = #px tt
scoreboard players operation @s tt.z = #pz tt
scoreboard players operation #dx tt = #bx tt
scoreboard players operation #dx tt -= #px tt
scoreboard players operation #dy tt = #by tt
scoreboard players operation #dy tt -= #py tt
scoreboard players operation #dz tt = #bz tt
scoreboard players operation #dz tt -= #pz tt
execute if score #dx tt matches -220..220 if score #dz tt matches -220..220 if score #dy tt matches -150..250 run function turbotop:carp
