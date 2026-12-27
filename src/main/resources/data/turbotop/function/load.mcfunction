scoreboard objectives add tt dummy
scoreboard objectives add tt.x dummy
scoreboard objectives add tt.z dummy
scoreboard objectives add tt.gol dummy "Turbo Top"
scoreboard players set #100 tt 100
scoreboard players set #99 tt 99
scoreboard players set #15 tt 15
scoreboard players set #13 tt 13
scoreboard players set #10 tt 10
scoreboard players set #7 tt 7
scoreboard players set #3 tt 3
scoreboard players set #-1 tt -1
tellraw @a {text:"Turbo Top hazır. Kurmak için: /function turbotop:kur",color:"yellow"}
