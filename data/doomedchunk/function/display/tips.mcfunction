#> doomedchunk:tips 役立つヒントを表示する

# 呼び出しに用いたスコアボードをセット
scoreboard players reset @s tips

# ランダム選定
# 既に値がセットされていればスルー
execute unless score #tips_number calc matches 1.. \
        store result score #tips_number calc \
        run random value 1..39
# Tips
tellraw @s {"type":"text", "text":"★Tips:","color":"aqua"}


## 操作に関するTips
execute if score #tips_number calc matches 1 \
        run tellraw @s \
{ \
    "color": "aqua", \
    "translate": "doomedchunk.tips.1", \
    "fallback": "インベントリやチェストを開いたまま%s, %s, %s, %sで移動ができます", \
    "with": [ \
        {"keybind": "key.forward", "color":"white"}, \
        {"keybind": "key.left", "color":"white"}, \
        {"keybind": "key.back", "color":"white"}, \
        {"keybind": "key.right", "color":"white"} \
    ] \
}

execute if score #tips_number calc matches 2 \
        run tellraw @s \
{ \
    "color": "aqua", \
    "translate": "doomedchunk.tips.2", \
    "fallback": "%sで匍匐ができます 被弾面積が小さくなるため狙撃時に活用しましょう", \
    "with": [ \
        {"keybind": "key.tacz.crawl.desc", "color":"white"} \
    ] \
}

execute if score #tips_number calc matches 3 \
        run tellraw @s \
{ \
    "color": "aqua", \
    "translate": "doomedchunk.tips.3", \
    "fallback": "スニーク(%s)や匍匐(%s), ADS(%s)をしたほうが精度は上がります その分移動速度は下がります", \
    "with": [ \
        {"keybind": "key.sneak", "color":"white"}, \
        {"keybind": "key.tacz.crawl.desc", "color":"white"}, \
        {"keybind": "key.tacz.aim.desc", "color":"white"} \
    ] \
}

execute if score #tips_number calc matches 4 \
        run tellraw @s \
{ \
    "color": "aqua", \
    "translate": "doomedchunk.tips.4", \
    "fallback": "銃を手に持つと重さで移動速度が低下します より大きな銃ほど低下量は大きくなります" \
}

execute if score #tips_number calc matches 5 \
        run tellraw @s \
{ \
    "color": "aqua", \
    "translate": "doomedchunk.tips.5", \
    "fallback": "よく使う武器を%sキーでオフハンドに収納することで, 再度%1$sで切替動作ができます", \
    "with": [ \
        {"keybind": "key.swapOffhand", "color":"white"} \
    ] \
}

execute if score #tips_number calc matches 6 \
        run tellraw @s \
{ \
    "color": "aqua", \
    "translate": "doomedchunk.tips.6", \
    "fallback": "%sはメインハンドまたはオフハンドに入れておくことで発動します %sを押す必要はありません", \
    "with": [ \
        { \
            "translate":"item.minecraft.shield", \
            "color":"white", \
            "hoverEvent": { \
                "action": "show_item","contents": {"id": "minecraft:shield"} \   
            } \      
        }, \
        {"keybind": "key.use"} \
    ] \
}

execute if score #tips_number calc matches 7 \
        run tellraw @s \
{ \
    "color": "aqua", \
    "translate": "doomedchunk.tips.7", \
    "fallback": "%sをオフハンドに装備していても, 銃を持っている間は発動しません", \
    "with": [ \
        { \
            "translate":"item.minecraft.shield", \
            "color":"white", \
            "hoverEvent": { \
                "action": "show_item","contents": {"id": "minecraft:shield"} \   
            } \      
        } \
    ] \
}

execute if score #tips_number calc matches 8 \
        run tellraw @s \
{ \
    "color": "aqua", \
    "translate": "doomedchunk.tips.8", \
    "fallback": "%sは%sを長押ししてピンを抜き, カーソル下の白いゲージが溜まりきることで投擲が可能になります", \
    "with": [ \
        { \
            "translate":"", \
            "fallback": "グレネード", \
            "color":"white", \
            "hoverEvent": { \
                "action": "show_item","contents": {"id": "lrtactical:throwable", "components": {"minecraft:custom_data": {"ThrowableId":"lrtactical:m67"}}} \   
            } \      
        }, \
        {"keybind": "key.use"} \
    ] \
}

