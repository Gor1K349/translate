-- Calamity, place 86116326628319 v12. Offline, based on two UI captures.
if game.PlaceId ~= 86116326628319 then return warn("Calamity: wrong place") end
local env = getgenv()
local gui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
if env.TranslateRU then env.TranslateRU.stop() end
local api = {}
env.TranslateRU = api
local words = {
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
    ["1 fight in 3 starts well: you hit 20% harder and get half your cursed energy back. 1 in 5 starts badly: 10% softer."] = "В начале каждого третьего боя в среднем урон растёт на 20% и возвращается половина энергии. В одном бою из пяти урон падает на 10%.",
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
    ["ELECTRIC CE"] = "Электрическая энергия",
    ["Fists with cursed energy behind them build the Kamutoke's overcharge, and physical moves have a 3% chance to strike with lightning for 6 damage."] = "Усиленные энергией удары кулаком заряжают Камутокэ. Физические приёмы с шансом 3% вызывают молнию на 6 урона.",
    ["ROUGH CE"] = "Шероховатая энергия",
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
local function translate(s)
    local left,t,right=s:match("^(%s*)(.-)(%s*)$")
    local out=words[t] or words[t:upper()]
    if not out then
        local cost=t:match("^Costs (%d+) points?$")
        local links=t:match("^(%d+) links?$")
        if t:match("</font> just bought early access!$") then
            out=t:gsub(" just bought early access!$"," купил(а) ранний доступ!")
        elseif cost then out="Цена: "..cost.." очк."
        elseif links then out="Звенья: "..links
        elseif t:match("^CURSE %d+$") then out=t:gsub("CURSE","Уровень")
        elseif t:match("^LINEAGE <") then
            out=t:gsub("LINEAGE","Род"):gsub("STATS","Хар-ки"):gsub("CURSE POINTS","Очки проклятия"):gsub("VOWS","Обеты")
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

local function start()
    local live={}
    local function detach(o)
        local f=live[o]
        if not f then return end
        live[o]=nil
        f.link:Disconnect()
        if o[f.key]==f.output then o[f.key]=f.original end
    end
    local function watch(o)
        if live[o] or o:IsDescendantOf(panel) then return end
        local key
        if o:IsA("TextLabel") or o:IsA("TextButton") then key="Text"
        elseif o:IsA("TextBox") then key="PlaceholderText"
        else return end
        local f={key=key}
        live[o]=f
        local function refresh()
            if live[o]~=f then return end
            local raw=o[key]
            if raw==f.output then return end
            local result=translate(raw)
            f.original=raw
            f.output=result
            if raw~=result then o[key]=result end
        end
        f.link=o:GetPropertyChangedSignal(key):Connect(refresh)
        refresh()
    end
    local added=gui.DescendantAdded:Connect(watch)
    local removed=gui.DescendantRemoving:Connect(detach)
    for _,o in ipairs(gui:GetDescendants()) do watch(o) end
    return function()
        added:Disconnect()
        removed:Disconnect()
        for o in pairs(live) do detach(o) end
    end
end

local disable
local function toggle()
    if disable then
        disable()
        disable = nil
    else
        disable = start()
    end
    button.Text = disable and "Перевод   •   ВКЛ" or "Перевод   •   ВЫКЛ"
    button.TextColor3 = disable and Color3.fromRGB(108,242,189) or Color3.fromRGB(255,157,150)
    border.Color = button.TextColor3
end
local click = button.Activated:Connect(toggle)
function api.stop()
    if env.TranslateRU ~= api then return end
    click:Disconnect()
    if disable then disable() end
    panel:Destroy()
    env.TranslateRU = nil
end
toggle()
panel.Parent = gui
return api
