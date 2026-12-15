# Библиотека моделей и анимаций ADRIFT

[Проект](../README.md) · [167 анимаций](ANIMATIONS.md) · [98 предметов](ITEMS.md) · [Инструкция исходного комплекта](import/START_HERE_RU.md) · [Что моделировать дальше](../docs/models.md)

Здесь находятся исходные сцены, обменные форматы и данные локального прототипа. Для редактирования берите Blender из `import`. Для проверки одного движения выберите риг и клип той же группы. Файлы хранятся непосредственно в Git. Можно скачать весь проект через **Code → Download ZIP** или отдельный файл через **Download raw file**.

> **Версия корпуса.** В 3D имеется корабль R5 с продольной компоновкой и интерьер 06. Новый огромный ковчег пока представлен [концептами](../art/ark/1-Hull.png) и [планом R01](../plan/A7-00.png). Воссоздавать старую геометрию в новом проекте целиком не требуется.

## Что открыть

| Раздел | Редактирование и просмотр | Импорт и данные |
|---|---|---|
| Шесть профессий | [Общая сцена костюмов](import/01_Crew/Source/ADRIFT_R11_Six_Roles.blend) · [GLB](import/01_Crew/Model_Alternatives_GLB) | [Шесть FBX](import/01_Crew/Import_Models) · [атласы, номера и здоровье](import/01_Crew/Textures) |
| Движение экипажа | [Сцена анимаций](import/01_Crew/Source/ADRIFT_Aurora7_Animation.blend) · [банк GLB](import/01_Crew/Source/Aurora7_Animation82_Navigator.glb) | [82 клипа](import/01_Crew/Import_Animations) · [общий банк 30 FPS](import/01_Crew/Source/Aurora7_Animation_Bank_30fps.fbx) |
| Оборудование | [Детали и действия Blender](import/02_Equipment/Source) · [варианты GLB](import/02_Equipment/Prop_Alternatives_GLB) | [28 сцен FBX](import/02_Equipment/Animated_Props_FBX) · [метки смены владельца](import/02_Equipment/Prop_Events_and_Ownership.json) |
| Корабль R5 | [Blender](import/03_Ship/Source/AURORA7_R5.blend) · [основной FBX](import/03_Ship/Import_R5/AURORA7.fbx) | [LOD, коллизии и атлас](import/03_Ship/Import_R5) · [таймлайн](import/03_Ship/Contracts/Ship_Clips.csv) · [ключи](import/03_Ship/Contracts/Ship_31_Local_Transform_Tracks.json) |
| Интерьер 06 | [Blender](import/04_Interior/Source/ADRIFT_06_Aurora7_Detail.blend) · [палубы, шахты и модули](import/04_Interior/FBX) | [Дополнительная сцена](import/04_Interior/Optional_Standalone) · [сокеты и планировка](import/04_Interior/Tables) · [текстуры](import/04_Interior/Textures) |
| Ползун | [Blender](import/05_Entities/Crawler/Source) · [GLB](import/05_Entities/Crawler/Model_Alternative_GLB/ADRIFT_Crawler.glb) | [Риг](import/05_Entities/Crawler/Import_Rig/Crawler_Rest.fbx) · [23 клипа](import/05_Entities/Crawler/Import_Animations) · [опоры](import/05_Entities/Crawler/Fixtures) |
| Нарост / Bloom | [Blender и общий банк](import/05_Entities/Bloom/Source) · [GLB](import/05_Entities/Bloom/Model_Alternative_GLB/Bloom.glb) | [Риг](import/05_Entities/Bloom/Import_Rig/ADRIFT_Bloom_Rig.fbx) · [22 клипа](import/05_Entities/Bloom/Import_Animations) |
| Дрейфующий | [Blender](import/05_Entities/Drifter/Source) · [GLB](import/05_Entities/Drifter/Model_Alternative_GLB/ADRIFT_Drifter.glb) | [Риг](import/05_Entities/Drifter/Import_Rig/ADRIFT_Drifter_Rig.fbx) · [9 клипов](import/05_Entities/Drifter/Import_Animations) |
| Контактные объекты | [Сцена](import/06_Interaction_Fixtures/Source/ADRIFT_Context_Fixtures.blend) · [GLB](import/06_Interaction_Fixtures/Animated_Alternatives_GLB) | [Капсула, лестница, койка, кресло, шкаф, порог, трос и поручень](import/06_Interaction_Fixtures/Import_FBX) · [точки контакта](import/06_Interaction_Fixtures/Fixture_Contact_Map.json) |
| Предметы | [Галерея](ITEMS.md) · [98 FBX](import/07_Item_Gallery/Models) | [Атласы](import/07_Item_Gallery/Textures) · [размеры, треугольники и хеши](import/07_Item_Gallery/Gallery_Catalog.json) |

