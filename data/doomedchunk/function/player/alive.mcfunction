### doomedchunk:player/alive 生存しているプレイヤーに対して行う動作
# living_timeを1tick増やす
scoreboard players add @s living_time 1

# 透明化しておらずhighlightLivingTimeより長く生きていたら、ハイライトを行いタイマーを巻き戻す
execute if score @s[nbt=!{active_effects:[{id:"minecraft:invisibility"}]}] living_time >= #highlightLivingTime preset \
        run effect give @s minecraft:glowing 3 0 false
execute if score @s[nbt=!{active_effects:[{id:"minecraft:invisibility"}]}] living_time >= #highlightLivingTime preset \
        run scoreboard players operation @s living_time = #highlightReset preset