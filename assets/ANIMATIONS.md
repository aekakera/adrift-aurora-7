# Анимации ADRIFT

[Все материалы](README.md) · [Маркеры и исходные интервалы](import/00_Contracts/ADRIFT_167_Animation_Catalog.json)

В последней колонке «вызов» означает найденную привязку в логике v0.4, «резерв» — данные присутствуют без отдельного запуска, прочерк — нет отдельного перенесённого клипа. Это статическая сверка. Наличие вызова не подтверждает качество проигрывания. Для корабля показаны кадры общей шкалы 30 FPS. FP — первое лицо, TP — вид со стороны.

## Экипаж · 82

| Клип FBX | Название | Секунды | Цикл | Кадры / пара | v0.4 |
| --- | --- | --- | --- | --- | --- |
| [Crew_Idle](import/01_Crew/Import_Animations/Crew_Idle.fbx) | Покой | 3.3 | да | — | [вызов](v04/baked/suitIdle.bin) |
| [Crew_Idle_Tired](import/01_Crew/Import_Animations/Crew_Idle_Tired.fbx) | Усталое дыхание | 3.667 | да | — | [вызов](v04/baked/suitIdle_Tired.bin) |
| [Crew_LookScan](import/01_Crew/Import_Animations/Crew_LookScan.fbx) | Осмотр по сторонам | 2.4 | — | — | — |
| [Crew_Pivot_L90](import/01_Crew/Import_Animations/Crew_Pivot_L90.fbx) | Поворот налево | 1.1 | — | — | — |
| [Crew_Pivot_R90](import/01_Crew/Import_Animations/Crew_Pivot_R90.fbx) | Поворот направо | 1.1 | — | — | — |
| [Crew_QuickTurn_180](import/01_Crew/Import_Animations/Crew_QuickTurn_180.fbx) | Смена направления 180° | 1.6 | — | — | — |
| [Crew_Walk](import/01_Crew/Import_Animations/Crew_Walk.fbx) | Шаг | 1.167 | да | — | [вызов](v04/baked/suitWalk.bin) |
| [Crew_Run](import/01_Crew/Import_Animations/Crew_Run.fbx) | Бег | 0.767 | да | — | [вызов](v04/baked/suitRun.bin) |
| [Crew_Backpedal](import/01_Crew/Import_Animations/Crew_Backpedal.fbx) | Ход назад | 1.233 | да | — | — |
| [Crew_Crouch_Creep](import/01_Crew/Import_Animations/Crew_Crouch_Creep.fbx) | Крадущийся шаг | 1.467 | да | — | [вызов](v04/baked/suitCrouch_Creep.bin) |
| [Crew_Limp](import/01_Crew/Import_Animations/Crew_Limp.fbx) | Хромота | 1.367 | да | — | [вызов](v04/baked/suitLimp.bin) |
| [Crew_Strafe_L](import/01_Crew/Import_Animations/Crew_Strafe_L.fbx) | Шаг влево | 1.3 | да | — | — |
| [Crew_Strafe_R](import/01_Crew/Import_Animations/Crew_Strafe_R.fbx) | Шаг вправо | 1.3 | да | — | — |
| [Crew_WalkStart](import/01_Crew/Import_Animations/Crew_WalkStart.fbx) | Начало шага | 0.967 | — | — | — |
| [Crew_WalkStop](import/01_Crew/Import_Animations/Crew_WalkStop.fbx) | Остановка | 0.933 | — | — | — |
| [Crew_Crouch_Enter](import/01_Crew/Import_Animations/Crew_Crouch_Enter.fbx) | Вход в приседание | 0.733 | — | — | — |
| [Crew_Crouch_Idle](import/01_Crew/Import_Animations/Crew_Crouch_Idle.fbx) | Покой в приседе | 2.6 | да | — | [вызов](v04/baked/suitCrouch_Idle.bin) |
| [Crew_Crouch_Exit](import/01_Crew/Import_Animations/Crew_Crouch_Exit.fbx) | Выход из приседа | 0.8 | — | — | — |
| [Crew_Ladder_Climb](import/01_Crew/Import_Animations/Crew_Ladder_Climb.fbx) | Подъём по лестнице | 1.6 | да | — | [вызов](v04/baked/suitLadder_Climb.bin) |
| [Crew_Threshold_Vault](import/01_Crew/Import_Animations/Crew_Threshold_Vault.fbx) | Перелезание через порог | 1.433 | — | — | — |
| [Crew_Crawl](import/01_Crew/Import_Animations/Crew_Crawl.fbx) | Ползание | 1.533 | да | — | — |
| [Crew_Jump_Takeoff](import/01_Crew/Import_Animations/Crew_Jump_Takeoff.fbx) | Отрыв от опоры | 0.667 | — | — | — |
| [Crew_Fall](import/01_Crew/Import_Animations/Crew_Fall.fbx) | Падение | 1.267 | да | — | [вызов](v04/baked/suitFall.bin) |
| [Crew_Land](import/01_Crew/Import_Animations/Crew_Land.fbx) | Приземление | 0.833 | — | — | — |
| [Crew_Hurt](import/01_Crew/Import_Animations/Crew_Hurt.fbx) | Реакция на урон | 0.933 | — | — | [резерв](v04/baked/suitHurt.bin) |
| [Crew_Down](import/01_Crew/Import_Animations/Crew_Down.fbx) | Потеря сознания | 1.533 | — | — | — |
| [Crew_Down_Breathe](import/01_Crew/Import_Animations/Crew_Down_Breathe.fbx) | Дыхание лёжа | 2.933 | да | — | [вызов](v04/baked/suitDown_Breathe.bin) |
| [Crew_GetUp](import/01_Crew/Import_Animations/Crew_GetUp.fbx) | Подъём с пола | 2.133 | — | — | — |
| [Crew_Death](import/01_Crew/Import_Animations/Crew_Death.fbx) | Падение при гибели | 1.2 | — | — | [вызов](v04/baked/suitDeath.bin) |
| [Crew_Sit_Down](import/01_Crew/Import_Animations/Crew_Sit_Down.fbx) | Сесть на сиденье | 1.233 | — | — | — |
| [Crew_Sit_Idle](import/01_Crew/Import_Animations/Crew_Sit_Idle.fbx) | Покой сидя | 2.733 | да | — | — |
| [Crew_Sit_Up](import/01_Crew/Import_Animations/Crew_Sit_Up.fbx) | Встать с сиденья | 1.133 | — | — | — |
| [Crew_Bunk_Rest](import/01_Crew/Import_Animations/Crew_Bunk_Rest.fbx) | Отдых на койке | 3.267 | да | — | — |
| [Crew_Cryo_Sleep](import/01_Crew/Import_Animations/Crew_Cryo_Sleep.fbx) | Криосон | 3.567 | да | — | — |
| [Crew_Cryo_Wake](import/01_Crew/Import_Animations/Crew_Cryo_Wake.fbx) | Криопробуждение | 2.333 | — | — | — |
| [Crew_Cryo_Exit](import/01_Crew/Import_Animations/Crew_Cryo_Exit.fbx) | Выход из капсулы | 1.9 | — | — | — |
| [Crew_Locker_Enter](import/01_Crew/Import_Animations/Crew_Locker_Enter.fbx) | Вход в укрытие | 1.1 | — | — | — |
| [Crew_Locker_Wait](import/01_Crew/Import_Animations/Crew_Locker_Wait.fbx) | Ожидание в укрытии | 2.733 | да | — | — |
| [Crew_Locker_Exit](import/01_Crew/Import_Animations/Crew_Locker_Exit.fbx) | Выход из укрытия | 1.033 | — | — | — |
| [Crew_Gesture_Stop](import/01_Crew/Import_Animations/Crew_Gesture_Stop.fbx) | Жест «стой» | 1.267 | — | — | — |
| [Crew_Gesture_Follow](import/01_Crew/Import_Animations/Crew_Gesture_Follow.fbx) | Жест «за мной» | 1.467 | — | — | — |
| [Crew_Gesture_Quiet](import/01_Crew/Import_Animations/Crew_Gesture_Quiet.fbx) | Жест «тише» | 1.267 | — | — | — |
| [Crew_Gesture_Point](import/01_Crew/Import_Animations/Crew_Gesture_Point.fbx) | Указание направления | 1.267 | — | — | — |
| [Crew_EVA_Equip](import/01_Crew/Import_Animations/Crew_EVA_Equip.fbx) | Подготовить комплект EVA | 1.467 | — | — | — |
| [Crew_EVA_ClipTether](import/01_Crew/Import_Animations/Crew_EVA_ClipTether.fbx) | Пристегнуть страховочный трос | 1.133 | — | — | — |
| [Crew_EVA_GrabRail](import/01_Crew/Import_Animations/Crew_EVA_GrabRail.fbx) | Взяться за поручень | 1.2 | — | — | — |
| [Crew_EVA_PushOff](import/01_Crew/Import_Animations/Crew_EVA_PushOff.fbx) | Оттолкнуться от поручня | 0.967 | — | — | — |
| [Crew_EVA_Drift](import/01_Crew/Import_Animations/Crew_EVA_Drift.fbx) | Дрейф в невесомости | 3.367 | да | — | [вызов](v04/baked/suitEVA_Drift.bin) |
| [Crew_EVA_Turn](import/01_Crew/Import_Animations/Crew_EVA_Turn.fbx) | Разворот в невесомости | 1.533 | — | — | — |
| [Crew_EVA_Brake](import/01_Crew/Import_Animations/Crew_EVA_Brake.fbx) | Торможение в невесомости | 1.233 | — | — | — |
| [Crew_EVA_Anchor](import/01_Crew/Import_Animations/Crew_EVA_Anchor.fbx) | Зафиксироваться у панели | 1.367 | — | — | — |
| [Crew_EVA_Tension](import/01_Crew/Import_Animations/Crew_EVA_Tension.fbx) | Натяжение страховки | 1.433 | — | — | — |
| [Crew_EVA_Airlock](import/01_Crew/Import_Animations/Crew_EVA_Airlock.fbx) | Возвращение в шлюз | 1.5 | — | — | — |
| [Crew_EVA_RestoreGravity](import/01_Crew/Import_Animations/Crew_EVA_RestoreGravity.fbx) | Восстановление опоры | 1.133 | — | — | — |
| [Crew_Pickup_Floor_R_TP](import/01_Crew/Import_Animations/Crew_Pickup_Floor_R_TP.fbx) | Pickup Floor R / правая | 1.667 | — | [предмет](import/02_Equipment/Animated_Props_FBX/Crew_Pickup_Floor_R_TP.fbx) | — |
| [Crew_Pickup_Table_R_TP](import/01_Crew/Import_Animations/Crew_Pickup_Table_R_TP.fbx) | Pickup Table R / правая | 1.367 | — | [предмет](import/02_Equipment/Animated_Props_FBX/Crew_Pickup_Table_R_TP.fbx) | — |
| [Crew_Pickup_Shelf_R_TP](import/01_Crew/Import_Animations/Crew_Pickup_Shelf_R_TP.fbx) | Pickup Shelf R / правая | 1.367 | — | [предмет](import/02_Equipment/Animated_Props_FBX/Crew_Pickup_Shelf_R_TP.fbx) | — |
| [Crew_Inspect_R_TP](import/01_Crew/Import_Animations/Crew_Inspect_R_TP.fbx) | Осмотр предмета / правая | 1.5 | — | [предмет](import/02_Equipment/Animated_Props_FBX/Crew_Inspect_R_TP.fbx) | — |
| [Crew_Pickup_Floor_L_TP](import/01_Crew/Import_Animations/Crew_Pickup_Floor_L_TP.fbx) | Pickup Floor L / левая | 1.667 | — | [предмет](import/02_Equipment/Animated_Props_FBX/Crew_Pickup_Floor_L_TP.fbx) | — |
| [Crew_Pickup_Table_L_TP](import/01_Crew/Import_Animations/Crew_Pickup_Table_L_TP.fbx) | Pickup Table L / левая | 1.367 | — | [предмет](import/02_Equipment/Animated_Props_FBX/Crew_Pickup_Table_L_TP.fbx) | — |
| [Crew_Pickup_Shelf_L_TP](import/01_Crew/Import_Animations/Crew_Pickup_Shelf_L_TP.fbx) | Pickup Shelf L / левая | 1.367 | — | [предмет](import/02_Equipment/Animated_Props_FBX/Crew_Pickup_Shelf_L_TP.fbx) | — |
| [Crew_Inspect_L_TP](import/01_Crew/Import_Animations/Crew_Inspect_L_TP.fbx) | Осмотр предмета / левая | 1.5 | — | [предмет](import/02_Equipment/Animated_Props_FBX/Crew_Inspect_L_TP.fbx) | — |
| [Crew_Stow_Belt_L_TP](import/01_Crew/Import_Animations/Crew_Stow_Belt_L_TP.fbx) | Убрать предмет Belt / левая | 1.233 | — | [предмет](import/02_Equipment/Animated_Props_FBX/Crew_Stow_Belt_L_TP.fbx) | — |
| [Crew_Unslot_Belt_L_TP](import/01_Crew/Import_Animations/Crew_Unslot_Belt_L_TP.fbx) | Unslot Belt L / левая | 1.233 | — | [предмет](import/02_Equipment/Animated_Props_FBX/Crew_Unslot_Belt_L_TP.fbx) | — |
| [Crew_Stow_Belt_C_TP](import/01_Crew/Import_Animations/Crew_Stow_Belt_C_TP.fbx) | Убрать предмет Belt C | 1.233 | — | [предмет](import/02_Equipment/Animated_Props_FBX/Crew_Stow_Belt_C_TP.fbx) | — |
| [Crew_Unslot_Belt_C_TP](import/01_Crew/Import_Animations/Crew_Unslot_Belt_C_TP.fbx) | Unslot Belt C | 1.233 | — | [предмет](import/02_Equipment/Animated_Props_FBX/Crew_Unslot_Belt_C_TP.fbx) | — |
| [Crew_Stow_Belt_R_TP](import/01_Crew/Import_Animations/Crew_Stow_Belt_R_TP.fbx) | Убрать предмет Belt / правая | 1.233 | — | [предмет](import/02_Equipment/Animated_Props_FBX/Crew_Stow_Belt_R_TP.fbx) | — |
| [Crew_Unslot_Belt_R_TP](import/01_Crew/Import_Animations/Crew_Unslot_Belt_R_TP.fbx) | Unslot Belt R / правая | 1.233 | — | [предмет](import/02_Equipment/Animated_Props_FBX/Crew_Unslot_Belt_R_TP.fbx) | — |
| [Crew_Stow_Back_TP](import/01_Crew/Import_Animations/Crew_Stow_Back_TP.fbx) | Убрать предмет со спины | 1.233 | — | [предмет](import/02_Equipment/Animated_Props_FBX/Crew_Stow_Back_TP.fbx) | — |
| [Crew_Unslot_Back_TP](import/01_Crew/Import_Animations/Crew_Unslot_Back_TP.fbx) | Unslot Back | 1.233 | — | [предмет](import/02_Equipment/Animated_Props_FBX/Crew_Unslot_Back_TP.fbx) | — |
| [Crew_Pass_R_TP](import/01_Crew/Import_Animations/Crew_Pass_R_TP.fbx) | Передать / правая | 1.2 | — | [предмет](import/02_Equipment/Animated_Props_FBX/Crew_Pass_R_TP.fbx) | — |
| [Crew_Receive_L_TP](import/01_Crew/Import_Animations/Crew_Receive_L_TP.fbx) | Принять / левая | 1.2 | — | [предмет](import/02_Equipment/Animated_Props_FBX/Crew_Receive_L_TP.fbx) | — |
| [Crew_SetDown_Table_R_TP](import/01_Crew/Import_Animations/Crew_SetDown_Table_R_TP.fbx) | Положить предмет на стол | 1.167 | — | [предмет](import/02_Equipment/Animated_Props_FBX/Crew_SetDown_Table_R_TP.fbx) | — |
| [Crew_Release_R_TP](import/01_Crew/Import_Animations/Crew_Release_R_TP.fbx) | Уронить предмет / правая | 0.433 | — | [предмет](import/02_Equipment/Animated_Props_FBX/Crew_Release_R_TP.fbx) | — |
| [Crew_Toss_Underhand_R_TP](import/01_Crew/Import_Animations/Crew_Toss_Underhand_R_TP.fbx) | Бросить предмет Underhand / правая | 0.767 | — | [предмет](import/02_Equipment/Animated_Props_FBX/Crew_Toss_Underhand_R_TP.fbx) | — |
| [Crew_Carry_Heavy_Loop_TP](import/01_Crew/Import_Animations/Crew_Carry_Heavy_Loop_TP.fbx) | Нести груз Heavy Loop | 0.8 | да | [предмет](import/02_Equipment/Animated_Props_FBX/Crew_Carry_Heavy_Loop_TP.fbx) | — |
| [Crew_Radar_Tune_TP](import/01_Crew/Import_Animations/Crew_Radar_Tune_TP.fbx) | Навигатор / Radar Tune | 1.633 | — | [предмет](import/02_Equipment/Animated_Props_FBX/Crew_Radar_Tune_TP.fbx) | [вызов](v04/baked/suitRadar_Tune_TP.bin) + предмет |
| [Crew_Wrench_Repair_TP](import/01_Crew/Import_Animations/Crew_Wrench_Repair_TP.fbx) | Инженер / Wrench Repair | 2.267 | — | [предмет](import/02_Equipment/Animated_Props_FBX/Crew_Wrench_Repair_TP.fbx) | [вызов](v04/baked/suitWrench_Repair_TP.bin) + предмет |
| [Crew_Medic_Case_TP](import/01_Crew/Import_Animations/Crew_Medic_Case_TP.fbx) | Медик / Medic Case | 2.167 | — | [предмет](import/02_Equipment/Animated_Props_FBX/Crew_Medic_Case_TP.fbx) | [вызов](v04/baked/suitMedic_Case_TP.bin) + предмет |
| [Crew_Botanist_Seed_Gesture_TP](import/01_Crew/Import_Animations/Crew_Botanist_Seed_Gesture_TP.fbx) | Ботаник / Botanist Seed Gesture | 1.833 | — | [предмет](import/02_Equipment/Animated_Props_FBX/Crew_Botanist_Seed_Gesture_TP.fbx) | [вызов](v04/baked/suitBotanist_Seed_Gesture_TP.bin) + предмет |
| [Crew_EVA_Clip_Check_TP](import/01_Crew/Import_Animations/Crew_EVA_Clip_Check_TP.fbx) | EVA / EVA Clip Check | 1.367 | — | [предмет](import/02_Equipment/Animated_Props_FBX/Crew_EVA_Clip_Check_TP.fbx) | [вызов](v04/baked/suitEVA_Clip_Check_TP.bin) + предмет |
| [Crew_Bio_Scan_TP](import/01_Crew/Import_Animations/Crew_Bio_Scan_TP.fbx) | Биолог / Bio Scan | 2.5 | — | [предмет](import/02_Equipment/Animated_Props_FBX/Crew_Bio_Scan_TP.fbx) | [вызов](v04/baked/suitBio_Scan_TP.bin) + предмет |

