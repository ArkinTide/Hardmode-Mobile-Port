# Hardmode 1.2.2 移植版与 b25 模组版复核

本次核对以 Steam 实装 b25、手机项目和原生事件为准。涉及上限、演出和离场的冲突，以之后明确指定的行为为准。Windows GameMaker 回放使用手机工程编译的 Windows VM。下面列出可重复检查的结论和平台差异。

## 自然进关与额外 Boss

原先沙漠主控制器会把额外大匪当作提前出现的关底大匪，在 1-1 和 1-2 开局清除。现只清理误出的原生关底实例，并在每个新房间只抽取一次。高密度地图先找 32 像素空地，失败时改用完整碰撞框检查，仍保留至少 160 像素的玩家安全距离。Loop 3 开始，数量从 0 到 4 随机抽取，此后每两轮提高一次上限。抽到零只属于正常结果。

额外 Boss 禁区包括 0-0、王座 7-5、王冠密室和 HQ-5。至高守护者在场时，停止额外生成并清除支援单位。7-5 的 IDPD 警门独立计算，数量为 1 + 3 × Loop，距最近玩家 72 至 224 像素。

自然进关共 17 组，抽取 37 只，开局第 8 个逻辑时刻存活 37 只。只统计正常生成器创建并带有本次房间标记的实例。记录顺序为区域、子关、Loop。种子取自 Windows VM 测试参数。

| 区域 / 子关 / Loop | 帧率 | 种子 | 抽取 | 生成 | 存活 |
|---|---:|---:|---:|---:|---:|
| 1/1/3 | 30 | 42 | 3 | 3 | 3 |
| icecave/1/3 | 30 | 42 | 3 | 3 | 3 |
| 1/2/3 | 60 | 84 | 3 | 3 | 3 |
| caves/1/3 | 30 | 42 | 2 | 2 | 2 |
| junkyard/4/3 | 60 | 42 | 4 | 4 | 4 |
| HQ/1/3 | 60 | 42 | 4 | 4 | 4 |
| palace/2/3 | 30 | 73 | 0 | 0 | 0 |
| icecave/1/3 | 60 | 73 | 0 | 0 | 0 |
| city/1/4 | 60 | 84 | 2 | 2 | 2 |
| sewers/2/3 | 30 | 133 | 3 | 3 | 3 |
| cavesinv/2/3 | 60 | 42 | 1 | 1 | 1 |
| oasis/2/3 | 30 | 88 | 0 | 0 | 0 |
| jungle/1/3 | 60 | 42 | 4 | 4 | 4 |
| labs/1/3 | 30 | 710 | 3 | 3 | 3 |
| nightdesert/1/3 | 60 | 89 | 3 | 3 | 3 |
| ravenboss/3/3 | 30 | 52 | 1 | 1 | 1 |
| scorpionboss/2/3 | 30 | 105 | 1 | 1 | 1 |

## 普通生成池

检查了 23 个区域脚本的 area_pop_enemies 直接创建对象和 Loop 入口。下表归一化了 EnemyHorror 与 HostileHorror、绿洲毒蛙回调、宅邸 103 等名称。表中包括可破坏物和特殊事件入口。相同名单不能证明随机地图布局或每个条件分支都相同。无直接条目的区域仍可能由独立事件产生敌人。