execute if score #tips_number calc matches 9 \
        run tellraw @s \
{ \
    "color": "aqua", \
    "translate": "doomedchunk.tips.9", \
    "fallback": "銃を持った際は%sがADSに割り当てられ使用できません 銃を持ちながらチェスト・死体を開く際は%sを使用します", \
    "with": [ \
        {"keybind": "key.use", "color":"white"}, \
        {"keybind": "key.tacz.interact.desc", "color":"white"} \
    ] \
}

execute if score #tips_number calc matches 10 \
        run tellraw @s \
{ \
    "color": "aqua", \
    "translate": "doomedchunk.tips.37", \
    "fallback": "銃に装備されている一部のスコープは, %sで覗きながら%sを押して倍率変更もしくはサイト切替が可能です", \
    "with": [ \
        {"keybind": "key.tacz.aim.desc", "color":"white"}, \
        {"keybind": "key.tacz.zoom.desc", "color":"white"} \
    ] \
}

execute if score #tips_number calc matches 11 \
        run tellraw @s \
{ \
    "color": "aqua", \
    "translate": "doomedchunk.tips.38", \
    "fallback": "銃のリロードには%sを使用します", \
    "with": [ \
        {"keybind": "key.tacz.reload.desc", "color":"white"} \
    ] \
},

execute if score #tips_number calc matches 12 \
        run tellraw @s \
{ \
    "color": "aqua", \
    "translate": "doomedchunk.tips.44", \
    "fallback": "%sは%sを押しながら投げると飛距離を弱められます 近場の敵に有効です", \
    "with": [ \
        { \
            "translate":"", \
            "fallback": "グレネード", \
            "color":"white", \
            "hoverEvent": { \
                "action": "show_item","contents": {"id": "lrtactical:throwable", "components": {"minecraft:custom_data": {"ThrowableId":"lrtactical:m67"}}} \   
            } \      
        }, \
        {"keybind": "key.sneak"} \
    ] \
}

## アイテムについてのTips

execute if score #tips_number calc matches 13 \
        run tellraw @s \
{ \
    "color": "aqua", \
    "translate": "doomedchunk.tips.10", \
    "fallback": "%sは真下にたたきつけることで即座に32の追加体力を得ます 間違えて敵に投げないよう注意してください", \
    "with": [ \
        { \
            "translate":"item.doomedchunk.potion.absorption_weak.name", \
            "fallback": "インスタントシールド", \
            "color":"white" \      
        } \
    ] \
}

execute if score #tips_number calc matches 14 \
        run tellraw @s \
{ \
    "color": "aqua", \
    "translate": "doomedchunk.tips.11", \
    "fallback": "%s(黄色のゲージ)を維持することは長期戦で有利になります", \
    "with": [ \
        { \
            "translate":"effect.minecraft.absorption" \
        } \
    ] \
}

execute if score #tips_number calc matches 15 \
        run tellraw @s \
{ \
    "color": "aqua", \
    "translate": "doomedchunk.tips.12", \
    "fallback": "満腹度を高めに維持すると水中移動速度が向上します" \
}

execute if score #tips_number calc matches 16 \
        run tellraw @s \
{ \
    "color": "aqua", \
    "translate": "doomedchunk.tips.13", \
    "fallback": "%sは一個当たり体力を13回復します (ダッシュ・%sデバフなどにより回復量は減少する場合があります)", \
        "with": [ \
        { \
            "translate":"item.minecraft.bread", \
            "color":"white", \
            "hoverEvent": { \
                "action": "show_item","contents": {"id": "minecraft:bread"} \   
            } \      
        }, \
        {"translate":"effect.minecraft.hunger"} \
    ] \
}

execute if score #tips_number calc matches 17 \
        run tellraw @s \
{ \
    "color": "aqua", \
    "translate": "doomedchunk.tips.14", \
    "fallback": "%sは満腹状態でも食べられます", \
        "with": [ \
        { \
            "translate":"item.minecraft.bread", \
            "color":"white", \
            "hoverEvent": { \
                "action": "show_item","contents": {"id": "minecraft:bread"} \   
            } \      
        } \
    ] \
}

