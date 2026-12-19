### doomedchunk:match/init マッチの初期化を行う

# 参加者をタグ付け
team join in_game @a[gamemode=!spectator]

# 参加者を数え上げ、3人以下であれば少人数マッチであることをタグ付け
execute store result score #players calc \
        if entity @a[team=in_game]
execute if score #players calc matches ..3 \
        run tag @e[tag=matchTimer] add smallMatch
execute if score #players calc matches ..3 \
        run tellraw @a {"text":"参加者が少ないため、少人数マッチとなります","color":"yellow","bold":true}

# ゲームレベルを現在値にそろえる
scoreboard players operation @a[team=in_game] match_level \
                                = #matchLevel match_level

# change_pickaxeが1以上なら破壊ツールをツルハシに置き換える
execute if score #change_pickaxe preset matches 1.. \
        run tag @a[team=in_game] add pickaxe
execute unless score #change_pickaxe preset matches 1.. \
        run tag @a[team=in_game] remove pickaxe

# change_intermediateが1以上なら5.56mm弾を7.62mm弾に置き換える
execute if score #change_intermediate preset matches 1.. \
        run tag @a[team=in_game] add 762x39
execute unless score #change_intermediate preset matches 1.. \
        run tag @a[team=in_game] remove 762x39

# change_pistolが1以上なら9mm弾を45ACP弾に置き換える
execute if score #change_intermediate preset matches 1.. \
        run tag @a[team=in_game] add 45acp
execute unless score #change_intermediate preset matches 1.. \
        run tag @a[team=in_game] remove 45acp

# インベントリクリア
clear @a[team=in_game]

# フィールドに転送
gamemode adventure @a[team=in_game]
execute as @a[team=in_game] run function doomedchunk:player/respawn/field

# フィールドに固定
execute as @a[team=in_game] \
        run attribute @s minecraft:generic.movement_speed \
                        modifier add doomedchunk:limit -1 add_value
execute as @a[team=in_game] \
        run attribute @s minecraft:generic.jump_strength \
                        modifier add doomedchunk:limit -1 add_value
# スコアボードの初期化
scoreboard players set * kills 0

# Tipsを表示
execute as @a run function doomedchunk:display/tips

# 残り時間を設定
# calcに計算用定数を用意
scoreboard players set #hundred calc 100
scoreboard players set #tickToSec calc 20
scoreboard players set #tickToMin calc 1200
scoreboard players set #secToMin calc 60
# tickからmssに直す
scoreboard players operation remaining: count = #matchTime preset
scoreboard players operation remaining: calc = #matchTime preset
scoreboard players operation remaining: count /= #tickToSec calc
scoreboard players operation remaining: count %= #secToMin calc
scoreboard players operation remaining: calc /= #tickToMin calc
scoreboard players operation remaining: calc *= #hundred calc
scoreboard players operation remaining: count += remaining: calc