| 区域 | 手机版编号 | 模组版脚本中的直接条目 | 复核结果 |
|---|---:|---|---|
| banditcamp | — | Barrel, Maggot | 无同名独立地图入口 |
| bigdog | — | Car, Pool3, Salamander, Sniper, SnowBot | 无同名独立地图入口 |
| caves | 216 | Cocoon, LaserCrystal, LightningCrystal, LightningCrystal, Pool4, Spider, SpiderPit_create, bigcrystal_create, bigcrystal_create, plasmacrystal_create | 对象与调用数一致 |
| cavesinv | 210 | InvLaserCrystal, InvSpider, LightningCrystal, Pool4, bigcrystal_create | 对象与调用数一致 |
| city | 215 | EliteGrunt, EliteInspector, EliteShielder, Grunt, Inspector, Pool5, Shielder, Sniper, SnowBot, SnowTank, Wolf, elitebandit_create | 对象与调用数一致 |
| elevator | 205 | Grunt, Necromancer, Pool6 | 对象与调用数一致 |
| end | 211 | 无直接条目 | 对象与调用数一致 |
| HQ | 206 | EliteGrunt, EliteInspector, EliteShielder, GoldSnowTank, Grunt, Inspector, Necromancer, PopoFreak, Shielder | 对象与调用数一致 |
| icecave | 201 | EliteSpider_create, LaserCrystal, LightningCrystal, Spider, Wolf, bigcrystal_create, elitebandit_create, plasmacrystal_create | 对象与调用数一致 |
| jungle | 209 | JungleAssassinHide, JungleBandit, JungleFly, Raven, choose, enemychicken_create | 对象与调用数一致 |
| junkyard | 217 | Barrel, Car, Jock, Pool3, Salamander, Salamander, Sniper, SnowBot | 对象与调用数一致 |
| labs | 214 | ExploFreak, Freak, Necromancer, Pool6, RhinoFreak | 对象与调用数一致 |
| mansion | 103 | FireBaller, GoldBarrel, Jock, Molefish_create, Molesarge_create, SuperFireBaller | 对象与调用数一致 |
| nightdesert | 219 | BigMaggot, GoldScorpion, JungleFly, Maggot, MaggotSpawn, Pool1, Scorpion, elitebanditsleep_create | 对象与调用数一致 |
| noyetihere | 200 | 无直接条目 | 对象与调用数一致 |
| oasis | 208 | BoneFish, BuffGator, Crab, Exploder, Gator, Rat, Ratking, SuperFrog, ToxicBarrel, Turtle, enemyfish_create | 对象与调用数一致 |
| palace | 213 | DogGuardian, ExploGuardian, Guardian, HostileHorror, Pool7 | 对象与调用数一致 |
| ravenboss | 202 | Car, Pool3, Raven, Salamander, Sniper, SnowBot | 对象与调用数一致 |
| scorpionboss | 203 | Pool1 | 对象与调用数一致 |
| sewers | 218 | BuffGator, FireBaller, Gator, Pool2, Rat, Ratking, SuperFireBaller, ToxicBarrel | 对象与调用数一致 |
| throne | 212 | 无直接条目 | 对象与调用数一致 |
| turtles | 204 | 无直接条目 | 对象与调用数一致 |
| venuz | 207 | 无直接条目 | 对象与调用数一致 |

banditcamp 和 bigdog 只在桌面有独立地图脚本。手机端走既有沙漠、废弃停车场和巨犬流程，没有添加这两张独立调试地图。jungle 的 choose 为动态分支，只核查了生成入口。手机端继续使用原有触控菜单和变异选择器，不包含 NTT 聊天调试和 GRILLSKILLS 独立界面。

## Loop 增援的带权条目

按原顺序保留重复条目，七组数组逐项一致。宫殿王冠守护者按后续要求取消数量上限，抽到候选后以 30% 几率保留。下水道鼠王与高频火焰施放者超过本关阈值时分别换成普通鼠和普通火焰怪。Loop 3 起鳄鱼随从按可用地块分散。

1. Scorpion, Scorpion, Bandit, Bandit, Maggot, JungleFly, JungleFly, MeleeBandit, Sniper
2. Ratking, Ratking, BuffGator, LaserCrystal, Rat, Exploder, Exploder, SuperFireBaller, SuperFrog
3. Sniper, Sniper, MeleeFake, MeleeFake, Salamander, SnowBot, Raven, BuffGator, Raven, SuperFrog
4. LaserCrystal, LaserCrystal, LaserCrystal, RhinoFreak, LightningCrystal, BuffGator, ExploFreak, Spider, Spider
5. SnowTank, SnowTank, DogGuardian, ExploGuardian, SnowBot, SnowBot, SnowBot, Wolf, Necromancer, Bandit, JungleBandit
6. Ratking, RhinoFreak, ExploFreak, Necromancer, RhinoFreak, LaserCrystal, BecomeTurret
7. ExploGuardian, DogGuardian, Sniper, DogGuardian, ExploGuardian, ExploFreak, JungleBandit, JungleBandit, CrownGuardian

## 额外 Boss 入口

对照 17 个入口的区域映射和返回数组。HQ 和 106 共用额外池，仅在 HQ-5 之前可抽取。冰封都市的额外大匪只用雪地版，冰封洞窟的额外池只有雪地大匪。