execute if score #tips_number calc matches 18 \
        run tellraw @s \
{ \
    "color": "aqua", \
    "translate": "doomedchunk.tips.15", \
    "fallback": "防具は胴体のみが出現します 胴防具スロットに%s", \
        "with": [ \
        { \
            "translate":"item.doomedchunk.armor.desc", \
            "fallback": "装備すると対応する防具一式が自動装備されます" \
        } \
    ] \
}

execute if score #tips_number calc matches 19 \
        run tellraw @s \
{ \
    "color": "aqua", \
    "translate": "doomedchunk.tips.16", \
    "fallback": "防具は装備しないと効果がないよ！" \
}

execute if score #tips_number calc matches 20 \
        run tellraw @s \
{ \
    "color": "aqua", \
    "translate": "doomedchunk.tips.17", \
    "fallback": "%sは一撃必殺級のダメージを持ちます %sと組み合わせて使いましょう", \
    "with": [ \
        { \
            "translate":"item.minecraft.iron_sword", \
            "color":"white", \
            "hoverEvent": { \
                "action": "show_item","contents": {"id": "minecraft:iron_sword", "components": {"attribute_modifiers": {"modifiers": [\
                    {"id": "doomedchunk:melee_buff", "type": "minecraft:generic.attack_damage","operation": "add_value","amount": 44,"slot": "mainhand"} \
                ]}}} \   
            } \      
        }, \
        { \
            "translate":"item.minecraft.shield", \
            "color":"white", \
            "hoverEvent": { \
                "action": "show_item","contents": {"id": "minecraft:shield"} \   
            } \      
        } \
    ] \
}

execute if score #tips_number calc matches 21 \
        run tellraw @s \
{ \
    "color": "aqua", \
    "translate": "doomedchunk.tips.18", \
    "fallback": "%sや%sには耐久値が設定されており、ダメージを受けすぎると壊れます", \
    "with": [ \
        {"translate":"", "fallback": "防具", "color":"white"}, \
        { \
            "translate":"item.minecraft.shield", \
            "color":"white", \
            "hoverEvent": { \
                "action": "show_item","contents": {"id": "minecraft:shield"} \   
            } \      
        } \
    ] \
}

execute if score #tips_number calc matches 22 \
        run tellraw @s \
{ \
    "color": "aqua", \
    "translate": "doomedchunk.tips.19", \
    "fallback": "%sや%sを使って簡易的な防御陣地を構築しましょう", \
    "with": [ \
        { \
            "translate":"block.minecraft.red_sand", \
            "color":"white", \
            "hoverEvent": { \
                "action": "show_item","contents": {"id": "minecraft:red_sand"} \   
            } \      
        }, \
        { \
            "translate":"item.minecraft.diamond_shovel", \
            "color":"white", \
            "hoverEvent": { \
                "action": "show_item","contents": {"id": "minecraft:diamond_shovel"} \   
            } \      
        } \
    ] \
}

execute if score #tips_number calc matches 23 \
        run tellraw @s \
{ \
    "color": "aqua", \
    "translate": "doomedchunk.tips.20", \
    "fallback": "建物や防御陣地に籠っている敵は%sや%sで吹き飛ばしましょう", \
    "with": [ \
        { \
            "translate":"tacz.gun.rpg7.name", \
            "color":"white", \
            "hoverEvent": { \
                "action": "show_item","contents": {"id": "tacz:modern_kinetic_gun", "components": {"minecraft:custom_data": {"GunId":"tacz:rpg7"}}} \   
            } \      
        }, \
        { \
            "translate":"item.lrtactical.rgn", \
            "color":"white", \
            "hoverEvent": { \
                "action": "show_item","contents": {"id": "lrtactical:throwable", "components": {"minecraft:custom_data": {"ThrowableId":"lrtactical:rgn"}}} \   
            } \      
        } \
    ] \
}


