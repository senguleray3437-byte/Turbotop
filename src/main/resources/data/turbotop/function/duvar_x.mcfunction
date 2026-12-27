$scoreboard players set #bx tt $(s)
$execute if score #vx tt matches $(yon) run scoreboard players operation #vx tt *= #-1 tt
