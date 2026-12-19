#> doomedchunk:spectator/kill_camera キルカメラ実行用関数
# あらかじめcamTargetタグでテレポート先を明示すること

# ターゲット付近にテレポート
execute at @n[tag=camTarget] run spreadplayers ~ ~ 3 5 false @s

#カメラをターゲットに向ける
execute as @s at @s run teleport @s ~ ~ ~ facing entity @n[tag=camTarget]

# 一時タグを削除
tag @e[tag=camTarget] remove camTarget
# 終了
return 1