## Пример проверки инженера

1. Открыть [костюм](import/01_Crew/Import_Models/ADRIFT_R11_engineer.fbx) с общим 16-костным скелетом. Сохранить соответствие костей и масштаб оборудования.
2. Совместить [клип экипажа](import/01_Crew/Import_Animations/Crew_Wrench_Repair_TP.fbx) и [клип предмета](import/02_Equipment/Animated_Props_FBX/Crew_Wrench_Repair_TP.fbx) на одной временной шкале. Найти `Crew_Wrench_Repair_TP` в [таблице событий](import/00_Contracts/ADRIFT_167_Animation_Catalog.json).
3. Просмотреть в профиль на скорости 0,25×. Сверить моменты съёма с пояса, удержания и возврата. Исключить вторую копию на бедре и скачок кисти. [Общие критерии](../docs/art.md).

Для корабля 31 клип хранится в одном [FBX движения](import/03_Ship/Import_R5/AURORA7_Motion.fbx). Брать интервалы по каталогу. Отдельный [Crew_Crawl RC3](import/01_Crew/Import_Animations/Crew_Crawl.fbx) экспортирован в 60 FPS. Сцены реквизита и оснастки не прибавляются к 167 каноническим действиям. Единицы моделей различаются, перед массовым импортом провести примерку.

## Какие данные использует прототип

- [v04/Aurora7_04](v04/Aurora7_04) — 490 сегментов Mesh и 26 атласов PNG для локального пути `rbxasset://Aurora7_04/`. При работе с существующим локальным местом нужна копия этой папки в `content` установленной версии Studio. В новом проекте переносить исходники из `import` с привязкой ресурсов владельца.
- [v04/baked](v04/baked) — буферы геометрии, палитры и матрицы. [pieces.json](v04/pieces.json) связывает сегменты с костями. [drift.json](v04/drift.json) хранит движение в меню. В наборе 19 клипов экипажа, 5 Ползуна, 2 Дрейфующего и 1 корабля. Шесть дополнительных дорожек синхронизируют реквизит. Для `Crew_Hurt` и `Crawler_Recover` отдельного запуска в v0.4 не найдено. Нарост визуализируется по стадиям с программной пульсацией.
- [Графические модули](v04/src) — снимок четырёх модулей Luau для воспроизведения привязок, сборки сегментов, процедурных объектов, персонажа и интерьера. Зависимы от среды прототипа, `Sim`, серверной логики и пакета `ReplicatedStorage.Art`. Полного игрового места здесь нет.
- [preview-v11](preview-v11) — ранние демонстрационные [шесть костюмов](preview-v11/models/v2), [четыре модели мира](preview-v11/world), [четыре тестовых варианта](preview-v11/labs) и [два банка движения с профилями первого лица](preview-v11/motion). Для сравнения и поиска расхождений. Совпадающие имена клипов в этом архиве не увеличивают число канонических ID.

## Проверка и обновление

Исходный экспорт из 547 файлов перенесён с сохранением путей и контрольных сумм. [Исходная ведомость](import/SHA256SUMS.txt) охватывает все файлы пакета кроме самой ведомости. [Общая ведомость](inventory.sha256) дополнительно включает материалы v0.4 и демонстрации. Оригинальные отчёты QA внутри `import` отражают состояние при экспорте.

Из корня выполните `node tools/assets.mjs` и `node tools/check.mjs`. Первая команда сверяет форматы, суммы, ссылки на клипы, предметы, риги и буферы. Для намеренного обновления индексов после проверки состава используйте `node tools/assets.mjs --write`. Сохраняйте исходный пакет неизменным, новые ревизии размещайте отдельно. При замене версии пересмотрите соответствия анимаций в скрипте. Выдача Roblox AssetId и проверка физики в Studio требуют отдельного шага.