| 区域 | 手机编号 | 可选类型 |
|---|---:|---|
| 1 | 1 | bandit, junglebandit, snowbandit, bubble, hunter |
| nightdesert | 219 | bandit, junglebandit, bubble, hunter |
| scorpionboss | 203 | bandit, junglebandit, bubble, hunter |
| sewers | 218 | bubble, mom, crystal, turtle, rat |
| oasis | 208 | bubble, tech, turtle, gator |
| 3 | 3 | mom, bandit, bird |
| junkyard | 217 | mom, bandit, bird |
| ravenboss | 202 | mom, bandit, bird |
| caves | 216 | crystal, cursedcrystal, junglebandit, gator |
| cavesinv | 210 | crystal, cursedcrystal, junglebandit |
| city | 215 | hunter, snowbandit, tech, rogue, dog |
| icecave | 201 | snowbandit |
| jungle | 209 | junglebandit, bird, bandit, bubble, gator |
| labs | 214 | hunter, cursedcrystal, rogue |
| palace | 213 | bandit, junglebandit, hunter |
| HQ | 206 | rogue, tech, hunter |
| 106 | 106 | rogue, tech, hunter |

## 其余关键差异和证据

| 项目 | 移植结果 | 核对方式 |
|---|---|---|
| 大匪 | Loop 1 起 1-3 的三种外观各占三分之一。雪地大匪使用独立的八组帧。入场、蓄力、冲刺结束和额外版均只绘制一个本体。 | 128 次构造、额外版状态切换和绘制代码。逐像素核对 34 帧，两个安装包内的 8 组原图均与提供的文件一致。未做手机逐帧截图比对。 |
| 局长 | Loop 1 起 HQ-5 和替换首领共用战斗时钟，保留 HQ 专用入场和死亡出口。 | HQ-5 满血 13 个样本均为 20 个逻辑帧，替换局长半血 15 个样本均为 14 个逻辑帧。两组均含冲撞、瞬移和旋转。 |
| HQ 与黄金坦克 | 采用黄金坦克专属外观和蓝色攻击，屏蔽 IDPD 友伤，恢复原火箭运动。普通 IDPD 坦克按符合条件的格子抽取，HQ-3 关底组独立计算。 | b121skin、b121fight、progression118 和生成脚本 |
| 5-3 | 战车抵达后解除入场等待，清场后复查出口。 | 2020 个逻辑帧的回放中，战车被击败后在全程第 1200、1500 和 1800 帧均有出口 |
| 王座 | 保留红毯、战前平台及浮岛，不加越界拉回。移动端按 1.1.9 的离场路径。 | sync115throne、audit122gates 与离场脚本 |
| 血条 | 关底首领最大生命超过 1000 后移至上方，额外首领仍在头顶。局长蓝色，守护者绿色，金星和 Y.V. 黄色。 | audit122bars 的 1000、1001、额外和自定义实例，另核对调色分支 |
| 宫殿和密室 | 守护者石柱在屏幕外保留激活状态。至高守护者独占战场，禁 IDPD 支援。密室回程保留 Loop 和王座目标。 | audit122guard、sync113vault 与石柱脚本 |
| 洞窟 | 每轮增加 5 个百分点，随机上限按后续要求为 80%。携带诅咒武器另走强制路径。诅咒超级水晶保留诅咒身份、光效和子代。 | b25sync120、extra1115cursed、cursedaura119 |
| 废弃停车场 | 机枪怪之间保持至少 96 像素，拥挤时另找可站立地块。 | audit122spacing、sync113scrap119 |
| 绿洲 | 水雷爆炸发射十个带火球贴图、继承水雷阵营的弹体。毒蛙有独立生成概率，不以触水转换。 | WaterMineExplode、scrHMOasisPoisonSpawn1104 源码 |
| Hyper 系列 | Hyper Slugger 单独使用蓝色枪口、弹体和命中特效。Hyper Launcher 仅替换爆炸绘制。 | audit122hyper 检查碰撞、伤害和正常销毁 |
| 变异、存档与操作 | 保留额外终极变异取消项、原生移动、存档恢复和手机端设置。 | scrHMSync1103Ultra、savewalk119 系列 |
| IGOTGUNZ | 手机端独有。68 件武器、简中名称与短评、八件近战的正副手挥动、原蓄力条、闪电传播、金武器关闭后暂替及重开恢复。 | igotgunz121、b121swing、b121weapons、跨进程读档测试 |

Android 和 iOS 采用用户提供的 1.2.0 原生运行器和本次分别编译的游戏数据。Android 构建环境无法写入运行器扩展所需的用户目录，沿用已有运行器。安装包核验覆盖版本、签名或重签要求、资源和归档完整性。未在安卓或 iOS 实机上完成游玩，也没有设备帧率结论。
