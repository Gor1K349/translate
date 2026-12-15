-- Calamity, place 86116326628319 v12. Offline, based on three UI captures.
if game.PlaceId ~= 86116326628319 then return warn("Calamity: wrong place") end
local env = getgenv()
local gui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
local old=env.TranslateRU
if old and old.version=="2.3" and old.enable() then return old end
if old then
    old.stop()
    if old.version=="2.0" or old.version=="2.1" or old.version=="2.2" or old.version=="2.3" then
        repeat task.wait() until env.TranslateRU~=old
        if env.TranslateRU then return env.TranslateRU end
    end
end
local api = {}
env.TranslateRU = api
local words = {
    ["CURSED ENERGY"]="Проклятая энергия", ["BLACK FLASH"]="Чёрная вспышка",
    ["HEALTH"]="Здоровье", ["STAMINA"]="Выносливость", ["POSTURE"]="Стойкость",
    ["CURSE POINTS"]="Очки проклятия", ["LINEAGE"]="Родословная",
    ["INVENTORY"]="Инвентарь", ["SETTINGS"]="Настройки", ["PLAY"]="Играть",
    ["MISSIONS"]="Задания", ["QUESTS"]="Задания", ["REWARDS"]="Награды",
    ["CLAIM"]="Забрать", ["BUY"]="Купить", ["SELL"]="Продать", ["SHOP"]="Магазин",
    ["EQUIP"]="Экипировать", ["UNEQUIP"]="Снять", ["CANCEL"]="Отмена", ["CONFIRM"]="Подтвердить",
    ["ACCEPT"]="Принять", ["DECLINE"]="Отклонить", ["CONTINUE"]="Продолжить",
    ["TALK"]="Поговорить", ["INTERACT"]="Взаимодействовать", ["OPEN"]="Открыть",
    ["PICK UP"]="Подобрать", ["USE"]="Использовать", ["DROP"]="Выбросить",
    ["UPGRADE"]="Улучшить", ["LOCKED"]="Закрыто", ["LEARNED"]="Изучено",
    ["GRADE 1"]="Первый ранг", ["GRADE 2"]="Второй ранг",
    ["GRADE 3"]="Третий ранг", ["GRADE 4"]="Четвёртый ранг", ["SEMI-GRADE 1"]="Полупервый ранг",
    ["LOADING..."]="Загрузка…", ["RESPAWN"]="Возродиться", ["PARTY"]="Группа",
    ["LEAVE"]="Выйти", ["JOIN"]="Вступить", ["INVITE"]="Пригласить",
    ["SKILLS"]="Навыки", ["LEVEL"]="Уровень", ["COOLDOWN"]="Перезарядка",
    ["You were born with barely any cursed energy and a body stronger than most to make up for it."] = "При рождении вам досталось совсем мало проклятой энергии. Зато ваше тело крепче, чем у большинства.",
    ["Gives: +20 STRENGTH  +20 AGILITY  +10 DEFENSE  CURSED TOOLS HIT 15% HARDER  CARRY 5 TOOLS  ENOUGH CURSED ENERGY FOR A VEIL  CAN AWAKEN LATER\nCosts you: NO TECHNIQUE  A THIRD OF THE CURSED ENERGY  RESERVES AND OUTPUT HELD TO 25  CURSES ARE HARD TO SEE WITHOUT GLASSES"] = "Бонусы: +20 силы, +20 ловкости, +10 защиты. Урон проклятых инструментов +15%. Можно носить 5 инструментов. Энергии хватает на завесу. Возможно пробуждение.\nЦена: нет техники, треть обычного запаса энергии, предел запаса и мощности — 25. Без очков трудно видеть проклятия.",
    ["Ordinary on paper. Throws a shot put thirty meters."] = "На бумаге ничего особенного. А ядро бросает на тридцать метров.",
    ["A Zen'in branch that left the estate and took another family's name."] = "Ветвь клана Дзэнин, покинувшая поместье и взявшая другую фамилию.",
    ["A quiet family with a monstrous well of cursed energy nobody ever taught to use."] = "Тихая семья с чудовищным запасом проклятой энергии. Пользоваться ею их так никто и не научил.",
    ["Cursed energy and a technique of your own, if you buy one."] = "У вас есть проклятая энергия и возможность приобрести собственную технику.",
    ["Gives: A CURSED TECHNIQUE\nCosts you: NONE"] = "Бонус: проклятая техника.\nЦена: нет.",
    ["Trades all your cursed energy for a body far stronger than anyone else's."] = "Вся проклятая энергия в обмен на нечеловеческую силу.",
    ["Gives: A BODY PAST ANY HUMAN'S  SURE-HITS AND VEILS CAN'T READ YOU  CURSES BARELY FEEL YOU  CURSED TOOLS HIT FAR HARDER\nCosts you: NO TECHNIQUE, NO CHARGE, NO CURSED ARTS, NO SENSE, NO BLACK FLASH"] = "Бонусы: сверхчеловеческое тело, завесы и гарантированные попадания вас не распознают. Проклятия почти вас не чувствуют. Проклятые инструменты бьют гораздо сильнее.\nЦена: недоступны техника, заряд, проклятые искусства, чутьё и Чёрная вспышка.",
    ["A frail body for life, and more cursed energy than any sorcerer."] = "Слабое тело на всю жизнь, зато проклятой энергии больше, чем у любого мага.",
    ["Gives: RESERVES AND OUTPUT START AT 100 AND GO HALF AGAIN PAST ANY GRADE'S CAP (450 AT SPECIAL GRADE)  A CURSED TECHNIQUE\nCosts you: STRENGTH, AGILITY AND DEFENSE HELD TO 25 FOREVER"] = "Бонусы: запас и мощность от 100, предел в 1,5 раза выше нормы ранга (450 на особом). Доступна проклятая техника.\nЦена: сила, ловкость и защита навсегда ограничены 25 очками.",
    ["TECHNIQUE"] = "Техника",
    ["PERK"] = "Преимущество",
    ["FLAW"] = "Недостаток",
    ["Locks you out of the NO CURSED ENERGY path."] = "Путь «Без проклятой энергии» недоступен.",
    ["Locks you out of the BARELY ANY CURSED ENERGY and NO CURSED ENERGY paths."] = "Недоступны пути «Крохи проклятой энергии» и «Без проклятой энергии».",
    ["Locks you into the GOJO clan and out of the NO CURSED ENERGY path.\n<font color=\"#E26856\">Doesn't fit this build: clan</font>"] = "Только клан Годжо. Путь «Без проклятой энергии» недоступен.\n<font color=\"#E26856\">Не подходит для билда: другой клан</font>",
    ["CURSE"] = "Проклятие",
    ["KEYSTONES"] = "Ключевые навыки",
    ["Invert"] = "Инверсия",
    ["ARTS"] = "Искусства",
    ["Anyone can learn these, in time."] = "Со временем их может освоить каждый.",
    ["Simple Domain"] = "Простая территория",
    ["Veil"] = "Завеса",
    ["Reversed Cursed Technique"] = "Обратная проклятая техника",
    ["Domain Expansion"] = "Расширение территории",
    ["Domain Amplification"] = "Усиление территории",
    ["Falling Blossom Emotion"] = "Чувство опадающих лепестков",
    ["Hollow Wicker Basket"] = "Полая плетёная корзина",
    ["Inverse. While it's on, every hit you take is flipped: light punches do heavy damage and heavy hits barely do anything. Your own hits work normally. Nothing shows on you, so nobody knows which to use. Hits that are too weak or too strong for it land normally, and so do domain sure-hits and techniques as complicated as Limitless. Costs cursed energy to turn on and to keep on."] = "Пока Инверсия активна, слабые удары по вам становятся сильными, а тяжёлые едва ощутимы. Ваши удары не меняются. Видимых признаков нет. Крайне слабые и запредельно сильные удары, гарантированные попадания территории и сложные техники вроде Безграничности действуют как обычно. Включение и поддержание расходуют энергию.",
    ["LEARN"] = "Изучить",
    ["TIER I"] = "Ступень I",
    ["Quick Toggle   1 CP"] = "Быстрое переключение • 1 ОП",
    ["Switching it on and off is instant and cheap."] = "Мгновенное включение и отключение почти без затрат.",
    ["Learn the move first."] = "Сначала изучите приём.",
    ["Steady   1 CP"] = "Стабильность • 1 ОП",
    ["Keeping it on is free."] = "Поддержание не расходует энергию.",
    ["Pulse   1 CP"] = "Импульс • 1 ОП",
    ["Double-tap for a cheap 1.5 s window."] = "Двойное нажатие включает технику на 1,5 с с минимальным расходом.",
    ["TIER II"] = "Ступень II",
    ["Mirror   2 CP"] = "Зеркало • 2 ОП",
    ["When you flip a heavy hit to light, the attacker takes a bit of the damage back."] = "При ослаблении тяжёлого удара часть урона возвращается противнику.",
    ["Overturn   2 CP"] = "Переворот • 2 ОП",
    ["Heavy hits you flip to light can't stun you or knock you down either."] = "Ослабленные тяжёлые удары больше не оглушают и не сбивают с ног.",
    ["MAXIMUM OUTPUT"] = "Максимальная мощность",
    ["Maximum Output: Total Inversion   4 CP"] = "Полная инверсия • 4 ОП",
    ["Hold the key as you turn it on. For 5 s it flips anything, even a domain's sure-hit, something as complicated as Limitless, or hits that are normally too heavy. Costs a full Zone."] = "При активации удерживайте клавишу. На 5 с инвертируются даже гарантированные попадания территории, сложные техники вроде Безграничности и запредельно мощные удары. Требуется полная шкала зоны.",
    ["The big three clans' own anti-domain art. When a domain's sure-hit touches you, your cursed energy answers it on its own and turns it aside, for a little cursed energy each time. You keep moving and fighting while it does."] = "Защитное искусство трёх великих кланов. В момент гарантированного попадания территории ваша энергия сама отражает атаку. Каждое отражение тратит немного энергии. Можно двигаться и сражаться.",
    ["Clan only: Gojo, Zenin, Kamo."] = "Только кланы Годжо, Дзэнин и Камо.",
    ["Multiply cursed energy by itself and it turns positive. It heals you while it's on (you can move freely, press again to stop) and regrows lost limbs, each one costing extra efficiency. Efficiency is the small bar next to its slot. It drains as you heal, the lower it is the slower you heal. It refills out of combat."] = "Умножая проклятую энергию на саму себя, вы получаете положительную. Она лечит на ходу и восстанавливает конечности за дополнительный расход эффективности. Повторное нажатие отключает лечение. Чем ниже шкала у ячейки, тем медленнее исцеление. Шкала восстанавливается вне боя.",
    ["Burst Mend   2 CP"] = "Мгновенное лечение • 2 ОП",
    ["One press heals you right away: 31% of your max health at full efficiency, for 20 s of efficiency. It also regrows a lost limb for the usual extra 5 s."] = "При полной эффективности одно нажатие возвращает 31% макс. здоровья за 20 с шкалы. Восстановление конечности дополнительно стоит 5 с.",
    ["Limb Replacement   2 CP"] = "Регенерация конечностей • 2 ОП",
    ["Lost limbs grow back instantly and cost half the usual efficiency."] = "Конечности отрастают мгновенно за половину обычной стоимости.",
    ["Efficient   2 CP"] = "Экономия • 2 ОП",
    ["RCT wears down your efficiency 10% slower."] = "Обратная техника расходует эффективность на 10% медленнее.",
    ["Overflow   3 CP"] = "Переполнение • 3 ОП",
    ["Overhealing turns into a shield for 6 s, up to 15% of your max health."] = "Избыток лечения превращается в щит на 6 с, до 15% макс. здоровья.",
    ["Positive Strike   3 CP"] = "Положительный удар • 3 ОП",
    ["For 8 s after healing, your next hit carries positive energy. It does 1.8x damage to curses, and if it hits a party member it heals them for 15% of their max health instead."] = "Первый удар в течение 8 с после лечения несёт положительную энергию. Проклятиям он наносит ×1,8 урона, а союзнику по группе вместо урона восстанавливает 15% макс. здоровья.",
    ["Calm Mind   3 CP"] = "Ясный ум • 3 ОП",
    ["Your efficiency refills during fights too, at a third of the normal speed."] = "Эффективность восстанавливается и в бою, с третью обычной скорости.",
    ["Your technique has no domain to expand yet."] = "У вашей техники пока нет собственной территории.",
    ["Needs Domain Expansion."] = "Требуется расширение территории.",
    ["Swift Seal   2 CP"] = "Быстрая печать • 2 ОП",
    ["The hand sign takes half as long."] = "На складывание печати уходит вдвое меньше времени.",
    ["Lasting   2 CP"] = "Долговечность • 2 ОП",
    ["Lasts 1.5x as long."] = "Действует в 1,5 раза дольше.",
    ["Sturdy   2 CP"] = "Прочность • 2 ОП",
    ["Your domain's barrier takes 50% more damage before it breaks."] = "Барьер территории выдерживает на 50% больше урона.",
    ["Quick Recovery   3 CP"] = "Быстрое восстановление • 3 ОП",
    ["The technique burnout after your domain ends is half as long."] = "После закрытия территории выгорание техники длится вдвое меньше.",
    ["Enhanced Performance   3 CP"] = "Усиление • 3 ОП",
    ["In your own domain your technique does 1.35x damage instead of 1.15x, and you take about 17% less."] = "На своей территории вы наносите техникой ×1,35 урона вместо ×1,15 и получаете примерно на 17% меньше урона.",
    ["Spare   3 CP"] = "Пощада • 3 ОП",
    ["Touch an ally inside your domain and the sure-hit leaves them alone."] = "Коснитесь союзника на своей территории, чтобы исключить его из целей гарантированного попадания.",
    ["Maximum Output: Domain Expansion   6 CP"] = "Макс. мощность: расширение территории • 6 ОП",
    ["Your domain at full power. The barrier's twice as tough and the sure-hit is 1.5x as strong."] = "Барьер вдвое прочнее, гарантированное попадание в 1,5 раза сильнее.",
    ["Your domain wrapped tight around your body instead of spread out. Any technique that touches you gets canceled. You can't use your own technique while it's up, and it eats cursed energy fast."] = "Территория плотно обволакивает тело, нейтрализуя касающиеся вас техники. Пока эффект активен, ваша техника недоступна, а энергия быстро убывает.",
    ["A small domain around your feet. A domain's sure-hit stops at its edge, for you and anyone standing in it with you. It drains cursed energy while it's up, and it drops if you press again, run out, or step out of it. Higher Barrier makes it a bit wider."] = "Небольшая территория у ваших ног защищает всех внутри от гарантированных попаданий. Расходует энергию. Исчезает при повторном нажатии, выходе за границу или исчерпании энергии. Характеристика «Барьер» немного увеличивает радиус.",
    ["Counter Field   1 CP"] = "Поле контратаки • 1 ОП",
    ["The first hit that comes into it after you put it up gets parried for you."] = "Первая атака, попавшая в поле после активации, автоматически парируется.",
    ["Durable   1 CP"] = "Стойкость • 1 ОП",
    ["Costs half the cursed energy to hold while a domain's sure-hit is pushing on it, and stays up for 3 s after you step out."] = "Под натиском гарантированных попаданий расход энергии вдвое ниже. Территория сохраняется ещё 3 с после вашего выхода.",
    ["Wide   1 CP"] = "Широкий охват • 1 ОП",
    ["Twice as wide, but it drains cursed energy twice as fast."] = "Ширина и расход энергии удваиваются.",
    ["New Shadow Style   1 CP"] = "Новый стиль тени • 1 ОП",
    ["Miwa and Kusakabe's school. With a katana, tanto or rapier drawn, anyone who steps into your simple domain gets cut by a quick-draw, once each time they come in."] = "Школа Мивы и Кусакабэ. С обнажённой катаной, танто или рапирой вы автоматически наносите быстрый удар каждому, кто входит на простую территорию. Один удар за вход.",
    ["Autonomous   2 CP"] = "Автозащита • 2 ОП",
    ["Goes up on its own when you get caught in a domain with a sure-hit."] = "Срабатывает сама, когда вы попадаете на территорию с гарантированным попаданием.",
    ["Sure-Hit Thief   2 CP"] = "Похищение попадания • 2 ОП",
    ["Every sure-hit it blocks fills your Zone a little (once a second at most)."] = "Каждое отражённое гарантированное попадание немного заполняет шкалу зоны. Не чаще раза в секунду.",
    ["Chant it (hit the three keys as they show up) and a veil drops over everything around you. Nobody gets in or out except you, and you hit harder inside. Higher Barrier makes it wider. Press again to lift it."] = "Произнесите заклинание, нажимая три клавиши по подсказкам. Завеса закроет пространство вокруг. Только вы можете входить и выходить. Внутри ваш урон выше. Барьер увеличивает радиус. Нажмите ещё раз, чтобы снять завесу.",
    ["Barred   1 CP"] = "Изгнание • 1 ОП",
    ["Set the veil against one person: whoever's under your crosshair as it drops can't get in, and gets put out if they're inside. Everyone else walks in and out."] = "Цель под прицелом при создании завесы не сможет войти. Если она уже внутри, её вытолкнет. Остальные проходят свободно.",
    ["Shut In   1 CP"] = "Взаперти • 1 ОП",
    ["Set the veil so nobody inside can leave until it comes down, you included. It lasts 30 seconds at most, drops if you're knocked down, and you hit 1.2x as hard inside it."] = "Никто внутри, включая вас, не может выйти. Завеса держится до 30 с и исчезает, если вас сбили с ног. Внутри вы наносите ×1,2 урона.",
    ["The old anti-domain, from before Simple Domain. Hold the sign and a woven basket of cursed energy closes round you: no sure-hit gets through it. You can't move or fight while you hold it."] = "Древняя защита, предшествовавшая простой территории. Удерживайте печать, чтобы сплетённая из энергии корзина блокировала гарантированные попадания. Двигаться и сражаться при этом нельзя.",
    ["MARTIAL ARTS"] = "Боевые искусства",
    ["Rush"] = "Натиск",
    ["Upkick"] = "Восходящий удар ногой",
    ["Hook Shot"] = "Удар с захватом",
    ["Bullet Barrage"] = "Град ударов",
    ["Repress"] = "Подавление",
    ["Divergent Fist"] = "Расходящийся кулак",
    ["Drop Kick"] = "Удар двумя ногами",
    ["Uproot"] = "Вздыбленная земля",
    ["Flurry"] = "Шквал",
    ["Stone Throw"] = "Бросок камня",
    ["Drop Down Kick"] = "Удар пяткой в падении",
    ["Barrage Slam"] = "Сокрушительная серия",
    ["Turbo Combo"] = "Турбокомбо",
    ["Triple Kick"] = "Тройной удар ногой",
    ["Axe Kick"] = "Удар топором",
    ["Rending Palm"] = "Разрывающая ладонь",
    ["Aftershock"] = "Повторный толчок",
    ["Suplex"] = "Суплекс",
    ["Piledriver"] = "Сваебой",
    ["Skyfall"] = "Падение с небес",
    ["Snapback"] = "Обратная тяга",
    ["Cyclone Sweep"] = "Вихревая подсечка",
    ["BLADE ARTS"] = "Искусство клинка",
    ["Batto Draw"] = "Баттодзюцу",
    ["Moon Guard"] = "Лунная защита",
    ["Whirling Cut"] = "Вихревой разрез",
    ["Evening Moon"] = "Вечерняя луна",
    ["Three Stroke"] = "Три взмаха",
    ["Rising Cut"] = "Восходящий разрез",
    ["Full Moon"] = "Полнолуние",
    ["Rending Moon"] = "Рассекающая луна",
    ["Viper Fang"] = "Клык гадюки",
    ["Shade Step"] = "Шаг в тени",
    ["Blade Flurry"] = "Шквал клинков",
    ["Chains of Heaven"] = "Цепи небес",
    ["Claw Slam"] = "Удар когтем",
    ["Triple Shot"] = "Тройной выстрел",
    ["Bow Rain"] = "Дождь стрел",
    ["Rapier Barrage"] = "Град выпадов",
    ["Double Shot"] = "Двойной выстрел",
    ["Cloudburst"] = "Ливень",
    ["Three kicks while walking forward. The last one knocks them back."] = "Три удара ногами с продвижением вперёд. Последний отбрасывает цель.",
    ["A rising kick. If it lands they get launched, and you jump up after them."] = "Удар ногой снизу подбрасывает противника. Вы прыгаете следом.",
    ["Step in with a fast flurry of punches. The last one's heavy and knocks them back."] = "Шаг вперёд и быстрая серия ударов кулаками. Последний тяжёлый удар отбрасывает цель.",
    ["Wind up a heavy right punch loaded with cursed energy. The fist hits first, then a moment later the energy hits again, goes through any guard and throws them. If the first hit's blocked or dodged, there's no second one."] = "Зарядите правый кулак проклятой энергией. После тяжёлого удара энергия бьёт повторно, пробивая блок и отбрасывая цель. Если первый удар заблокирован или цель уклонилась, второго не будет.",
    ["Step in with a straight. If it lands you follow up with a combo and a kick that launches them, then jump up and knock them back down."] = "Шаг вперёд и прямой удар. При попадании вы продолжаете серию, подбрасываете цель ногой, прыгаете следом и сбиваете её на землю.",
    ["A grab. If it catches them, you lift them over your head and slam them down in front of you."] = "Захват. Поднимите противника над головой и ударьте о землю перед собой.",
    ["A grab. If it catches them, you flip them upside down and drive them head first into the ground."] = "Захват. Переверните противника и впечатайте его головой в землю.",
    ["An uppercut launches them up on a cord, leaves them hanging for a moment, then yanks them back down hard."] = "Апперкот подбрасывает цель на тросе. Она на миг зависает, затем трос резко дёргает её вниз.",
    ["Blink in front of whoever's ahead of you, grab them, fly up and slam back down into the ground with them."] = "Мгновенно окажитесь перед целью, схватите её, взлетите и вместе рухните на землю.",
    ["Drop into a spinning sweep. For two and a half seconds it keeps hitting anyone it touches and pulls them in. You can steer it, and it can't be interrupted."] = "Вращаясь в низкой подсечке, вы 2,5 с притягиваете и бьёте всех, кого заденете. Направление можно менять. Прервать приём нельзя.",
    ["A double kick. If it lands you go into a long combo, slam them into the ground twice, and finish with a hit that knocks them back."] = "Двойной удар ногами при попадании переходит в длинную серию. Дважды вбейте цель в землю и отбросьте последним ударом.",
    ["Throw yourself sideways into a spinning wheel of punches that locks whoever's in front of you, and the last one slams them into the ground and breaks their guard. In the air it's a grab instead: whoever it catches gets swung over your head and thrown at the ground."] = "Вращаясь боком, удерживайте противника серией ударов. Последний удар пробивает блок и сбивает с ног. В воздухе вместо серии вы захватываете цель и бросаете её через голову на землю.",
    ["A low grab. If it catches someone, you flip over in the air and drop your heel on them, slamming them flat, guard or not."] = "Низкий захват. Перевернитесь в воздухе и прибейте цель пяткой к земле даже сквозь блок.",
    ["Kick a stone up off the ground and pitch it. It goes far and fast and drops a little. You need ground under you."] = "Подбросьте камень ногой и метните его. Летит далеко и быстро, немного снижаясь. Нужна опора под ногами.",
    ["A shoulder charge. After a short coil you burst where you're aiming, steering slightly as you go, and the first person you meet is driven along on your shoulder and thrown, or pinned to a wall for a moment if you drive them into one. A guard takes the hit and stops you dead, a parry staggers you."] = "После короткого замаха рваните плечом вперёд. Можно слегка менять курс. Первого встречного вы несёте на плече, затем отбрасываете или ненадолго прижимаете к стене. Блок останавливает рывок, парирование выводит из равновесия.",
    ["A jumping heel drop that splits the ground in front of you. Whoever's under your heel gets slammed down, and anyone nearby gets hit by the shockwave. Can't be interrupted once it starts."] = "Удар пяткой в прыжке раскалывает землю впереди. Цель под пяткой падает, остальных задевает ударная волна. Начатый приём нельзя прервать.",
    ["A hooking grab. Grab them, charge your fist with cursed energy and send them flying."] = "Захватите цель, зарядите кулак проклятой энергией и отправьте противника в полёт.",
    ["Grab them, drag them along the ground and slam them into it."] = "Схватите цель, протащите по земле и впечатайте в неё.",
    ["Jump feet first where you're aiming. Anyone in the way eats a two-footed kick that breaks their guard and throws them, and you bounce off them. Hit a wall and it breaks."] = "Прыгните ногами вперёд по прицелу. Удар пробивает блок и отбрасывает цель, а вы отскакиваете от неё. При столкновении со стеной стена ломается.",
    ["Rip a slab out of the ground and throw it where you're aiming. It hits whoever it reaches plus anyone near them, and breaks whatever it hits. You need ground under you."] = "Вырвите плиту из земли и бросьте по прицелу. Она бьёт цель и всех рядом, разрушая препятствия. Нужна опора под ногами.",
    ["Charge both palms, close the gap in one fast step and let out a cone of force that breaks guards and throws people."] = "Зарядите обе ладони, сблизьтесь одним шагом и выпустите конус силы, пробивающий блок и отбрасывающий врагов.",
    ["A flying kick. If it lands they keep taking hits for a second and a half, and blocking doesn't help."] = "Удар ногой в полёте. При попадании цель ещё 1,5 с получает удары даже сквозь блок.",
    ["Tanto. Blink onto them and hit a fast string of short cuts before they can fall."] = "Танто. Мгновенно сблизьтесь и нанесите серию коротких разрезов, прежде чем цель упадёт.",
    ["Inverted Spear. Throw it straight out on its chain. It goes through everyone in the way and makes them bleed. Blocking doesn't stop it, only a parry does. Then you yank it back into your hand. You need the Chain of a Thousand Miles in your bag to throw it."] = "Перевёрнутое копьё небес. Бросок на цепи пронзает всех на пути и вызывает кровотечение. Остановить его можно только парированием. Затем копьё возвращается в руку. В сумке нужна Цепь тысячи миль.",
    ["Tanto. Vanish in a puff of ink and show up behind whoever's in front of you, stabbing them in the back through their guard. If nobody's there it's just a short blink."] = "Танто. Исчезните в облаке чернил и ударьте цель впереди в спину сквозь блок. Без цели — короткая телепортация.",
    ["Axe. Big wind-up, then the hooked back of the axe head comes down on whoever's in front of you. It hooks around their guard, drags them in along the ground, and you heave them over your head and slam them down behind you."] = "Топор. После широкого замаха зацепите врага обухом в обход блока, протащите к себе и перебросьте через голову на землю позади вас.",
    ["Tanto. A low lunging stab that poisons them, a little even through a block."] = "Танто. Низкий колющий выпад отравляет цель. Даже через блок проходит немного яда.",
    ["Katana. Seven cuts in under three seconds on whoever's in front of you, then one last full-circle cut through them. Can't be interrupted."] = "Катана. Семь разрезов перед собой менее чем за 3 с и завершающий круговой удар. Прервать нельзя.",
    ["Katana. An upward cut that carries whoever it catches into the air with you, then you slam them back down into the ground."] = "Катана. Восходящий разрез поднимает вас вместе с целью в воздух, затем вы вбиваете её в землю.",
    ["Katana. Spin in place with your blade out, hitting all around you."] = "Катана. Вращайтесь на месте с вытянутым клинком, поражая всех вокруг.",
    ["Katana. A counter stance. If someone hits you during it, you knock it away and cut them from behind before they recover."] = "Катана. В контрстойке вы отражаете удар и атакуете со спины, пока враг не опомнился.",
    ["Katana. Grip the hilt, wait a beat, then dash past whoever's in the way. The cut lands a moment later."] = "Катана. Возьмитесь за рукоять, выдержите паузу и пронеситесь мимо врагов. Разрез срабатывает мгновение спустя.",
    ["Katana. One swing sends out a crescent slash that goes through everyone until it hits a wall."] = "Катана. Взмах выпускает серповидный разрез, который проходит сквозь всех на пути до стены.",
    ["Katana. Three heavy cuts, stepping in on each one. The last one breaks guards and knocks them back."] = "Катана. Три тяжёлых разреза с шагом вперёд. Последний пробивает блок и отбрасывает цель.",
    ["Katana. Crouch low and swing all the way around in one stroke, cutting everyone near you. The ground in front splits open in a long glowing line, and anyone on it gets cut again."] = "Катана. Присядьте и одним круговым взмахом рассеките всех рядом. Впереди образуется длинная светящаяся трещина. Все на ней получают второй удар.",
    ["GUARD"] = "Защита",
    ["Clean Read"] = "Чтение атаки",
    ["Iron Guard"] = "Железный блок",
    ["Slip Step"] = "Скользящий шаг",
    ["Counter Kick"] = "Ответный удар ногой",
    ["Second Breath"] = "Второе дыхание",
    ["Kip-Up"] = "Подъём разгибом",
    ["Perfect Read"] = "Идеальное чтение",
    ["Burst"] = "Взрывная волна",
    ["Ghost Step"] = "Призрачный шаг",
    ["Unbroken"] = "Несломленный",
    ["Reinforced Body"] = "Укреплённое тело",
    ["Sleeper Hold"] = "Удушающий захват",
    ["Blocking hits drains your posture 25% slower."] = "Блокирование ударов расходует стойкость на 25% медленнее.",
    ["-25% GUARD WEAR"] = "Расход стойкости −25%",
    ["Hold the Line   1 CP"] = "Держать строй • 1 ОП",
    ["Block three hits in a row and the attacker staggers."] = "Три блока подряд выводят атакующего из равновесия.",
    ["Spiked Guard   1 CP"] = "Колючая защита • 1 ОП",
    ["Hitting your guard hurts them a little."] = "При ударе в блок враг получает небольшой урон.",
    ["Hard Body   1 CP"] = "Крепкое тело • 1 ОП",
    ["Grabs only do half damage if they catch you blocking."] = "В блоке вы получаете вдвое меньше урона от захватов.",
    ["Shove   2 CP"] = "Толчок • 2 ОП",
    ["Attack while blocking to shove them back."] = "Атакуйте в блоке, чтобы оттолкнуть врага.",
    ["Brace   2 CP"] = "Упор • 2 ОП",
    ["If a hit would knock you back while blocking, you just slide back instead and keep your guard up."] = "Вместо отбрасывания вы скользите назад, сохраняя блок.",
    ["Your parry window when you put your guard up is 40% longer."] = "При поднятии блока окно парирования на 40% дольше.",
    ["+40% PARRY WINDOW"] = "Окно парирования +40%",
    ["Deflect   1 CP"] = "Отражение • 1 ОП",
    ["A parried projectile flies back where it came from."] = "Парирование отправляет снаряд обратно.",
    ["Weave   1 CP"] = "Уворот • 1 ОП",
    ["Your parries become dodges, and the attacker's stunned 25% longer."] = "Парирование заменяется уклонением. Оглушение атакующего длится на 25% дольше.",
    ["Flowing Parry   1 CP"] = "Плавное парирование • 1 ОП",
    ["A parry gives your dash back."] = "Парирование восстанавливает рывок.",
    ["Tell   2 CP"] = "Подсказка • 2 ОП",
    ["After a parry, their next move's windup glows for you."] = "После парирования вы видите подсветку замаха следующего приёма врага.",
    ["Punish   2 CP"] = "Наказание • 2 ОП",
    ["Your first blow after a parry can't be blocked."] = "Первый удар после парирования нельзя заблокировать.",
    ["Brace for a second. If someone hits you then, you knock it away and counter with a kick, a straight and a last hit that knocks them back. If nothing comes, you're left open."] = "Примите стойку на секунду. При атаке вы отразите удар и ответите ударом ноги, прямым и завершающим ударом с отбрасыванием. Если атаки нет, вы остаётесь открыты.",
    ["Parry in the first tenth of a second for a Perfect parry. It breaks their guard outright."] = "Парирование в первые 0,1 с считается идеальным и сразу ломает блок противника.",
    ["Bring both fists down and a shockwave knocks everyone near you away. Works while you're stunned, but not while you're held, grabbed or knocked down."] = "Ударьте обоими кулаками вниз. Волна отбрасывает всех рядом. Доступно при оглушении, но не в захвате, при удержании или после падения.",
    ["Your posture comes back twice as fast."] = "Стойкость восстанавливается вдвое быстрее.",
    ["x2 POSTURE BACK"] = "Восстановление стойкости ×2",
    ["Your guard stays broken 40% less time."] = "Блок восстанавливается после пробития на 40% быстрее.",
    ["-40% GUARD BROKEN"] = "Длительность пробития −40%",
    ["Cursed techniques do 10% less damage to you."] = "Вы получаете на 10% меньше урона от проклятых техник.",
    ["-10% TECHNIQUE TAKEN"] = "Урон от техник −10%",
    ["Needs another node first."] = "Сначала откройте предыдущий узел.",
    ["Ward   2 CP"] = "Оберег • 2 ОП",
    ["Techniques deal less damage to you."] = "Техники наносят вам меньше урона.",
    ["Toughness   2 CP"] = "Закалка • 2 ОП",
    ["Physical blows deal less damage to you."] = "Физические удары наносят вам меньше урона.",
    ["Clean Blood   2 CP"] = "Чистая кровь • 2 ОП",
    ["Bleed, burn and poison last half as long on you."] = "Кровотечение, горение и отравление длятся вдвое меньше.",
    ["Your chokehold from behind is way harder to break, and you can grab from further away."] = "Удушающий захват со спины гораздо труднее разорвать. Дальность захвата увеличена.",
    ["EASIER CHOKEOUTS"] = "Легче лишить сознания",
    ["Your dash holds two charges."] = "У рывка два заряда.",
    ["When you get knocked down, you're back up 30% faster."] = "После падения вы встаёте на 30% быстрее.",
    ["-30% TIME DOWN"] = "Время на земле −30%",
    ["Your dash comes back 15% sooner."] = "Рывок восстанавливается на 15% быстрее.",
    ["-15% DASH COOLDOWN"] = "Перезарядка рывка −15%",
    ["Rebound   1 CP"] = "Отскок • 1 ОП",
    ["A perfect dodge gives your dash back."] = "Идеальное уклонение восстанавливает рывок.",
    ["Side Step   1 CP"] = "Шаг в сторону • 1 ОП",
    ["Shorter dashes that come back twice as fast."] = "Рывки короче, но восстанавливаются вдвое быстрее.",
    ["Air Dash   1 CP"] = "Воздушный рывок • 1 ОП",
    ["Dashing in the air keeps you level, and you get one air dash even if it's on cooldown."] = "Рывок в воздухе сохраняет высоту. Даже во время перезарядки доступен один воздушный рывок.",
    ["Afterimage   2 CP"] = "Остаточный образ • 2 ОП",
    ["A perfect dodge leaves an afterimage they keep swinging at for a moment. Once every 6 s."] = "Идеальное уклонение оставляет образ, который враг ещё мгновение атакует. Раз в 6 с.",
    ["Turnabout   2 CP"] = "Разворот • 2 ОП",
    ["A perfect dodge puts you behind them."] = "Идеальное уклонение переносит вас за спину врага.",
    ["Black Flash Adept"] = "Мастер Чёрной вспышки",
    ["A Black Flash takes the cooldown off the last move you used (half of it against a player), and you Black Flash 25% more often."] = "Чёрная вспышка сбрасывает перезарядку последнего приёма (против игрока — наполовину) и срабатывает на 25% чаще.",
    ["Haemorrhage"] = "Кровопотеря",
    ["Your Launch and Slam moves do 25% more to anyone bleeding (12% to a player), and your bleeds hurt twice as much."] = "Подбрасывания и удары оземь наносят по кровоточащей цели на 25% больше урона (12% по игроку). Урон кровотечения удвоен.",
    ["Sky Juggler"] = "Воздушное комбо",
    ["Anyone you juggle hangs in the air 50% longer, and your hits on anyone off the ground do 15% more (8% to a player)."] = "Подброшенные враги зависают на 50% дольше. По целям в воздухе урон +15% (по игрокам +8%).",
    ["Seismic"] = "Сейсмический удар",
    ["Every hit of a Slam move sends a shockwave through everyone within 10 studs of where it lands."] = "Каждое попадание приёмом с ударом оземь создаёт ударную волну радиусом 10 студов.",
    ["Iron Grip"] = "Мёртвая хватка",
    ["Your grabs can't be Burst out of, and a grab move that lands on someone Exposed ends with a free slam."] = "Взрывная волна не прерывает ваши захваты. Захват уязвимой цели завершается бесплатным ударом оземь.",
    ["Rot"] = "Гниение",
    ["Each new dose of your poison within 4 s makes it tick 25% harder (15% on a player), and the third bursts, dealing four seconds of it at once."] = "Каждая новая доза яда за 4 с повышает периодический урон на 25% (по игрокам на 15%). Третья сразу наносит урон за 4 с.",
    ["Guard Hunter"] = "Охотник за блоком",
    ["Once you break someone's guard, they take 20% more from you (10% for a player) for 5 s, and stay open 0.4 s longer."] = "После пробития блока цель уязвима на 0,4 с дольше и 5 с получает от вас на 20% больше урона (игрок — на 10%).",
    ["Afterimage"] = "Остаточный образ",
    ["After a dash, your next hit within 1 s (0.6 s on a player) can't be blocked. A parry still stops it."] = "Первый удар в течение 1 с после рывка (0,6 с против игрока) нельзя заблокировать, но можно парировать.",
    ["Pack Leader"] = "Вожак стаи",
    ["Your shikigami, curses and Rika stay out 30% longer, and when you Black Flash, every one of them within 60 studs strikes that target at once."] = "Сикигами, проклятия и Рика остаются на 30% дольше. При Чёрной вспышке все они в радиусе 60 студов сразу атакуют ту же цель.",
    ["Wildfire"] = "Лесной пожар",
    ["Your burns spread to anyone within 8 studs of someone burning, and your burning ground lasts twice as long."] = "Огонь перекидывается на всех в радиусе 8 студов от горящей цели. Земля горит вдвое дольше.",
    ["Gravity Well"] = "Гравитационная яма",
    ["When one of your moves drags someone in, everyone within 9 studs of them gets dragged in too."] = "Вместе с целью приём притягивает всех в радиусе 9 студов от неё.",
    ["Long Range"] = "Дальнобойность",
    ["Everything you throw or fire flies 50% further and faster."] = "Скорость и дальность полёта всех снарядов и брошенных предметов +50%.",
    ["Riposte"] = "Ответный выпад",
    ["A parry gives your dash back, and your next move within 4 s costs no cursed energy."] = "Парирование возвращает рывок. Следующий приём в течение 4 с не тратит проклятую энергию.",
    ["Glass Cannon"] = "Стеклянная пушка",
    ["Technique moves cost half the cursed energy."] = "Приёмы техники расходуют вдвое меньше энергии.",
    ["Collector"] = "Коллекционер",
    ["An extra slot on each hotbar."] = "На каждой панели быстрого доступа появляется ещё одна ячейка.",
    ["Drawback: You take 20% more damage while you're in the air."] = "Минус: в воздухе вы получаете на 20% больше урона.",
    ["Needs more of its tags."] = "Не хватает нужных меток.",
    ["Drawback: Your hits on anyone who isn't poisoned do 15% less."] = "Минус: по неотравленным целям урон ниже на 15%.",
    ["Drawback: You take a fifth of the damage they take."] = "Минус: вы получаете пятую часть нанесённого им урона.",
    ["Another technique's."] = "Относится к другой технике.",
    ["Drawback: Within 10 studs, your thrown and fired blows do 25% less."] = "Минус: в пределах 10 студов урон выстрелов и бросков ниже на 25%.",
    ["TAKE IT"] = "Выбрать",
    ["Drawback: Every skill and dash cooldown is 15% longer."] = "Минус: перезарядка навыков и рывков на 15% дольше.",
    ["Drawback: Your max health drops to 70%."] = "Минус: максимальное здоровье снижается до 70%.",
    ["Drawback: A move that drags someone costs 30% of its cursed energy again the first time it does."] = "Минус: при первом притягивании приём дополнительно расходует 30% своей стоимости.",
    ["Drawback: Your dash comes back 30% slower."] = "Минус: рывок восстанавливается на 30% дольше.",
    ["Drawback: Grab moves cost 25 stamina, and you can't use one without it."] = "Минус: захват требует 25 ед. выносливости. Без них он недоступен.",
    ["Drawback: You lose half of any healing you get, RCT and mending included."] = "Минус: любое лечение вдвое слабее, включая обратную технику и восстановление.",
    ["Drawback: When the fight goes quiet, your Zone empties twice as fast."] = "Минус: в затишье шкала зоны опустошается вдвое быстрее.",
    ["Drawback: Slam moves' cooldowns are 20% longer."] = "Минус: приёмы с ударом оземь перезаряжаются на 20% дольше.",
    ["Drawback: Your blows wear a guard down 20% slower."] = "Минус: ваши удары истощают блок на 20% медленнее.",
    ["Drawback: Standing within 6 studs of someone you're burning burns you for a quarter of it."] = "Минус: в пределах 6 студов от подожжённой вами цели вы получаете четверть урона от горения.",
    ["Drawback: A parry that catches nothing locks you out 50% longer."] = "Минус: после неудачного парирования вы на 50% дольше не можете действовать.",
    ["NO SECOND CHANCES"] = "Без второго шанса",
    ["SWORN VOW  -  life"] = "Клятва • до смерти",
    ["CLOSE RANGE"] = "Ближний бой",
    ["GIVE, line 1: close range only does nothing for ."] = "Цена, строка 1: ограничение дальности для этого приёма ничего не меняет.",
    ["ONCE A FIGHT"] = "Раз за бой",
    ["GAIN, line 1:  doesn't hurt anyone itself: sure black flash can't do anything for it."] = "Выгода, строка 1: приём сам не наносит урона, поэтому гарантированная Чёрная вспышка не сработает.",
    ["ARMS AND LEGS"] = "Руки и ноги",
    ["QUICK VOW  -  once"] = "Быстрый обет • один раз",
    ["GAIN, line 1: pick a vow move."] = "Выгода, строка 1: выберите приём обета.",
    ["EMPTY THE WELL"] = "До последней капли",
    ["QUICK VOW  -  fight"] = "Быстрый обет • до конца боя",
    ["ARM FOR A MOVE"] = "Рука за приём",
    ["GAIN, line 1: Borrow a move needs a technique.\nGAIN, line 1: pick a move of your technique you don't have."] = "Выгода, строка 1: для заимствования нужна техника.\nВыберите ещё не изученный приём своей техники.",
    ["LAST RESORT"] = "Крайняя мера",
    ["GAIN, line 1:  doesn't hurt anyone itself: can't be blocked can't do anything for it."] = "Выгода, строка 1: приём не наносит урона, поэтому обход блока ничего не даст.",
    ["ANNOUNCE"] = "Предупреждение",
    ["GAIN, line 1:  doesn't hurt anyone itself: harder can't do anything for it."] = "Выгода, строка 1: приём не наносит урона, поэтому усиление не сработает.",
    ["OVERTIME"] = "Сверхурочные",
    ["BACK TO BACK"] = "Спина к спине",
    ["QUICK VOW  -  life"] = "Быстрый обет • до смерти",
    ["GIVE, line 2: it's in this vow already: one is all a vow holds.\nGIVE, line 4: it's in this vow already: one is all a vow holds.\nGAIN, line 2: it's in this vow already: use more or less on it instead."] = "Цена, строки 2 и 4: это условие уже есть в обете. Повторять его нельзя.\nВыгода, строка 2: измените величину уже выбранного эффекта.",
    ["TRUCE"] = "Перемирие",
    ["GIVE, line 2: it's in this vow already: one is all a vow holds."] = "Цена, строка 2: это условие уже есть в обете. Повторять его нельзя.",
    ["MERCY"] = "Пощада",
    ["GET BACK UP"] = "Подъём",
    ["GIVE, line 1: only a perma-death character has lives to stake."] = "Цена, строка 1: пожертвовать жизнью можно только в режиме окончательной смерти.",
    ["THE FAIR FIGHT"] = "Честный бой",
    ["GIVE, line 2: you've already given that, here or in another vow.\nGIVE, line 4: it's in this vow already: one is all a vow holds.\nGAIN, line 2: it's in this vow already: use more or less on it instead."] = "Цена, строка 2: эта жертва уже принесена в этом или другом обете.\nЦена, строка 4: условие повторяется.\nВыгода, строка 2: измените величину уже выбранного эффекта.",
    ["SLIP THE HOLD"] = "Выход из захвата",
    ["SECOND WIND"] = "Второе дыхание",
    ["LAST LIGHT"] = "Последний свет",
    ["LAST DRAW"] = "Последний взмах",
    ["ONE FOE"] = "Один враг",
    ["LIMITER"] = "Ограничитель",
    ["QUICK VOW  -  on"] = "Быстрый обет • пока активен",
    ["Jujutsu Headquarters: Hunts curse users and the hitmen who come for sorcerers."] = "Штаб магов. Охота на проклинателей и наёмных убийц, преследующих магов.",
    ["Nobody's school: Curses put down out in the world, bosses, no phone jobs."] = "Вне школ. Истребление проклятий в открытом мире и бои с боссами. Заданий по телефону нет.",
    ["Curse user: Kagemura's work and hitman contracts."] = "Проклинатель. Работа на Кагэмуру и заказы на устранение.",
    ["RANK (KAGEMURA)"] = "Ранг в Кагэмуре",
    ["RUNNER"] = "Курьер",
    ["ASSOCIATE"] = "Сообщник",
    ["ENFORCER"] = "Силовик",
    ["LIEUTENANT"] = "Лейтенант",
    ["SPECIAL GRADE CURSE USER"] = "Проклинатель особого ранга",
    ["YOUR BUILD CARD"] = "Карточка билда",
    ["CARD shows it full screen with nothing else on it - screenshot it there."] = "Откройте «Карточку», чтобы сделать снимок билда на весь экран без лишних элементов.",
    ["PERKS + FLAWS"] = "Преимущества и недостатки",
    ["PROGRESSION"] = "Развитие",
    ["C A L A M I T Y   B U I L D   M A K E R"] = "CALAMITY • Редактор билда",
    ["I cast  only within 8 studs of a foe and a mark warns them as I cast . In return,  costs half. Forever."] = "Применяю приём лишь в пределах 8 студов от врага и предупреждаю его меткой. Расход вдвое меньше. Навсегда.",
    ["I cast  once a fight, I cast  only right after a parry, this vow only takes effect below 30% HP and a mark warns them as I cast . In return,  is a black flash, once a fight. Forever."] = "При здоровье ниже 30% сразу после парирования предупреждаю врага меткой. Выбранный приём даёт Чёрную вспышку раз за бой. Навсегда.",
    ["I give both my arms until this fight ends, I give both my legs until this fight ends and I speak it aloud for 3 seconds first. In return, let me use my vow's own move, once."] = "Отдаю обе руки и ноги до конца боя. Произношу обет 3 с. Взамен один раз применяю приём обета.",
    ["I give my left arm until this fight ends, I give a fifth of my health and I speak it aloud for 2 seconds first. In return, let me use , once."] = "Отдаю левую руку до конца боя и 20% здоровья. Произношу обет 2 с. Взамен один раз применяю выбранный приём.",
    ["This vow only takes effect below 30% HP, I cast  once a fight, each  takes a twentieth of my health and a mark warns them as I cast . In return,  can't be blocked. Forever."] = "При здоровье ниже 30% раз за бой трачу 5% здоровья и предупреждаю врага меткой. Приём нельзя заблокировать. Навсегда.",
    ["A mark warns them as I cast . In return,  hits 20% harder. Forever."] = "Метка предупреждает врага о приёме. Его урон +20%. Навсегда.",
    ["I stay near them, they stay near me, my side only takes effect while we're near each other and their side only takes effect while we're near each other. In return, every blow takes 10% less from me and every blow takes 10% less from them. Until I die."] = "Обязуемся держаться рядом. Пока мы рядом, каждый получает на 10% меньше урона. До моей смерти.",
    ["I won't strike them and they won't strike me. Until this fight ends."] = "До конца боя мы не атакуем друг друга.",
    ["When I'm downed, I give one of my lives, I won't raise my guard and I give a fifth of my health. In return, I stand back up. Until this fight ends."] = "Когда меня сбили с ног, отдаю жизнь и 20% здоровья, отказываюсь от блока и снова встаю. До конца боя.",
    ["I won't open my domain, they won't open their domain, my side only takes effect while we fight each other and their side only takes effect while we fight each other. In return, I hit 10% harder and they hit 10% harder. Until this fight ends."] = "В поединке друг с другом оба отказываемся от расширения территории. Урон обоих +10% до конца боя.",
    ["I give one of my lives and I take 20% more from every blow. In return, I hit 30% harder. Until this fight ends."] = "Жертвую одной жизнью и получаю на 20% больше урона. Мой урон +30% до конца боя.",
    ["E A R L Y   A C C E S S   B E G I N S   I N"] = "До раннего доступа",
    ["D A Y S"] = "Дни",
    ["H O U R S"] = "Часы",
    ["M I N U T E S"] = "Минуты",
    ["S E C O N D S"] = "Секунды",
    ["Opens Thursday, December 17  at  1:00 AM"] = "Открытие в четверг, 17 декабря, в 01:00",
    ["Y O U R   T I M E    -    5 : 0 0   P M   E S T"] = "Ваше время • 17:00 EST",
    ["GET EARLY ACCESS   -   R$ 800"] = "Ранний доступ — R$ 800",
    ["Buy the <font color=\"#E8C882\">game pass</font> and you can play <font color=\"#E8C882\">Calamity</font> right here on Roblox from the <font color=\"#E8C882\">16th</font>."] = "Купите <font color=\"#E8C882\">пропуск</font>, чтобы играть в <font color=\"#E8C882\">Calamity</font> в Roblox с <font color=\"#E8C882\">16-го числа</font>.",
    ["P L A Y E R S   H A V E   E A R L Y   A C C E S S"] = "Игроков с ранним доступом",
    ["THE TEAM"] = "Команда",
    ["SEND FEEDBACK"] = "Оставить отзыв",
    ["BUILD MAKER"] = "Редактор билда",
    ["T H E   T E A M"] = "Команда",
    ["CLOSE"] = "Закрыть",
    ["O W N E R     -     S C R I P T E R"] = "Владелец и программист",
    ["L E A D   S C R I P T E R"] = "Ведущий программист",
    ["M O D E L E R"] = "3D-моделлер",
    ["V F X   A R T I S T"] = "Художник по эффектам",
    ["P R O J E C T   M A N A G E R"] = "Руководитель проекта",
    ["A N I M A T O R"] = "Аниматор",
    ["C L O T H I N G   A R T I S T"] = "Дизайнер одежды",
    ["B U I L D I N G   C O N T R I B U T O R"] = "Строительство",
    ["S O U N D   D E S I G N"] = "Звуковое оформление",
    ["M A P   D E S I G N"] = "Дизайн карты",
    ["P R E - O R D E R"] = "Предзаказ",
    ["P R E - O R D E R E D"] = "Предзаказ оформлен",
    ["E A R L Y   A C C E S S"] = "Ранний доступ",
    ["PRE-ORDER   -   R$ 800"] = "Предзаказ — R$ 800",
    ["BACK"] = "Назад",
    ["GOT IT"] = "Понятно",
    ["Build name"] = "Название билда",
    ["CLAN"] = "Клан",
    ["NO LINEAGE"] = "Без клана",
    ["+10% EXP   NO STAT BONUSES"] = "+10% опыта, без бонусов к характеристикам",
    ["FREE"] = "Бесплатно",
    ["FUJIWARA"] = "Фудзивара",
    ["SUGAWARA"] = "Сугавара",
    ["OKKOTSU"] = "Оккоцу",
    ["ITADORI"] = "Итадори",
    ["KUGISAKI"] = "Кугисаки",
    ["FUSHIGURO"] = "Фусигуро",
    ["GOJO"] = "Годжо",
    ["ZEN'IN"] = "Дзэнин",
    ["KAMO"] = "Камо",
    ["PATH"] = "Путь",
    ["SORCERER"] = "Маг",
    ["A CURSED TECHNIQUE"] = "Проклятая техника",
    ["NO CURSED ENERGY"] = "Без проклятой энергии",
    ["A BODY PAST ANY HUMAN'S  SURE-HITS AND VEILS CAN'T READ YOU  CURSES BARELY FEEL YOU  CURSED TOOLS HIT FAR HARDER"] = "Сверхчеловеческое тело. Завесы и гарантированные попадания вас не распознают. Проклятия почти вас не чувствуют. Проклятые инструменты бьют гораздо сильнее.",
    ["BARELY ANY CURSED ENERGY"] = "Крохи проклятой энергии",
    ["+20 STRENGTH  +20 AGILITY  +10 DEFENSE  CURSED TOOLS HIT 15% HARDER  CARRY 5 TOOLS  ENOUGH CURSED ENERGY FOR A VEIL  CAN AWAKEN LATER"] = "+20 силы, +20 ловкости, +10 защиты. Урон проклятых инструментов +15%. Можно носить 5 инструментов. Энергии хватает на завесу. Позже возможно пробуждение.",
    ["OVERWHELMING CURSED ENERGY"] = "Колоссальная проклятая энергия",
    ["RESERVES AND OUTPUT START AT 100 AND GO HALF AGAIN PAST ANY GRADE'S CAP (450 AT SPECIAL GRADE)  A CURSED TECHNIQUE"] = "Запас и мощность стартуют со 100 и могут превысить предел ранга на 50% (450 на особом ранге). Доступна проклятая техника.",
    ["CURSED TECHNIQUE"] = "Проклятая техника",
    ["INVERSE"] = "Инверсия",
    ["Flips the blows that hit you."] = "Меняет силу ударов по вам на противоположную.",
    ["CURSED ENERGY DISCHARGE"] = "Выброс проклятой энергии",
    ["Raw cursed energy fired from your forehead."] = "Выстрел чистой проклятой энергией изо лба.",
    ["BOOGIE WOOGIE"] = "Буги-вуги",
    ["Clap your hands and two people trade places."] = "Хлопок в ладоши меняет двух людей местами.",
    ["DISASTER FLAMES"] = "Пламя бедствия",
    ["Throws fire and lava, and most of it keeps burning whoever it hits."] = "Огонь и лава поджигают цели при большинстве попаданий.",
    ["BLOOD MANIPULATION"] = "Манипуляция кровью",
    ["Turn your own blood into weapons. Every move costs blood as well as cursed energy."] = "Ваша кровь становится оружием. Каждый приём расходует кровь и проклятую энергию.",
    ["PROJECTION SORCERY"] = "Проекционная магия",
    ["You split each second into 24 frames and move along the path you planned."] = "Вы делите секунду на 24 кадра и движетесь по заданной траектории.",
    ["TECHNIQUE EXTINGUISHMENT"] = "Угасание техник",
    ["The Angel's light, which puts out cursed techniques."] = "Свет Ангела гасит проклятые техники.",
    ["CURSED SPIRIT MANIPULATION"] = "Манипуляция проклятыми духами",
    ["Curses you beat become yours to swallow and set loose on whoever you're fighting."] = "Поглощайте побеждённых духов и выпускайте их против врагов.",
    ["RIKA"] = "Рика",
    ["Rika, the Queen of Curses, bound to you by a promise."] = "Рика, Королева проклятий. Вас связывает обещание.",
    ["TEN SHADOWS"] = "Десять теней",
    ["Shikigami called out of your own shadow. You have to beat each one alone before it will answer you."] = "Призывайте сикигами из своей тени. Чтобы подчинить каждого, победите его в одиночку.",
    ["SHRINE"] = "Святилище",
    ["Slashes thrown with a sweep of your hand, and an arrow of fire."] = "Взмах руки выпускает разрезы. Также доступна огненная стрела.",
    ["LIMITLESS"] = "Безграничность",
    ["Infinity around you stops blows before they touch you."] = "Бесконечность останавливает удары до того, как они вас коснутся.",
    ["PERKS"] = "Преимущества",
    ["WON'T STAY DOWN"] = "Не сдаюсь",
    ["Once a life, the hit that should put you down doesn't. Nothing can touch you for 2 seconds and you get back up to 25% health."] = "Раз за жизнь переживаете смертельный удар, получаете неуязвимость на 2 с и восстанавливаете здоровье до 25%.",
    ["LEARNS THE HARD WAY"] = "Учусь на своих ошибках",
    ["Beating anything above your own grade gives 60% more EXP."] = "За победу над противником выше вашего ранга даётся на 60% больше опыта.",
    ["GORILLA BUILD"] = "Сила гориллы",
    ["15% more max health, and hits only throw you half as far. You sprint 5% slower."] = "Макс. здоровье +15%. Отбрасывание вдвое слабее. Спринт на 5% медленнее.",
    ["SURPRISINGLY FAST WALKER"] = "Быстрый шаг",
    ["You walk 40% faster."] = "Скорость ходьбы +40%.",
    ["LATE PUNCH"] = "Запоздалый удар",
    ["Your cursed energy lags behind your fist: every 4th hit lands again half a second later for 50% of it."] = "Энергия отстаёт от кулака. Каждый 4-й удар через 0,5 с повторно наносит 50% урона.",
    ["FEELING LUCKY"] = "На удачу",
    ["1 fight in 3 starts well: you hit 20% harder and get half your cursed energy back. 1 in 5 starts badly: 10% softer."] = "В одном бою из трёх урон растёт на 20% и возвращается половина энергии. В одном бою из пяти урон падает на 10%.",
    ["HAVING FUN NOW"] = "Вот теперь весело",
    ["Your Adrenaline kicks in at 40% health instead of 25%, and you hit 15% harder while it lasts."] = "Адреналин срабатывает при 40% здоровья вместо 25%. Пока он действует, урон +15%.",
    ["SOMEONE'S WATCHING"] = "За мной следят",
    ["The second something picks a fight with you, you see it through walls for 4 seconds."] = "Того, кто начал с вами бой, видно сквозь стены 4 с.",
    ["TOO STUBBORN TO FLINCH"] = "Не дрогну",
    ["Get hit 3 times in a row and the next hit can't stun or throw you. Every 8 seconds at most."] = "После 3 ударов подряд следующий не оглушит и не отбросит вас. Не чаще раза в 8 с.",
    ["50 METERS IN 3 SECONDS"] = "50 метров за 3 секунды",
    ["The first 3 seconds of a sprint are 25% faster and cost no stamina. Stop sprinting for 6 seconds and you can do it again."] = "Первые 3 с спринта вы на 25% быстрее и не тратите выносливость. Для повтора прервите спринт на 6 с.",
    ["NEVER QUITE EMPTY"] = "Последний резерв",
    ["Drop under 10% cursed energy in a fight and 25% comes right back. Once every 60 seconds."] = "Если в бою осталось меньше 10% энергии, сразу возвращается 25%. Раз в 60 с.",
    ["EATS ANYTHING"] = "Всеядность",
    ["You get hungry half as fast, and every meal heals 15% of your health."] = "Голод наступает вдвое медленнее. Любая еда восстанавливает 15% здоровья.",
    ["WAITS FOR IT"] = "Выжидание",
    ["Hold your guard for a second without getting hit, and the next hit on it costs you no posture."] = "Если держать блок 1 с без попаданий, следующий удар в блок не снизит стойкость.",
    ["WORKS FOR MONEY"] = "Работа за деньги",
    ["Every curse and curse user you beat pays you on the spot, ¥60 to ¥700 by its grade."] = "За каждое побеждённое проклятие или проклинателя сразу получаете от 60 до 700 иен в зависимости от ранга.",
    ["SAVES THE BIG ONE"] = "Козырь в рукаве",
    ["Go 8 seconds in a fight without your technique and the next move is free and hits 30% harder."] = "Не используйте технику 8 с в бою, и следующий приём не потребует энергии и нанесёт на 30% больше урона.",
    ["SEVEN TO THREE"] = "Семь к трём",
    ["Every 7th hit you land with your fists or weapon does 60% more."] = "Каждый 7-й успешный удар кулаком или оружием наносит на 60% больше урона.",
    ["MY BEST FRIEND"] = "Мой лучший друг",
    ["Fight within 30 studs of someone in your party and you both hit 8% harder."] = "В бою в радиусе 30 студов от союзника по группе вы оба наносите на 8% больше урона.",
    ["FLAWS"] = "Недостатки",
    ["Each one gives points back - and is a real handicap."] = "Каждый недостаток возвращает очки, но ощутимо мешает в бою.",
    ["BURNS IN THE SUN"] = "Сгораю на солнце",
    ["Outside in daylight, hits do 25% more to you. Inside a veil you're fine."] = "Днём под открытым небом вы получаете на 25% больше урона. Завеса защищает от эффекта.",
    ["GLASS JAW"] = "Стеклянная челюсть",
    ["Hits do 10% more to you, and a heavy one leaves you seeing stars: slow, and no sprinting for 2.5 seconds."] = "Входящий урон +10%. Тяжёлый удар замедляет и лишает спринта на 2,5 с.",
    ["ALWAYS LATE"] = "Вечно опаздываю",
    ["You sprint 15% slower, and your dash comes back 35% later."] = "Скорость спринта −15%. Рывок восстанавливается на 35% дольше.",
    ["BORED BY WEAKLINGS"] = "Со слабыми скучно",
    ["Beating anything under your own grade only gives a third of the EXP. Everything else gives 10% less."] = "За противников ниже вашего ранга получаете треть опыта. За остальных — на 10% меньше.",
    ["LEAKS CURSED ENERGY"] = "Утечка энергии",
    ["Over half full, your cursed energy drips away, 1.5% a second. Curses and curse users smell it from 50% further."] = "При запасе выше половины теряете 1,5% энергии в секунду. Проклятия и проклинатели чуют вас на 50% дальше.",
    ["SPARKLESS"] = "Без искры",
    ["You can never land a Black Flash."] = "Чёрная вспышка недоступна.",
    ["OUT OF BREATH"] = "Одышка",
    ["15% less stamina. Run it dry and you have to stop: no sprint and no dash for 4 seconds."] = "Выносливость −15%. Когда она кончается, спринт и рывок недоступны 4 с.",
    ["USELESS WHEN HUNGRY"] = "Голодная слабость",
    ["You get hungry 50% faster, and under half hunger you hit 15% softer."] = "Голод наступает на 50% быстрее. При сытости ниже половины урон −15%.",
    ["SLOPPY GUARD"] = "Небрежный блок",
    ["The first hit on your guard each time you raise it wears it down 2.5 times as much."] = "После каждого поднятия блока первый удар снижает стойкость в 2,5 раза сильнее.",
    ["OLD WOUNDS REOPEN"] = "Старые раны",
    ["Any hit that takes 8% of your health starts you bleeding, and bleeding does 30% more to you."] = "Удар на 8% здоровья вызывает кровотечение. Урон от кровотечения +30%.",
    ["LOST YOUR GLASSES"] = "Потерянные очки",
    ["Without glasses on, your sense (J) only reaches a third as far."] = "Без очков радиус чутья (J) сокращается втрое.",
    ["INFAMOUS"] = "Дурная слава",
    ["The clans think the worst of you. You lose standing with them twice as fast and earn it half as fast."] = "Репутацию у кланов вдвое быстрее теряете и вдвое медленнее зарабатываете.",
    ["BURNS OUT"] = "Выгорание",
    ["Use your technique 3 times inside 8 seconds and it burns out: gone for 5 seconds."] = "Примените технику 3 раза за 8 с, и она станет недоступна на 5 с.",
    ["CAN'T FINISH IT"] = "Не могу добить",
    ["Once a person is under 40% health you start holding back: your hits on them do 35% less. Curses don't count."] = "Когда у человека меньше 40% здоровья, вы наносите ему на 35% меньше урона. На проклятия не действует.",
    ["CURSES LOVE YOU"] = "Любимец проклятий",
    ["Curses and curse users notice you from twice as far, and go for you before anyone else."] = "Проклятия и проклинатели замечают вас вдвое дальше и атакуют в первую очередь.",
    ["OWES MEI MEI"] = "Долг Мэй Мэй",
    ["A quarter of all the yen you earn goes straight to Mei Mei."] = "Четверть заработанных иен сразу уходит Мэй Мэй.",
    ["SPECIAL"] = "Особый дар",
    ["Rolled in the menu - pick the one you'd build around."] = "Дар выпадает в меню. Здесь выберите тот, под который собираете билд.",
    ["SIX EYES"] = "Шесть глаз",
    ["Everything costs 40% less cursed energy, and Sense reaches 150% farther, reads people for free and sees through Hide."] = "Расход проклятой энергии −40%. Дальность чутья +150%. Чтение людей бесплатно, сокрытие не мешает.",
    ["MYTHIC"] = "Мифический",
    ["SUKUNA'S VESSEL"] = "Сосуд Сукуны",
    ["At 10% health, wake Sukuna once a life: cursed energy, RCT efficiency and half your health come back, and a third bar holds his Shrine, stronger with every finger you eat."] = "При 10% здоровья раз за жизнь пробудите Сукуну. Вернутся энергия, эффективность обратной проклятой техники и половина здоровья. На третьей панели появится Святилище, которое усиливается с каждым съеденным пальцем.",
    ["UNMATCHED PRODIGY"] = "Непревзойдённый гений",
    ["Your Intelligence cap is 200 higher and it starts at 50, and Learn picks up the next move that hits you, for 2 uses before the fight ends."] = "Интеллект начинается с 50, его предел выше на 200. «Обучение» копирует следующий попавший по вам приём на 2 применения до конца боя.",
    ["CHOSEN BY THE SPARKS"] = "Избранник искр",
    ["Black flashes are 1.75 times as likely and can climb 1.75 times higher, and each one you land in a fight adds another 30%, up to 90%."] = "Шанс и предел Чёрной вспышки в 1,75 раза выше. Каждая успешная вспышка в бою даёт ещё 30%, максимум 90%.",
    ["LEGENDARY"] = "Легендарный",
    ["OVERWHELMING RESERVES"] = "Неисчерпаемый запас",
    ["+60% cursed energy."] = "Запас проклятой энергии +60%.",
    ["SOUL PERCEPTION"] = "Восприятие души",
    ["Damage you deal can't be healed for 7 seconds, lost limbs included, and the Split Soul Katana works at full strength in your hands."] = "Нанесённый урон нельзя исцелить 7 с, включая потерю конечностей. Катана рассечения души работает в полную силу.",
    ["LOCKED IN"] = "Предельная концентрация",
    ["Zone never drops below 15%, and it fills 25% faster."] = "Шкала зоны не падает ниже 15% и заполняется на 25% быстрее.",
    ["RARE"] = "Редкий",
    ["ELECTRIC CE"] = "Электрическая проклятая энергия",
    ["Fists with cursed energy behind them build the Kamutoke's overcharge, and physical moves have a 3% chance to strike with lightning for 6 damage."] = "Усиленные энергией удары кулаком заряжают Камутокэ. Физические приёмы с шансом 3% вызывают молнию на 6 урона.",
    ["ROUGH CE"] = "Грубая проклятая энергия",
    ["Fists with cursed energy behind them deal 6.5% more damage and 9% more posture damage, and physical moves 8% and 12% more."] = "Усиленные энергией кулаки наносят на 6,5% больше урона и на 9% больше урона стойкости. Для физических приёмов бонусы 8% и 12%.",
    ["CURTAIN CALL"] = "Занавес",
    ["Veils, simple domains and domain expansions reach 30% farther."] = "Радиус завес, простой территории и расширения территории +30%.",
    ["UNCOMMON"] = "Необычный",
    ["VENDETTA"] = "Вендетта",
    ["Whoever last knocked you out takes 12% more damage from you, and Sense finds them at any range, until you knock them out."] = "Последний, кто вас вырубил, получает от вас на 12% больше урона. Чутьё находит его на любом расстоянии, пока вы его не вырубите.",
    ["EMOTIONAL"] = "Эмоциональность",
    ["Every parry gives back 2% of your cursed energy."] = "Каждое парирование возвращает 2% проклятой энергии.",
    ["ONGUARD"] = "Начеку",
    ["The first blow you take in each fight deals 50% less damage."] = "Первый удар по вам в каждом бою наносит вдвое меньше урона.",
    ["COMMON"] = "Обычный",
    ["CALM"] = "Спокойствие",
    ["Terrified's penalties on you are 70% weaker."] = "Штрафы от ужаса слабее на 70%.",
    ["NONE"] = "Нет",
    ["No special."] = "Без особого дара.",
    ["CARD"] = "Карточка",
    ["CODE"] = "Код",
    ["SAVES"] = "Сохранения",
    ["NEW"] = "Новый",
    ["IDENTITY"] = "Персонаж",
    ["STATS"] = "Характеристики",
    ["SKILL TREE"] = "Дерево навыков",
    ["VOWS"] = "Обеты",
    ["PROGRESS"] = "Развитие",
    ["SUMMARY"] = "Итог",
    ["An old Kyoto clan."] = "Древний клан из Киото.",
    ["A proud old clan from the Zen'in Estate. They only respect people who can fight."] = "Гордый древний клан из поместья Дзэнин. Уважает лишь тех, кто умеет сражаться.",
    ["The strongest of the big three."] = "Сильнейший из трёх великих кланов.",
    ["From a village in the middle of nowhere, and they left the first chance they got."] = "Родом из глухой деревни. Уехали при первой возможности.",
    ["Michizane's descendants, and most of them are born with cursed energy to spare."] = "Потомки Митидзанэ. Большинство с рождения обладает избытком проклятой энергии.",
    ["Court sorcerers of the Heian age."] = "Придворные маги эпохи Хэйан.",
    ["Nobody in your family has ever seen a curse."] = "В вашей семье никто никогда не видел проклятий.",
    ["Flaw: NO STAT BONUSES"] = "Недостаток — нет бонусов к характеристикам.",
    ["CURSE LEVEL"] = "Уровень проклятия",
    ["Grade comes with the level (Curse 10 Grade 3, 20 Grade 2, 30 Semi-Grade 1, 40 Grade 1, 50 Special Grade)."] = "Ранг зависит от уровня. 10 — третий, 20 — второй, 30 — полупервый, 40 — первый, 50 — особый.",
    ["SPECIAL GRADE"] = "Особый ранг",
    ["STRENGTH"] = "Сила",
    ["Physical blows, carrying, grabs."] = "Удары, перенос тяжестей и захваты.",
    ["MAX"] = "Макс.",
    ["AGILITY"] = "Ловкость",
    ["Run, dash, and how fast you recover."] = "Бег, рывок и скорость восстановления.",
    ["DEFENSE"] = "Защита",
    ["Health and damage taken."] = "Здоровье и входящий урон.",
    ["RESERVES"] = "Запас",
    ["Your cursed energy pool."] = "Объём проклятой энергии.",
    ["OUTPUT"] = "Мощность",
    ["Technique damage and its tier (101 STRONG, 201 FINAL). Gates Maximum Output upgrades."] = "Урон и ступень техники (101 — сильная, 201 — финальная). Открывает улучшения максимальной мощности.",
    ["BARRIER"] = "Барьер",
    ["Veils, Simple Domain, Domain Expansion (100 incomplete, 200 closed, 300 open)."] = "Завесы, простая территория и расширение территории (100 — незавершённое, 200 — закрытое, 300 — открытое).",
    ["INTELLIGENCE"] = "Интеллект",
    ["EXP, grade EXP, sensing."] = "Опыт, опыт ранга и чутьё.",
    ["WHAT IT COMES TO"] = "Результат",
    ["Base health 240 at Special Grade.   Technique tier: WEAK (Output 0).   Barrier 8: no domain."] = "Базовое здоровье на особом ранге — 240. Техника слабая (мощность 0). Барьер 8 — нет территории.",
    ["BINDING VOWS"] = "Связывающие обеты",
    ["Blade Forsaken   SWORN"] = "Отречение от клинка • клятва",
    ["I will never wield a katana-type weapon. In return, my cursed energy goes 10% further. Forever."] = "Навсегда отказываюсь от катан. Взамен проклятой энергии хватает на 10% дольше.",
    ["Overtime   SWORN"] = "Сверхурочные • клятва",
    ["This vow only takes effect once a fight has run 60 seconds and I hold back almost a third of my strength. In return, I hit 20% harder. Until I die."] = "После 60 с боя сдерживаю почти треть силы. Взамен урон +20%. До смерти.",
    ["No Second Chances   SWORN"] = "Без второго шанса • клятва",
    ["I won't heal myself with reversed cursed energy and I give up a fifth of my health. In return, I hold 15% more cursed energy and my cursed energy gathers 20% faster. Until I die."] = "Отказываюсь от самоисцеления обратной техникой и пятой части здоровья. Запас энергии +15%, восстановление +20%. До смерти.",
    ["Announce   SWORN"] = "Предупреждение • клятва",
    ["A mark warns them as I cast . In return,  hits 20% harder. Forever.  (picks its move / weapon in game)"] = "Метка предупреждает врага о приёме. Его урон +20%. Навсегда. Приём или оружие выбирается в игре.",
    ["Close Range   SWORN"] = "Ближний бой • клятва",
    ["I cast  only within 8 studs of a foe and a mark warns them as I cast . In return,  costs half. Forever.  (picks its move / weapon in game)"] = "Применяю приём лишь в пределах 8 студов от врага и предупреждаю его меткой. Расход вдвое меньше. Навсегда. Выбор в игре.",
    ["Last Resort   SWORN"] = "Крайняя мера • клятва",
    ["This vow only takes effect below 30% HP, I cast  once a fight, each  takes a twentieth of my health and a mark warns them as I cast . In return,  can't be blocked. Forever.  (picks its move / weapon in game)"] = "При здоровье ниже 30% раз за бой трачу 5% здоровья и предупреждаю врага меткой. Приём нельзя заблокировать. Навсегда. Выбор в игре.",
    ["Once a Fight   SWORN"] = "Раз за бой • клятва",
    ["I cast  once a fight, I cast  only right after a parry, this vow only takes effect below 30% HP and a mark warns them as I cast . In return,  is a black flash, once a fight. Forever.  (picks its move / weapon in game)"] = "При здоровье ниже 30% сразу после парирования предупреждаю врага меткой. Выбранный приём даёт Чёрную вспышку раз за бой. Навсегда.",
    ["Arm for a Move   QUICK"] = "Рука за приём • быстрый",
    ["I give my left arm until this fight ends, I give a fifth of my health and I speak it aloud for 2 seconds first. In return, let me use , once.  (picks its move / weapon in game)"] = "Отдаю левую руку до конца боя и 20% здоровья. Произношу обет 2 с. Взамен один раз применяю выбранный приём.",
    ["Arms and Legs   QUICK"] = "Руки и ноги • быстрый",
    ["I give both my arms until this fight ends, I give both my legs until this fight ends and I speak it aloud for 3 seconds first. In return, let me use my vow's own move, once.  (picks its move / weapon in game)"] = "Отдаю обе руки и ноги до конца боя. Произношу обет 3 с. Взамен один раз применяю приём обета.",
    ["Empty the Well   QUICK"] = "До последней капли • быстрый",
    ["I give up half of my cursed energy. In return, fill me with cursed energy. Until this fight ends."] = "Жертвую половиной проклятой энергии. Взамен наполняюсь энергией до конца боя.",
    ["Limiter   QUICK"] = "Ограничитель • быстрый",
    ["My cursed energy bleeds 3% a second and I take 30% more from every blow. In return, I hit 20% harder and my guard wears 20% slower. While I hold it."] = "Пока поддерживаю обет, теряю 3% энергии в секунду и получаю на 30% больше урона. Мой урон +20%, блок изнашивается на 20% медленнее.",
    ["One Foe   QUICK"] = "Один враг • быстрый",
    ["I'll strike no one but the first foe I hit. In return, I hit 10% harder. Until this fight ends."] = "До конца боя бью лишь первого противника, по которому попал. Урон +10%.",
    ["Last Light   QUICK"] = "Последний свет • быстрый",
    ["I give one of my lives and I take 20% more from every blow. In return, I hit 30% harder. Until this fight ends.  (picks its move / weapon in game)"] = "Жертвую одной жизнью и получаю на 20% больше урона. Мой урон +30% до конца боя. Выбор в игре.",
    ["Last Draw   QUICK"] = "Последний взмах • быстрый",
    ["I will never wield a katana-type weapon until I die, I give my left arm until this fight ends, I give my left leg until this fight ends and I speak it aloud for 3 seconds first. In return, let me draw one last time."] = "До смерти отказываюсь от катан, до конца боя — от левой руки и ноги. Произношу обет 3 с и в последний раз обнажаю клинок.",
    ["Second Wind   QUICK"] = "Второе дыхание • быстрый",
    ["When my health drops under a third, I give up almost a third of my cursed energy. In return, my reversal heals 25% more. Until this fight ends."] = "При здоровье ниже трети жертвую почти третью энергии. Обратная техника лечит на 25% больше до конца боя.",
    ["Slip the Hold   QUICK"] = "Выход из захвата • быстрый",
    ["When I'm grabbed, I give a fifth of my health and I won't raise my guard until this fight ends. In return, let me go."] = "В захвате отдаю 20% здоровья и отказываюсь от блока до конца боя. Взамен освобождаюсь.",
    ["Get Back Up   QUICK"] = "Подъём • быстрый",
    ["When I'm downed, I give one of my lives, I won't raise my guard and I give a fifth of my health. In return, I stand back up. Until this fight ends.  (picks its move / weapon in game)"] = "Когда меня сбили с ног, отдаю жизнь и 20% здоровья, отказываюсь от блока и снова встаю. До конца боя. Выбор в игре.",
    ["The Fair Fight   QUICK"] = "Честный бой • быстрый",
    ["I won't open my domain, they won't open their domain, my side only takes effect while we fight each other and their side only takes effect while we fight each other. In return, I hit 10% harder and they hit 10% harder. Until this fight ends.  (picks its move / weapon in game)"] = "В поединке друг с другом оба отказываемся от расширения территории. Урон обоих +10% до конца боя. Выбор в игре.",
    ["Truce   QUICK"] = "Перемирие • быстрый",
    ["I won't strike them and they won't strike me. Until this fight ends.  (picks its move / weapon in game)"] = "До конца боя мы не атакуем друг друга. Выбор в игре.",
    ["Back to Back   QUICK"] = "Спина к спине • быстрый",
    ["I stay near them, they stay near me, my side only takes effect while we're near each other and their side only takes effect while we're near each other. In return, every blow takes 10% less from me and every blow takes 10% less from them. Until I die.  (picks its move / weapon in game)"] = "Обязуемся держаться рядом. Пока мы рядом, каждый получает на 10% меньше урона. До моей смерти. Выбор в игре.",
    ["Mercy   QUICK"] = "Пощада • быстрый",
    ["I leave this fight, the loot is theirs and they won't execute me. Until this fight ends."] = "Выхожу из боя и отдаю добычу противнику. Взамен меня не казнят. До конца боя.",
    ["LIFE"] = "Жизнь",
    ["Perma death: lives, bigger EXP, reincarnation when the last goes. Infinite: no lives, slower."] = "Окончательная смерть даёт больше опыта, но жизни ограничены. После последней — перерождение. С бесконечными жизнями развитие медленнее.",
    ["LIFE MODE"] = "Режим жизни",
    ["PERMA DEATH"] = "Окончательная смерть",
    ["INFINITE LIVES"] = "Бесконечные жизни",
    ["EXP +100%   Grade EXP +50%   Yen +50%   Lives 3, one back every 5 Curse levels"] = "Опыт +100%, опыт ранга +50%, иены +50%. 3 жизни, одна возвращается каждые 5 уровней проклятия.",
    ["REINCARNATIONS"] = "Перерождения",
    ["SIDE + WORK"] = "Сторона и работа",
    ["STARTS AS"] = "Начальный путь",
    ["JUJUTSU SORCERER"] = "Маг дзюдзюцу",
    ["CURSE USER"] = "Проклинатель",
    ["JOB"] = "Работа",
    ["EXECUTIONER"] = "Палач",
    ["FREELANCE SORCERER"] = "Независимый маг",
    ["CONTRACTOR"] = "Наёмник",
    ["Jujutsu Tech: Missions for the school, curses and curse users put down on the job."] = "Магический техникум. Выполняйте задания школы, уничтожайте проклятия и проклинателей.",
    ["YOUR TECHNIQUE'S OWN"] = "Особенности техники",
    ["Nothing extra for this path / technique. (Maki: the awakening. Rika: her bond. Ten Shadows: tamed shadows.)"] = "Для этого пути или техники дополнений нет. У Маки — пробуждение, у Рики — связь, у Десяти теней — подчинённые сикигами.",
    ["BLADE FORSAKEN"] = "Отречение от клинка",
    ["SWORN VOW  -  forever"] = "Клятва • навсегда",
    ["Gain 10  -  costs 3 links (gives 11.2)."] = "Выгода 10 за 3 звена (дают 11,2).",
    ["New Build"]="Новый билд", ["Save"]="Сохранить", ["Load"]="Загрузить",
    ["Reset"]="Сбросить", ["Close"]="Закрыть", ["Copy"]="Копировать",
}
local names={}
for k,v in pairs(words) do
    if #k<70 then names[k:upper()]=v end