## AURORA-7 R5 · 31

| Клип FBX | Название | Секунды | Цикл | Кадры / пара | v0.4 |
| --- | --- | --- | --- | --- | --- |
| [Ship_Systems_Demo](import/03_Ship/Import_R5/AURORA7_Motion.fbx) | Системы корабля | 12 | да | 1–361 | — |
| [Ship_Dish_Track](import/03_Ship/Import_R5/AURORA7_Motion.fbx) | Антенна • поиск сигнала | 8 | да | 365–605 | — |
| [Ship_Solar_Deploy](import/03_Ship/Import_R5/AURORA7_Motion.fbx) | Панели • развернуть | 4 | — | 609–729 | — |
| [Ship_Solar_Retract](import/03_Ship/Import_R5/AURORA7_Motion.fbx) | Панели • сложить | 4 | — | 733–853 | — |
| [Ship_Radiator_Open](import/03_Ship/Import_R5/AURORA7_Motion.fbx) | Радиаторы • раскрыть | 3 | — | 857–947 | — |
| [Ship_Radiator_Cool](import/03_Ship/Import_R5/AURORA7_Motion.fbx) | Радиаторы • терморегуляция | 4 | да | 951–1071 | — |
| [Ship_Radiator_Close](import/03_Ship/Import_R5/AURORA7_Motion.fbx) | Радиаторы • закрыть | 3 | — | 1075–1165 | — |
| [Ship_Airlock_Exit](import/03_Ship/Import_R5/AURORA7_Motion.fbx) | Шлюз • выход | 8 | — | 1169–1409 | — |
| [Ship_Airlock_Entry](import/03_Ship/Import_R5/AURORA7_Motion.fbx) | Шлюз • возвращение | 8 | — | 1413–1653 | — |
| [Ship_Hatch_Inner](import/03_Ship/Import_R5/AURORA7_Motion.fbx) | Шлюз • внутренняя дверь | 3.4 | — | 1657–1759 | — |
| [Ship_Hatch_Outer](import/03_Ship/Import_R5/AURORA7_Motion.fbx) | Шлюз • наружная дверь | 3.4 | — | 1763–1865 | — |
| [Ship_Pressure_Equalize](import/03_Ship/Import_R5/AURORA7_Motion.fbx) | Шлюз • набор давления | 3 | — | 1869–1959 | — |
| [Ship_Lockdown](import/03_Ship/Import_R5/AURORA7_Motion.fbx) | Шлюз • аварийная блокировка | 2 | — | 1963–2023 | — |
| [Ship_Camera_Sweep](import/03_Ship/Import_R5/AURORA7_Motion.fbx) | Внешние камеры • обзор | 7 | да | 2027–2237 | — |
| [Ship_Beacons](import/03_Ship/Import_R5/AURORA7_Motion.fbx) | Мачты • маячки | 3 | да | 2241–2331 | — |
| [Ship_Drive_Charge](import/03_Ship/Import_R5/AURORA7_Motion.fbx) | Двигатели • заряд | 3 | — | 2335–2425 | — |
| [Ship_Drive_Ignition](import/03_Ship/Import_R5/AURORA7_Motion.fbx) | Двигатели • запуск | 2.4 | — | 2429–2501 | — |
| [Ship_Drive_Idle](import/03_Ship/Import_R5/AURORA7_Motion.fbx) | Двигатели • тяга | 4 | да | 2505–2625 | — |
| [Ship_Drive_Stop](import/03_Ship/Import_R5/AURORA7_Motion.fbx) | Двигатели • остановка | 3 | — | 2629–2719 | — |
| [Ship_Drive_Fault](import/03_Ship/Import_R5/AURORA7_Motion.fbx) | Двигатели • отказ левого | 2.6 | — | 2723–2801 | — |
| [Ship_Drive_Restart](import/03_Ship/Import_R5/AURORA7_Motion.fbx) | Двигатели • перезапуск | 3.4 | — | 2805–2907 | — |
| [Ship_Power_Loss](import/03_Ship/Import_R5/AURORA7_Motion.fbx) | Питание • отказ | 3 | — | 2911–3001 | — |
| [Ship_Power_Restore](import/03_Ship/Import_R5/AURORA7_Motion.fbx) | Питание • возврат | 3 | — | 3005–3095 | — |
| [Ship_Hull_Breach](import/03_Ship/Import_R5/AURORA7_Motion.fbx) | Обшивка • разгерметизация | 3 | — | 3099–3189 | — |
| [Ship_EVA_Repair](import/03_Ship/Import_R5/AURORA7_Motion.fbx) | Наружный ремонт • герметизация | 4 | — | 3193–3313 | — |
| [Ship_Aux_Fault](import/03_Ship/Import_R5/AURORA7_Motion.fbx) | Оборудование • заклинивание | 3.2 | — | 3317–3413 | — |
| [Ship_Aux_Restore](import/03_Ship/Import_R5/AURORA7_Motion.fbx) | Оборудование • восстановление | 3.5 | — | 3417–3522 | — |
| [Ship_Maneuver](import/03_Ship/Import_R5/AURORA7_Motion.fbx) | Маневровые двигатели | 3 | — | 3526–3616 | — |
| [Ship_Jump_Start](import/03_Ship/Import_R5/AURORA7_Motion.fbx) | Прыжок • вход | 3 | — | 3620–3710 | — |
| [Ship_Jump_End](import/03_Ship/Import_R5/AURORA7_Motion.fbx) | Прыжок • выход | 3 | — | 3714–3804 | — |
| [Ship_Menu_Drift](import/03_Ship/Import_R5/AURORA7_Motion.fbx) | Меню • постановочный дрейф | 12 | да | 3808–4168 | [вызов](v04/drift.json) |

