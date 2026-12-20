### doomedchunk:player/respawn/start_wait リスポーン待機部屋にリスポーンした時に実行される関数
#プレイヤーがリスポーン待機場所でスポーンすると発火する

# 待機タグをつける
tag @s add waitRespawn

# ゲームモードをspectatorにする
gamemode spectator @s

# キルカメラ準備 (実行対象が変わるため、calcに渡す)
scoreboard players operation #killPlayerSearch calc = @s death_number

# キルしたプレイヤーが生存しているかをチェックする
execute as @e[scores={kill_number=1..}] \
        if score @s kill_number = #killPlayerSearch calc \
        run tag @s add camTarget

# camTargetがいれば、キルカメラを実行
execute as @s if entity @e[tag=camTarget] \
        run return run function doomedchunk:spectator/player_camera
# 終了
return 2