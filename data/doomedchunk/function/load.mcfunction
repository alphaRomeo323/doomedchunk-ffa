# ワールドが読み込まれたときに実行する関数

# storageが存在しなければ、安全のため終了
execute unless function dc_dev:check/storage \
        run return fail

# auto_execのスコアが設定されていなかったら、警告して実行終了
execute unless score #exec_main preset matches 1.. \
        run return run function doomedchunk:error/no_exec_main

# 初期化を行う
# 進行中のマッチがあれば、それを強制的に終了する
function doomedchunk:match/timer_kill

# scheduleを停止
schedule clear doomedchunk:schedule/half_min
schedule clear doomedchunk:schedule/sec
schedule clear doomedchunk:match/timer_kill

# freeze_world_genのpresetが設定されていなければ、ワールドを再生成する
execute unless score #freeze_world_gen preset matches 1.. \
        run function doomedchunk:generate
# リスポーン地点チェック用のクリーパーをキルする
function dc_dev:schedule/delete_respawn_checker

# 初期化が完了したことをログに残す
tellraw @a {"text":"初期化が完了しました","color":"yellow"}

# debug_logが設定されていた場合、何もせず終了
execute if score #debug_log preset matches 1.. \
        run return 2

# log_debugのpresetが設定されていなければ、debugデバッグ関係のゲームルールを無効にする
execute unless score #log_debug preset matches 1.. \
        run function dc_dev:disable_debug_log

return 1