end
local function lookup(t)
    return words[t] or names[t:upper()]
end
local tier={WEAK="слабая",STRONG="сильная",FINAL="финальная"}
local types={SKILL="Навык",PASSIVE="Пассивный навык",KEYSTONE="Ключевой навык"}
local function formatText(t)
    local rarity=t:match("^Rarity: (%a+)$")
    if rarity and lookup(rarity) then return "Редкость: "..lookup(rarity) end
    local points=t:match("^Gives (%d+) points?$")
    if points then return "Возвращает очков: "..points end
    local n=t:match("^Needs Output (%d+)%.$")
    if n then return "Требуемая мощность: "..n end
    local ty=t:match("^(%a+)%s+%-%s+Curse %d+")
    if ty and types[ty:upper()] then
        return t:gsub("^%a+%s+%-%s+Curse ",types[ty:upper()].." • ур. "):gsub("  Output "," • мощность "):gsub("  %-  "," • "):gsub(" CP$"," ОП")
    end
    if t:find("^Curse Points:") then
        return t:gsub("Curse Points:","Очки проклятия:"):gsub(" left of "," из "):gsub(" at Curse "," на ур. "):gsub("Click a node for its upgrades%.","Нажмите на узел для просмотра улучшений.")
    end
    if t:find("^Keystone slots:") then return t:gsub("Keystone slots:","Ключевые навыки:"):gsub("one at Curse","по ячейке на ур.") end
    if t:find("^Base health ") then
        local hp,rank,power,b,domain=t:match("^Base health (%d+) at Special Grade%.%s+Technique tier: (%u+) %(Output (%d+)%)%.%s+Barrier (%d+): (.-)%.$")
        local dom={["no domain"]="нет территории",["incomplete domain"]="незавершённая территория",["closed domain"]="закрытая территория",["open domain"]="открытая территория"}
        if hp and tier[rank] and dom[domain] then return "Базовое здоровье на особом ранге — "..hp..". Техника: "..tier[rank].." (мощность "..power.."). Барьер "..b.." — "..dom[domain].."." end
    end
    local benefit,count,total=t:match("^Gain ([%d.]+)%s+%-%s+costs (%d+) links? %(gives ([%d.]+)%)%.$")
    if benefit then return "Выгода: "..benefit:gsub("%.",",").." • Звенья: "..count.." (дают "..total:gsub("%.",",")..")" end
    if t:find("^Each one: EXP") then return t:gsub("Each one: EXP","За каждое перерождение: опыт"):gsub("grade EXP","опыт ранга"):gsub("stacking:","суммарно:"):gsub(" now","") end
    if t:find("^%d+ moves") then return t:gsub("^(%d+) moves","Приёмы: %1"):gsub("(%d+) upgrades","Улучшения: %1"):gsub(" CP"," ОП") end
    if t:find("^Lineage %d") or t:find("^Stats %d") then return t:gsub("^Lineage","Родословная"):gsub("^Stats","Характеристики"):gsub(" points"," очк.") end
    local key,val=t:match("^([%a ]+): (.+)$")
    local labels={Grade="Ранг",["Starts as"]="Начальный путь",Job="Работа"}
    if labels[key] and lookup(val) then return labels[key]..": "..lookup(val) end
    if t:find("  %-  ") then
        local parts={}
        for part in (t.."  -  "):gmatch("(.-)  %-  ") do
            local item=lookup(part)
            if not item then return nil end
            table.insert(parts,item)
        end
        return table.concat(parts," • ")
    end
    return nil
