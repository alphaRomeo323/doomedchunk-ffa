#> doomedchunk:spectator/player_camera キルカメラ実行用関数
# あらかじめcamTargetタグでテレポート先を明示すること

# 実行対象が変わるため一時的にタグ付け
tag @s add spetatorPlayer

#カメラをターゲットに向ける
execute anchored eyes \
        as @n[tag=camTarget] at @s positioned ^ ^ ^5 \
        run teleport @p[tag=spetatorPlayer] ~ ~ ~ \
            facing entity @n[tag=camTarget]

# 一時タグを削除
tag @e[tag=camTarget] remove camTarget
tag @e[tag=spetatorPlayer] remove spetatorPlayer

# 終了
return 1