execute if score #tips_number calc matches 24 \
        run tellraw @s \
{ \
    "color": "aqua", \
    "translate": "doomedchunk.tips.21", \
    "fallback": "いやがらせには%sや各種残留ポーションが効果的です", \
    "with": [ \
        { \
            "translate":"item.lrtactical.flash_grenade", \
            "color":"white", \
            "hoverEvent": { \
                "action": "show_item","contents": {"id": "lrtactical:throwable", "components": {"minecraft:custom_data": {"ThrowableId":"lrtactical:flash_grenade"}}} \   
            } \      
        } \
    ] \
}

execute if score #tips_number calc matches 25 \
        run tellraw @s \
{ \
    "color": "aqua", \
    "translate": "doomedchunk.tips.22", \
    "fallback": "%sはピンを抜いてから2.5秒後に爆発します", \
    "with": [ \
        { \
            "translate":"item.lrtactical.m67", \
            "color":"white", \
            "hoverEvent": { \
                "action": "show_item","contents": {"id": "lrtactical:throwable", "components": {"minecraft:custom_data": {"ThrowableId":"lrtactical:m67"}}} \   
            } \      
        } \
    ] \
}

execute if score #tips_number calc matches 26 \
        run tellraw @s \
{ \
    "color": "aqua", \
    "translate": "doomedchunk.tips.23", \
    "fallback": "%sは他のグレネードよりも素早く投げられます", \
    "with": [ \
        { \
            "translate":"item.lrtactical.rgn", \
            "color":"white", \
            "hoverEvent": { \
                "action": "show_item","contents": {"id": "lrtactical:throwable", "components": {"minecraft:custom_data": {"ThrowableId":"lrtactical:rgn"}}} \   
            } \      
        } \
    ] \
}

execute if score #tips_number calc matches 27 \
        run tellraw @s \
{ \
    "color": "aqua", \
    "translate": "doomedchunk.tips.24", \
    "fallback": "%sの爆発を直視すると画面がホワイトアウトします 自分が投げた場合も例外ではありません", \
    "with": [ \
        { \
            "translate":"item.lrtactical.flash_grenade", \
            "color":"white", \
            "hoverEvent": { \
                "action": "show_item","contents": {"id": "lrtactical:throwable", "components": {"minecraft:custom_data": {"ThrowableId":"lrtactical:flash_grenade"}}} \   
            } \      
        } \
    ] \
}

execute if score #tips_number calc matches 28 \
        run tellraw @s \
{ \
    "color": "aqua", \
    "translate": "doomedchunk.tips.25", \
    "fallback": "銃や防具、ツールには%sがついている可能性があります", \
    "with": [ \
        {"translate":"enchantment.minecraft.vanishing_curse"} \
    ] \
}

execute if score #tips_number calc matches 29 \
        run tellraw @s \
{ \
    "color": "aqua", \
    "translate": "doomedchunk.tips.26", \
    "fallback": "%sは30秒間、移動速度が40%%上昇します", \
    "with": [ \
        {"translate":"item.doomedchunk.potion.speed.name", "fallback": "興奮剤", "color": "white"} \
    ] \
}

execute if score #tips_number calc matches 30 \
        run tellraw @s \
{ \
    "color": "aqua", \
    "translate": "doomedchunk.tips.27", \
    "fallback": "%sは20秒間、ほぼすべてのダメージの40%%をカットします 銃の%sも%1$sには無力です", \
    "with": [ \
        {"translate":"item.doomedchunk.potion.resistance.name", "fallback": "マジックアーマー", "color": "white"}, \
        {"translate":"gui.tacz.gun_refit.property_diagrams.armor_ignore"} \
    ] \
}

execute if score #tips_number calc matches 31 \
        run tellraw @s \
{ \
    "color": "aqua", \
    "translate": "doomedchunk.tips.28", \
    "fallback": "%sは30秒間透明になります 防具は透明にはなりません", \
    "with": [ \
        {"translate":"item.minecraft.potion.effect.invisibility", "color": "white"} \
    ] \
}

execute if score #tips_number calc matches 32 \
        run tellraw @s \
{ \
    "color": "aqua", \
    "translate": "doomedchunk.tips.29", \
    "fallback": "%sはレアな投擲物です 時間差移動で混乱させよう", \
    "with": [ \
        { \
            "translate":"item.minecraft.ender_pearl", \
            "color":"white", \
            "hoverEvent": { \
                "action": "show_item","contents": {"id": "minecraft:ender_pearl"} \   
            } \      
        } \
    ] \
}