end

local function translate(s)
    if #s>4096 or not s:find("[A-Za-z]") then return s end
    local left,t,right=s:match("^(%s*)(.-)(%s*)$")
    local out=lookup(t) or formatText(t)
    if not out then
        local prefix,num=t:match("^([%a ]+)(:%s*[%d%.%%/ ]+)$")
        if prefix and lookup(prefix) then out=lookup(prefix)..num end
        local tag,body,ending=t:match("^(<[%a][^>]*>)([^<>]+)(</%a+>)$")
        if tag and lookup(body) then out=tag..lookup(body)..ending end
    end
    if not out then
        local cost=t:match("^Costs (%d+) points?$")
        local links=t:match("^(%d+) links?$")
        if t:match("</font> just bought early access!$") then
            out=t:gsub(" just bought early access!$"," теперь с ранним доступом!")
        elseif cost then out="Цена: "..cost.." очк."
        elseif links then out="Звенья: "..links
        elseif t:match("^CURSE %d+$") then out=t:gsub("CURSE","Уровень")
        elseif t:match("^LINEAGE <") then
            out=t:gsub("LINEAGE","Род"):gsub("STATS","Статы"):gsub("CURSE POINTS","Очки проклятия"):gsub("VOWS","Обеты")
        elseif t:match("^Points:") then
            out=t:gsub("Points:","Осталось очков:"):gsub(" left of "," из "):gsub("flaws up to","недостатки до"):gsub("a level","за уровень"):gsub("Cap (%d+) at Special Grade","Предел на особом ранге — %1")
        elseif t:match("^Sworn vows:") then
            out=t:gsub("Sworn vows:","Клятвы:"):gsub("Quick vows:","Быстрые обеты:"):gsub("slots at Curse","ячейки на уровнях"):gsub("quick at","быстрые на"):gsub("Bigger gains cost more links.","Чем больше выгода, тем больше нужно звеньев.")
        elseif t:match("^[+-]%d") or t:match("^Flaw:") then
            out=t:gsub("Flaw:","Штраф:"):gsub("Kin:","Родство:"):gsub("BLOOD MANIPULATION",words["BLOOD MANIPULATION"])
                :gsub("PROJECTION SORCERY",words["PROJECTION SORCERY"]):gsub("TEN SHADOWS",words["TEN SHADOWS"])
                :gsub("NO CURSED ENERGY",words["NO CURSED ENERGY"]):gsub("BARELY ANY","Крохи энергии")
                :gsub("[A-Z]+",function(k) return words[k] or k end)
        end
    end
    if out then return left..out..right end
    return s