## Ползун · 23

| Клип FBX | Название | Секунды | Цикл | Кадры / пара | v0.4 |
| --- | --- | --- | --- | --- | --- |
| [Crawler_Ambush](import/05_Entities/Crawler/Import_Animations/Crawler_Ambush.fbx) | — | 3.6 | да | — | — |
| [Crawler_Listen](import/05_Entities/Crawler/Import_Animations/Crawler_Listen.fbx) | — | 1.9 | — | — | [вызов](v04/baked/crawlerListen.bin) |
| [Crawler_Search](import/05_Entities/Crawler/Import_Animations/Crawler_Search.fbx) | — | 4.6 | да | — | — |
| [Crawler_Rise](import/05_Entities/Crawler/Import_Animations/Crawler_Rise.fbx) | — | 2.8 | — | — | — |
| [Crawler_Walk](import/05_Entities/Crawler/Import_Animations/Crawler_Walk.fbx) | — | 2.6 | — | — | [вызов](v04/baked/crawlerWalk.bin) |
| [Crawler_Sprint](import/05_Entities/Crawler/Import_Animations/Crawler_Sprint.fbx) | — | 2.6 | — | — | — |
| [Crawler_Brake](import/05_Entities/Crawler/Import_Animations/Crawler_Brake.fbx) | — | 1.1 | — | — | — |
| [Crawler_Turn](import/05_Entities/Crawler/Import_Animations/Crawler_Turn.fbx) | — | 4.4 | — | — | — |
| [Crawler_FloorToWall](import/05_Entities/Crawler/Import_Animations/Crawler_FloorToWall.fbx) | — | 4.2 | — | — | — |
| [Crawler_WallCling](import/05_Entities/Crawler/Import_Animations/Crawler_WallCling.fbx) | — | 2.6 | да | — | — |
| [Crawler_WallToCeiling](import/05_Entities/Crawler/Import_Animations/Crawler_WallToCeiling.fbx) | — | 4.2 | — | — | — |
| [Crawler_CeilingCling](import/05_Entities/Crawler/Import_Animations/Crawler_CeilingCling.fbx) | — | 3 | да | — | — |
| [Crawler_GrilleGrip](import/05_Entities/Crawler/Import_Animations/Crawler_GrilleGrip.fbx) | — | 2.767 | — | — | — |
| [Crawler_CeilingToWall](import/05_Entities/Crawler/Import_Animations/Crawler_CeilingToWall.fbx) | — | 4.2 | — | — | — |
| [Crawler_WallToFloor](import/05_Entities/Crawler/Import_Animations/Crawler_WallToFloor.fbx) | — | 4.2 | — | — | — |
| [Crawler_ShaftEnter](import/05_Entities/Crawler/Import_Animations/Crawler_ShaftEnter.fbx) | — | 6 | — | — | — |
| [Crawler_ShaftExit](import/05_Entities/Crawler/Import_Animations/Crawler_ShaftExit.fbx) | — | 6 | — | — | — |
| [Crawler_Descent](import/05_Entities/Crawler/Import_Animations/Crawler_Descent.fbx) | — | 3.267 | — | — | — |
| [Crawler_Windup](import/05_Entities/Crawler/Import_Animations/Crawler_Windup.fbx) | — | 1.433 | — | — | [вызов](v04/baked/crawlerWindup.bin) |
| [Crawler_Contact](import/05_Entities/Crawler/Import_Animations/Crawler_Contact.fbx) | — | 1.033 | — | — | [вызов](v04/baked/crawlerContact.bin) |
| [Crawler_Miss](import/05_Entities/Crawler/Import_Animations/Crawler_Miss.fbx) | — | 1.2 | — | — | — |
| [Crawler_Recover](import/05_Entities/Crawler/Import_Animations/Crawler_Recover.fbx) | — | 1.467 | — | — | [резерв](v04/baked/crawlerRecover.bin) |
| [Crawler_Retreat](import/05_Entities/Crawler/Import_Animations/Crawler_Retreat.fbx) | — | 2.4 | — | — | — |

