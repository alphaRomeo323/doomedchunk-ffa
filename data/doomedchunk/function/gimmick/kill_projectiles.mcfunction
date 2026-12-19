### doomedchunk:gimmick/kill_projectile worldborderの外に出た飛翔物エンティティをkillする
# ストレージ"doomedchunk:rollback"を引数にとって実行すること

# すべての飛翔物にinvalidProjectileをつける
tag @e[type=#doomedchunk:limited_projectiles] add invalidProjectile


# エンダーパールはより強い制約を設ける
# extendなし
$execute unless data storage doomedchunk:rollback extend \
        positioned $(pos_x) -64.0 $(pos_z) \
        positioned ~16.0 ~ ~16.0 \
        run tag @e[type=#doomedchunk:teleport_projectiles,dx=112,dy=384,dz=112] remove invalidProjectile

# extendあり
$execute if data storage doomedchunk:rollback extend \
        positioned $(pos_x) -64.0 $(pos_z) \
        positioned ~16.0 ~ ~16.0 \
        run tag @e[type=#doomedchunk:teleport_projectiles,dx=160,dy=384,dz=160] remove invalidProjectile

#invalidProjectileが残ったエンダーパールのみをkillする
kill @e[type=#doomedchunk:teleport_projectiles,tag=invalidProjectile]

# ロールバック範囲に存在する飛翔物からinvalidProjectileを外す
# extendなし
$execute unless data storage doomedchunk:rollback extend \
        positioned $(pos_x) -64.0 $(pos_z) \
        positioned ~8.0 ~ ~8.0 \
        run tag @e[type=#doomedchunk:limited_projectiles,dx=128,dy=384,dz=128] remove invalidProjectile

# extendあり
$execute if data storage doomedchunk:rollback extend \
        positioned $(pos_x) -64.0 $(pos_z) \
        positioned ~8.0 ~ ~8.0 \
        run tag @e[type=#doomedchunk:limited_projectiles,dx=176,dy=384,dz=176] remove invalidProjectile
#invalidProjectileが残った飛翔物のみをkillする
kill @e[type=#doomedchunk:limited_projectiles,tag=invalidProjectile]

# 終了
return 1