execute if score #tips_number calc matches 33 \
        run tellraw @s \
{ \
    "color": "aqua", \
    "translate": "doomedchunk.tips.39", \
    "fallback": "%sなど, レーザサイトが付いた銃は腰撃ちでも精度が高いです", \
    "with": [ \
        { \
            "translate":"tacz.gun.mk18.name", \
            "color":"white", \
            "hoverEvent": { \
                "action": "show_item","contents": {"id": "tacz:modern_kinetic_gun", "components": {"minecraft:custom_data": {"GunId":"tacz:mk18", "AttachmentLASER":{"components":{"minecraft:custom_data":{"AttachmentId":"tacz:laser_nightstick"}},"count":1, "id":"tacz:attachment"}}}} \   
            } \      
        } \
    ] \
}

## 戦術やゲームシステムのtips
execute if score #tips_number calc matches 34 \
        run tellraw @s \
{ \
    "color": "aqua", \
    "translate": "doomedchunk.tips.30", \
    "fallback": "銃のダメージ量のうち%s分は, %sや%sをつけている相手でも軽減できません", \
    "with": [ \
        {"translate":"gui.tacz.gun_refit.property_diagrams.armor_ignore", "color":"white"}, \
        {"translate":"", "fallback": "防具", "color":"white"}, \
        { \
            "translate":"item.minecraft.shield", \
            "color":"white", \
            "hoverEvent": { \
                "action": "show_item","contents": {"id": "minecraft:shield"} \   
            } \      
        } \
    ] \
}

execute if score #tips_number calc matches 35 \
        run tellraw @s \
{ \
    "color": "aqua", \
    "translate": "doomedchunk.tips.31", \
    "fallback": "敵が%sや%sをつけている? であれば%sを撃ち込んでみよう", \
    "with": [ \
        {"translate":"", "fallback": "ダイヤ装備", "color":"white"}, \
        { \
            "translate":"item.minecraft.shield", \
            "color":"white", \
            "hoverEvent": { \
                "action": "show_item","contents": {"id": "minecraft:shield"} \   
            } \      
        }, \
        { \
            "translate":"tacz.ammo.308.name", \
            "color":"white", \
            "hoverEvent": { \
                "action": "show_item","contents": {"id": "tacz:ammo", "components": {"minecraft:custom_data": {"AmmoId":"tacz:308"}}} \   
            } \      
        } \
    ] \
}

execute if score #tips_number calc matches 36 \
        run tellraw @s \
{ \
    "color": "aqua", \
    "translate": "doomedchunk.tips.32", \
    "fallback": "%sの反動を使って高所への移動ができます ジャンプしながら撃ってみましょう", \
    "with": [ \
        { \
            "translate":"tacz.gun.db_short.name", \
            "color":"white", \
            "hoverEvent": { \
                "action": "show_item","contents": {"id": "tacz:modern_kinetic_gun", "components": {"minecraft:custom_data": {"GunId":"tacz:db_short", "AttachmentEXTENDED_MAG":{"components":{"minecraft:custom_data":{"AttachmentId":"tacz:ammo_mod_overpressure_recoil"}}, "count":1, "id":"tacz:attachment"}}}} \   
            } \      
        } \
    ] \
}

execute if score #tips_number calc matches 37 \
        run tellraw @s \
{ \
    "color": "aqua", \
    "translate": "doomedchunk.tips.33", \
    "fallback": "スペシャルルートには強力な武器が入っています 白く光ったチェストを探してみよう" \
}

execute if score #tips_number calc matches 38 \
        run tellraw @s \
{ \
    "color": "aqua", \
    "translate": "doomedchunk.tips.34", \
    "fallback": "敵を連続キルしたり, 長時間生存していたりすると%sにより居場所が公開されます", \
    "with": [ \
        {"translate":"effect.minecraft.glowing", "color": "white"} \
    ] \
}