## Нарост · 22

| Клип FBX | Название | Секунды | Цикл | Кадры / пара | v0.4 |
| --- | --- | --- | --- | --- | --- |
| [Bloom_Overview](import/05_Entities/Bloom/Import_Animations/Bloom_Overview.fbx) | — | 28 | да | — | — |
| [Bloom_Seed](import/05_Entities/Bloom/Import_Animations/Bloom_Seed.fbx) | — | 1.8 | — | — | — |
| [Bloom_Stage_01](import/05_Entities/Bloom/Import_Animations/Bloom_Stage_01.fbx) | — | 3.6 | да | — | — |
| [Bloom_Grow_01_02](import/05_Entities/Bloom/Import_Animations/Bloom_Grow_01_02.fbx) | — | 2.8 | — | — | — |
| [Bloom_Stage_02](import/05_Entities/Bloom/Import_Animations/Bloom_Stage_02.fbx) | — | 3.6 | да | — | — |
| [Bloom_Grow_02_03](import/05_Entities/Bloom/Import_Animations/Bloom_Grow_02_03.fbx) | — | 3 | — | — | — |
| [Bloom_Stage_03](import/05_Entities/Bloom/Import_Animations/Bloom_Stage_03.fbx) | — | 3.6 | да | — | — |
| [Bloom_Grow_03_04](import/05_Entities/Bloom/Import_Animations/Bloom_Grow_03_04.fbx) | — | 3.3 | — | — | — |
| [Bloom_Stage_04](import/05_Entities/Bloom/Import_Animations/Bloom_Stage_04.fbx) | — | 3.6 | да | — | — |
| [Bloom_Grow_04_05](import/05_Entities/Bloom/Import_Animations/Bloom_Grow_04_05.fbx) | — | 4.75 | — | — | — |
| [Bloom_Stage_05](import/05_Entities/Bloom/Import_Animations/Bloom_Stage_05.fbx) | — | 3.6 | да | — | — |
| [Bloom_Telegraph](import/05_Entities/Bloom/Import_Animations/Bloom_Telegraph.fbx) | — | 1.2 | — | — | — |
| [Bloom_Reach](import/05_Entities/Bloom/Import_Animations/Bloom_Reach.fbx) | — | 0.8 | — | — | — |
| [Bloom_Hold](import/05_Entities/Bloom/Import_Animations/Bloom_Hold.fbx) | — | 2.4 | да | — | — |
| [Bloom_Release](import/05_Entities/Bloom/Import_Animations/Bloom_Release.fbx) | — | 1.35 | — | — | — |
| [Bloom_Growth_Stop](import/05_Entities/Bloom/Import_Animations/Bloom_Growth_Stop.fbx) | — | 2.4 | — | — | — |
| [Bloom_Cleanse](import/05_Entities/Bloom/Import_Animations/Bloom_Cleanse.fbx) | — | 9.6 | — | — | — |
| [Bloom_Cleanse_05_04](import/05_Entities/Bloom/Import_Animations/Bloom_Cleanse_05_04.fbx) | — | 2.65 | — | — | — |
| [Bloom_Cleanse_04_03](import/05_Entities/Bloom/Import_Animations/Bloom_Cleanse_04_03.fbx) | — | 1.95 | — | — | — |
| [Bloom_Cleanse_03_02](import/05_Entities/Bloom/Import_Animations/Bloom_Cleanse_03_02.fbx) | — | 1.95 | — | — | — |
| [Bloom_Cleanse_02_01](import/05_Entities/Bloom/Import_Animations/Bloom_Cleanse_02_01.fbx) | — | 1.95 | — | — | — |
| [Bloom_Cleanse_01_00](import/05_Entities/Bloom/Import_Animations/Bloom_Cleanse_01_00.fbx) | — | 1.95 | — | — | — |