end
local panel = Instance.new("ScreenGui")
panel.Name = "TranslateRU"
panel.ResetOnSpawn = false
panel.DisplayOrder = 1000
panel.AutoLocalize = false
local button = Instance.new("TextButton")
button.Name = "Toggle"
button.AnchorPoint = Vector2.new(1,0)
button.Position = UDim2.new(1,-14,0,14)
button.Size = UDim2.fromOffset(190,44)
button.BackgroundColor3 = Color3.fromRGB(20,24,34)
button.BorderSizePixel = 0
button.Font = Enum.Font.GothamBold
button.TextSize = 15
button.Parent = panel
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0,12)
corner.Parent = button
local border = Instance.new("UIStroke")
border.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
border.Parent = button

-- No text writes in game events. One bounded worker owns all edits.
local render=game:GetService("RunService").PreRender
local live,items={},{}
local cursor=1
local enabled,closing=true,false
-- Only Build Maker needs the pre-render fast path. Bound immediate updates and defer any re-entrant notifications.
local dirty={}
local function enqueue(entry)
    if enabled and not closing and not entry.queued and #dirty<1024 then
        entry.queued=true
        dirty[#dirty+1]=entry
    end
end
local function remove(o)
    local f=live[o]
    if not f then return end
    live[o]=nil
    if f.listener then f.listener:Disconnect() end
    local last=items[#items]
    items[f.index]=last
    last.index=f.index
    items[#items]=nil
end
local refresh
local function add(o,initial)
    if closing or live[o] then return end
    local keys
    if o:IsA("TextLabel") or o:IsA("TextButton") then keys={"Text"}
    elseif o:IsA("TextBox") then keys={"PlaceholderText"}
    elseif o:IsA("ProximityPrompt") then keys={"ActionText","ObjectText"}
    elseif o:IsA("Tool") then keys={"ToolTip"}
    else return end
    local p=o
    local build=false
    while p do
        if p==panel or p.Name=="TranslationDiagnostics" or p.Name:lower():find("chat",1,true) then return end
        if p.Name=="BuildMaker" then build=true end
        p=p.Parent
    end
    local f={obj=o,index=#items+1,fields={}}
    for _,k in ipairs(keys) do table.insert(f.fields,{key=k}) end
    items[f.index]=f
    live[o]=f
    if build and #keys==1 then
        local field=f.fields[1]
        f.listener=o:GetPropertyChangedSignal(field.key):Connect(function()
            if live[o]==f and o[field.key]~=field.output then refresh(f) end
        end)
        if initial then enqueue(f) else refresh(f) end
    end
end
local function visible(o)
    local node=o
    while node do
        if node:IsA("GuiObject") and not node.Visible then return false end
        if (node:IsA("LayerCollector") or node:IsA("ProximityPrompt")) and not node.Enabled then return false end
        node=node.Parent
    end
    return true
end
local frame=0
local function apply(o,f)
    local raw=o[f.key]
    if not enabled then
        local restore=f.source
        local same=raw==f.output
        f.source,f.output,f.last=nil,nil,nil
        if same and restore then o[f.key]=restore return 1 end
        return 0
    end
    if raw==f.output or raw==f.last then return 0 end
    if f.frame==frame then return 0 end
    f.frame=frame
    local result
    if raw==f.source then
        result=f.output
    else
        result=translate(raw)
        if result==raw then
            f.source,f.output,f.last=nil,nil,raw
            return 0
        end
    end
    f.last=nil
    f.source,f.output=raw,result
    o[f.key]=result
    return 1
end
local updating=false
local attempts=0
refresh=function(entry)
    if not enabled or closing then return end
    local field=entry.fields[1]
    if updating or attempts>=192 or field.immediate==frame then
        enqueue(entry)
        return
    end
    attempts=attempts+1
    field.immediate=frame
    -- A click may arrive after the render pass has already handled this label.
    field.frame=nil
    updating=true
    local ok=pcall(apply,entry.obj,field)
    updating=false
    if not ok then enqueue(entry) end
end
local links={}
local function connect(signal,fn)
    table.insert(links,signal:Connect(fn))
end
local function attach(root)
    connect(root.DescendantAdded,add)
    connect(root.DescendantRemoving,remove)
end
attach(gui)
attach(workspace)
local player=game:GetService("Players").LocalPlayer
local pack=player:FindFirstChildOfClass("Backpack")
if pack then attach(pack) end
connect(player.ChildAdded,function(o)
    if o:IsA("Backpack") then
        attach(o)
        for _,tool in ipairs(o:GetChildren()) do add(tool) end
    end
end)
local function caption()
    button.Text=enabled and "RU 2.3   •   ВКЛ" or "RU 2.3   •   ВЫКЛ"
    button.TextColor3=enabled and Color3.fromRGB(108,242,189) or Color3.fromRGB(255,157,150)
    border.Color=button.TextColor3
end
-- Include textless backdrop screens, which don't appear in text dumps.
local menu=Instance.new("TextButton")
menu.Name="ToggleGameUI"
menu.AnchorPoint=button.AnchorPoint
menu.Position=UDim2.new(1,-14,0,64)
menu.Size=button.Size
menu.Font=button.Font
menu.TextSize=14
menu.BackgroundColor3=button.BackgroundColor3
menu.BorderSizePixel=0
menu.TextColor3=Color3.fromRGB(176,216,255)
menu.Text="Скрыть меню  ·  F8"
local rounded=Instance.new("UICorner")
rounded.CornerRadius=corner.CornerRadius
rounded.Parent=menu
menu.Parent=panel
local hidden=false
local screens={}
local function conceal(o)
    if not hidden or o==panel or not o:IsA("ScreenGui") or screens[o]
        or o.Name=="TranslationDiagnostics" or o.Name=="TouchGui" then return end
    local state={enabled=o.Enabled}
    screens[o]=state
    state.link=o:GetPropertyChangedSignal("Enabled"):Connect(function()
        if hidden and screens[o]==state and o.Enabled then
            state.enabled=true
            o.Enabled=false
        end
    end)
    if o.Enabled then o.Enabled=false end
end
local function release(o)
    local state=screens[o]
    if not state then return end
    screens[o]=nil
    state.link:Disconnect()
    if state.enabled then o.Enabled=true end
end
local function restore()
    hidden=false
    for o in pairs(screens) do release(o) end
    menu.Text="Скрыть меню  ·  F8"
end
local function toggleMenu()
    if closing then return end
    if hidden then restore() return end
    hidden=true
    for _,o in ipairs(gui:GetChildren()) do conceal(o) end
    menu.Text="Вернуть меню  ·  F8"
end
connect(gui.DescendantAdded,conceal)
connect(gui.DescendantRemoving,release)
connect(menu.Activated,toggleMenu)
local input=game:GetService("UserInputService")
connect(input.InputBegan,function(key)
    if closing or input:GetFocusedTextBox() then return end
    if key.KeyCode==Enum.KeyCode.F8 then toggleMenu()
    elseif key.KeyCode==Enum.KeyCode.RightShift then
        panel.Enabled=not panel.Enabled
    end
end)
local remaining=0
function api.enable()
    if closing then return false end
    enabled=true
    caption()
    return true
end
connect(button.Activated,function()
    if closing then return end
    enabled=not enabled
    remaining=#items
    caption()
end)
caption()
panel.Parent=gui
-- Traverse the initial tree incrementally, avoiding a full workspace snapshot.
local scan={workspace}
if pack then table.insert(scan,pack) end
table.insert(scan,gui)
local tick
local function step()
    frame=frame+1
    attempts=0
    if enabled then
        local untilTime=os.clock()+0.0015
        for _=1,math.min(160,#dirty) do
            local e=table.remove(dirty)
            if not e then break end
            e.queued=false
            if live[e.obj]==e and visible(e.obj) then apply(e.obj,e.fields[1]) end
            if os.clock()>=untilTime then break end
        end
    end
    local deadline=os.clock()+0.0015
    if enabled then
        for _=1,64 do
            local o=table.remove(scan)
            if not o then break end
            if o.Parent and (o:IsDescendantOf(gui) or o:IsDescendantOf(workspace) or o==gui or o==workspace or (pack and (o==pack or o:IsDescendantOf(pack)))) then
                add(o,true)
                for _,child in ipairs(o:GetChildren()) do table.insert(scan,child) end
            end
            if os.clock()>=deadline then break end
        end
    elseif remaining<=0 then
        if closing then
            tick:Disconnect()
            if env.TranslateRU==api then env.TranslateRU=nil end
        end
        return
    end
    local writes=0
    for _=1,math.min(48,#items) do
        if cursor>#items then cursor=1 end
        local entry=items[cursor]
        if not entry then break end
        cursor=cursor+1
        if not enabled or visible(entry.obj) then
            for _,f in ipairs(entry.fields) do
                if live[entry.obj]~=entry then break end
                writes=writes+apply(entry.obj,f)
            end
        end
        if not enabled then remaining=remaining-1 end
        if writes>=9 or os.clock()>=deadline then break end
    end
end
function api.stop()
    if closing then return end
    enabled,closing=false,true
    remaining=#items
    for _,link in ipairs(links) do link:Disconnect() end
    for _,e in ipairs(items) do
        if e.listener then e.listener:Disconnect() end
    end
    dirty={}
    restore()
    panel:Destroy()
    scan={}
end
tick=render:Connect(function()
    updating=true
    local ok,err=pcall(step)
    updating=false
    if not ok then
        warn("[Calamity RU] "..tostring(err))
        api.stop()
        tick:Disconnect()
        if env.TranslateRU==api then env.TranslateRU=nil end
    end
end)
api.version="2.3"
return api