execute if score #tips_number calc matches 39 \
        run tellraw @s \
{ \
    "color": "aqua", \
    "translate": "doomedchunk.tips.35", \
    "fallback": "黄色くハイライトされたところに敵がいます 戦うか逃げるかはあなた次第" \
}

execute if score #tips_number calc matches 40 \
        run tellraw @s \
{ \
    "color": "aqua", \
    "translate": "doomedchunk.tips.36", \
    "fallback": "%sの効果は%sの発生を遅らせます 場所バレしたくないときに有効です", \
    "with": [ \
        {"translate":"item.minecraft.potion.effect.invisibility", "color": "white"}, \
        {"translate":"effect.minecraft.glowing", "color": "white"} \
    ] \
}

execute if score #tips_number calc matches 41 \
        run tellraw @s \
{ \
    "color": "aqua", \
    "translate": "doomedchunk.tips.40", \
    "fallback": "遠距離から攻撃するとダメージが低下します %sは近距離向き, %sは遠距離向きです", \
    "with": [ \
        { \
            "translate":"tacz.ammo.9mm.name", \
            "color":"white", \
            "hoverEvent": { \
                "action": "show_item","contents": {"id": "tacz:ammo", "components": {"minecraft:custom_data": {"AmmoId":"tacz:9mm"}}} \   
            } \      
        }, \
        { \
            "translate":"tacz.ammo.308.name", \
            "color":"white", \
            "hoverEvent": { \
                "action": "show_item","contents": {"id": "tacz:ammo", "components": {"minecraft:custom_data": {"AmmoId":"tacz:308"}}} \   
            } \      
        } \
    ] \
}

execute if score #tips_number calc matches 42 \
        run tellraw @s \
{ \
    "color": "aqua", \
    "translate": "doomedchunk.tips.41", \
    "fallback": "銃弾は%sを破壊します\nまた%sや%s, %sを貫通します", \
    "with": [ \
        { \
            "translate":"block.minecraft.glass", \
            "color":"white" \ 
        }, \
        { \
            "translate":"block.minecraft.oak_fence", \
            "color":"white" \ 
        }, \
        { \
            "translate":"block.minecraft.iron_bars", \
            "color":"white" \ 
        }, \
        { \
            "translate":"block.minecraft.copper_grate", \
            "color":"white" \ 
        } \
    ] \
}

execute if score #tips_number calc matches 43 \
        run tellraw @s \
{ \
    "color": "aqua", \
    "translate": "doomedchunk.tips.42", \
    "fallback": "ショットガンにはノックバック効果があります %sは特に強いノックバックを発生させます", \
    "with": [ \
        { \
            "translate":"tacz.gun.db_short.name", \
            "color":"white", \
            "hoverEvent": { \
                "action": "show_item","contents": {"id": "tacz:modern_kinetic_gun", "components": {"minecraft:custom_data": {"GunId":"tacz:db_short", "AttachmentEXTENDED_MAG":{"components":{"minecraft:custom_data":{"AttachmentId":"tacz:ammo_mod_overpressure_recoil"}}, "count":1, "id":"tacz:attachment"}}}} \   
            } \      
        } \
    ] \
}

execute if score #tips_number calc matches 44 \
        run tellraw @s \
{ \
    "color": "aqua", \
    "translate": "doomedchunk.tips.43", \
    "fallback": "%sや%sには防具に対する貫通力がありません", \
    "with": [ \
        { \
            "translate":"tacz.gun.glock_17.name", \
            "color":"white", \
            "hoverEvent": { \
                "action": "show_item","contents": {"id": "tacz:modern_kinetic_gun", "components": {"minecraft:custom_data": {"GunId":"tacz:glock_17"}}} \   
            } \      
        }, \
        { \
            "translate":"tacz.gun.aa12.name", \
            "color":"white", \
            "hoverEvent": { \
                "action": "show_item","contents": {"id": "tacz:modern_kinetic_gun", "components": {"minecraft:custom_data": {"GunId":"tacz:aa12"}}} \   
            } \      
        } \
    ] \
}


# 「もっと見る」を追加
tellraw @s {"text":"もっと見る","clickEvent":{"action":"run_command","value":"/trigger tips set 1"},"color":"aqua","underlined":true}

# 再呼び出しを許可
scoreboard players enable @s tips