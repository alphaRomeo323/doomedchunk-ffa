### doomedchunk:admin/start マッチ開始トリガーを実行する前に管理権限を持っているかを確認する

# 実行者のstart値をリセット
scoreboard players reset @s start

# 実行者がadminタグを持っていれば実行
execute if entity @s[tag=admin] \
        run return run function doomedchunk:match/timer_summon

# 実行者が一時管理権持ち、且つadminタグ持ちプレイヤーがいない場合、実行
execute if score @s temp_admin matches 1.. \
        unless entity @a[tag=admin] \
        run return run function doomedchunk:match/timer_summon

# それ以外の場合、エラーを出して終了
return run function doomedchunk:error/no_permission