## Дрейфующий · 9

| Клип FBX | Название | Секунды | Цикл | Кадры / пара | v0.4 |
| --- | --- | --- | --- | --- | --- |
| [Drifter_01_Drift_Loop](import/05_Entities/Drifter/Import_Animations/Drifter_01_Drift_Loop.fbx) | — | 9.6 | да | — | [вызов](v04/baked/drifter01_Drift_Loop.bin) |
| [Drifter_02_Interest_Loop](import/05_Entities/Drifter/Import_Animations/Drifter_02_Interest_Loop.fbx) | — | 7.2 | да | — | [вызов](v04/baked/drifter02_Interest_Loop.bin) |
| [Drifter_03_Turn](import/05_Entities/Drifter/Import_Animations/Drifter_03_Turn.fbx) | — | 8 | — | — | — |
| [Drifter_04_Approach](import/05_Entities/Drifter/Import_Animations/Drifter_04_Approach.fbx) | — | 6.4 | — | — | — |
| [Drifter_05_Eclipse](import/05_Entities/Drifter/Import_Animations/Drifter_05_Eclipse.fbx) | — | 7.2 | — | — | — |
| [Drifter_06_Window](import/05_Entities/Drifter/Import_Animations/Drifter_06_Window.fbx) | — | 6.4 | — | — | — |
| [Drifter_07_Touch](import/05_Entities/Drifter/Import_Animations/Drifter_07_Touch.fbx) | — | 4.8 | — | — | — |
| [Drifter_08_DamageCue](import/05_Entities/Drifter/Import_Animations/Drifter_08_DamageCue.fbx) | — | 4 | — | — | — |
| [Drifter_09_Depart](import/05_Entities/Drifter/Import_Animations/Drifter_09_Depart.fbx) | — | 9.6 | — | — | — |
