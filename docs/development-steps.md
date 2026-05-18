# 旅伴 - 开发步骤文档

> 版本: 2.0 | 更新日期: 2026-05-18 | 技术栈: Flutter + Supabase

## 1. 模块解耦分析

### 1.1 模块依赖关系图

```
                          ┌──────────┐
                          │ main.dart │
                          └─────┬────┘
                                │
                          ┌─────┴────┐
                          │ app.dart │
                          └─────┬────┘
                                │
            ┌───────────────────┼───────────────────┐
            │                   │                   │
       ┌────┴────┐        ┌────┴────┐         ┌───┴────┐
       │  Theme  │        │ Router  │         │ Shell  │
       └─────────┘        └─────────┘         │  Nav   │
                                              └───┬────┘
                                                  │
        ┌────────┬────────┬────────┬─────────────┼─────────────┐
        ▼        ▼        ▼        ▼             ▼             ▼
     home     plan   itinerary  memory       profile      [全局FAB]
        │        │        │        │                          │
        └────────┴────┬───┴────────┘                           │
                      │                                        │
                      ▼                                        ▼
              ┌──────────────┐                          ┌────────────┐
              │ TripRepo     │                          │ ChatRepo   │
              │ ScenicRepo   │                          │ AI Modal   │
              │ MemoryRepo   │                          └────────────┘
              └──────┬───────┘
                     │
              ┌──────┴───────┐
              │  Supabase    │
              │  Mock Data   │
              └──────────────┘
```

### 1.2 可独立开发的模块（无业务前置依赖）

以下模块**任何时候都可以并行开发**，因为它们不依赖其他业务模块：

| 模块 | 说明 |
|------|------|
| `core/theme` | 颜色、排版、间距、圆角、阴影 |
| `core/widgets` | 通用UI组件（TcButton, TcCard, TcChip, TcTopBar...） |
| `core/utils` | 日期、图片等工具函数 |
| `core/model` | 纯Dart数据类（无副作用） |
| `data/mock` | Mock数据（开发期使用） |

### 1.3 基础设施（其他模块的前置）

| 模块 | 被依赖方 | 说明 |
|------|----------|------|
| `core/supabase` | 所有repository | Supabase客户端单例 |
| `core/router` | 所有feature | GoRouter路由配置 |
| `data/repository/*` | 所有feature | 数据访问入口 |

### 1.4 各 feature 模块的依赖

| feature | 依赖 | 说明 |
|---------|------|------|
| `feature/home` | TripRepo, MemoryRepo | 展示当前行程+待办 |
| `feature/plan` | TripRepo, EdgeFn(generate-itinerary) | 表单+生成行程 |
| `feature/itinerary` | TripRepo | 显示行程详情 |
| `feature/traveling` | TripRepo, GPS定位 | 实时位置+今日活动 |
| `feature/memory` | MemoryRepo | 历史行程相册 |
| `feature/scenic_player` | ScenicRepo, audioplayers包 | 音频播放 |
| `feature/ai_chat` | ChatRepo, EdgeFn(ai-chat) | 弹窗聊天 |
| `feature/profile` | UserRepo | 个人中心 |

### 1.5 强耦合链路（必须按序）

**链路1: AI 行程生成全链路**
```
Edge Function deployment → ChatRepo/TripRepo → feature/plan → feature/itinerary
```
说明：AI生成行程的接口必须先部署，才能在App中调用并展示生成结果。

**链路2: 景点讲解播放全链路**
```
Storage 上传音频 → ScenicRepo → audioplayers 集成 → feature/scenic_player
```

**链路3: 旅行中实时定位**
```
GPS 权限 + geolocator包 → feature/traveling 距离计算 → 导航集成
```

---

## 2. 开发阶段

> 当前项目状态：基础脚手架已搭建（main.dart/app.dart/theme.dart/Supabase初始化已就绪），需要按照新方向**大幅度重构**

### Phase R0: 重构准备（0.5周）

**目标**: 清理旧代码，确认保留与替换范围

**任务**:
1. 升级 pubspec.yaml 加入新依赖：`audioplayers`, `geolocator`, `flutter_map`/`google_maps_flutter`, `image_picker`, `cached_network_image`, `flutter_animate`
2. 删除/归档不再需要的旧 feature（member、coupon、wallet、message、feedback、route、scenic_detail）
3. 备份现有 home/explore 实现以供参考

**前置**: 无

**可并行**: 否（项目级清理）

---

### Phase R1: Design System 升级（0.5周）

**目标**: 建立配套图片设计稿的色彩与组件体系

**任务**:
1. `core/theme/theme.dart` 更新主色为 `#10B981` (emerald-500) 系列
2. 新增标签色（蓝/橙/紫）、阴影预设
3. 新增字号 Display/H1/H2/H3/Body/Caption/Tiny
4. 新增 `core/widgets/`:
   - TcCard：圆角24/16/12dp三档
   - TcChip：标签胶囊
   - TcTopBar：返回箭头+标题+右图标
   - TcSectionHeader：标题+查看全部
   - AiCompanionFab：浮动AI按钮

**前置**: Phase R0

**可并行**: 与 Phase R2 部分任务可并行

---

### Phase R2: 数据层 + 路由（0.5周）

**目标**: 数据模型、Mock数据、Riverpod providers、路由就绪

**任务**:
1. `core/model/`：Trip, TripDay, Activity, Task, Memory, ChatMessage, ScenicSpot
2. `data/mock/mock_trips.dart`：东京之旅完整模拟数据
3. `data/repository/`：TripRepo, ChatRepo, MemoryRepo, ScenicRepo
4. `core/router/app_router.dart`：5 Tab Shell + 子路由
5. `app.dart` 重构：使用新Shell + 5底部Tab（首页/规划/行程/回忆/我的）

**前置**: Phase R1

**可并行**: 模型/Mock/Repo三任务可三人并行

---

### Phase R3: 首页 (Home) 重构（1周）

**目标**: 像素级实现 Hi Emma 仪表盘

**任务**:
1. `feature/home/home_screen.dart` 重写
2. 子组件：
   - HeroTripCard：东京背景图 + 天气Pill + 标题
   - CountdownCard：10天 + 行李箱图标
   - TripPhaseGrid：规划中/旅行中/回忆三宫格
   - TodayTasksList：3条待办
3. AI 旅伴 FAB 在首页接入

**前置**: Phase R1+R2

**可并行**: 与 Phase R4 完全独立

---

### Phase R4: 规划页 (Plan)（1周）

**目标**: 行程规划表单页

**任务**:
1. `feature/plan/plan_screen.dart`
2. 子组件：
   - AI提示横幅
   - PlanFormCard：4字段（目的地/时间/偏好/预算），左侧时间轴样式
   - 生成按钮（薄荷绿带阴影）
   - InspirationCarousel：横向滚动卡片
3. （Mock）生成按钮点击模拟生成行程，跳转至 itinerary

**前置**: Phase R1+R2

**可并行**: 与 R3 / R5 / R6 / R7 并行

---

### Phase R5: 行程详情 (Itinerary)（1周）

**目标**: DAY 侧边栏 + 每日时间轴

**任务**:
1. `feature/itinerary/itinerary_screen.dart` 总框架（顶栏+Tab）
2. 4个Tab：总览/每日行程/地图/预算（先实现"每日行程"）
3. 子组件：
   - DaySidebar：垂直 DAY 1-5 卡片
   - DailyHeader：封面图+标题+副标题
   - ActivityTimeline：虚线左轴 + 圆点 + 时间 + 标题 + 标签
   - AddActivityButton：虚线边框按钮

**前置**: Phase R1+R2

**可并行**: 与 R3/R4/R6/R7 并行

---

### Phase R6: 旅行中 (Traveling)（1周）

**目标**: 实时旅行中页面

**任务**:
1. `feature/traveling/traveling_screen.dart`
2. 子组件：
   - DistanceCard：距离下个目的地+开始按钮
   - CurrentDestinationCard：浅草寺 + 时间 + 缩略图
   - ToolsGrid：4宫格图标按钮
   - TodayProgress：今日行程时间轴（已完成/进行中/待进行）
   - AI 旅伴胶囊横幅
3. 接入 geolocator 计算距离（先用Mock）

**前置**: Phase R1+R2

**可并行**: 与 R3/R4/R5/R7 并行

---

### Phase R7: 景点讲解播放器（0.5周）

**目标**: 浅草寺音频讲解

**任务**:
1. `feature/scenic_player/scenic_player_screen.dart`
2. 子组件：
   - 头图 + 标题 + 中英文名
   - 介绍展开/收起
   - 进度条 + 时间显示
   - 播放控制（后退15s/播放暂停/前进15s）
3. 接入 audioplayers 包（用Mock音频URL或本地资源）

**前置**: Phase R1

**可并行**: 与 R3-R6 并行

---

### Phase R8: AI 旅伴弹窗（1周）

**目标**: 底部上滑聊天弹窗

**任务**:
1. `feature/ai_chat/ai_chat_modal.dart`：使用 `showModalBottomSheet`
2. 子组件：
   - ChatBubble (user/assistant 两种样式)
   - RecommendationCard：餐厅推荐卡片
   - ChatInputBar：输入框 + 发送按钮
3. AI回复用Mock数据流式输出
4. （后期）部署 Edge Function `ai-chat` 接入真实LLM

**前置**: Phase R1+R2

**可并行**: 与 R3-R7 并行

---

### Phase R9: 旅行回忆页（0.5周）

**目标**: 历史行程相册+足迹地图

**任务**:
1. `feature/memory/memory_screen.dart`
2. 子组件：
   - MemoryCoverCard：行程封面+日期标签
   - MemoryStats：48照片/12地点/5.2km
   - MemoryAlbum：4个缩略图（最后一个+36）
   - FootprintMap：地图+虚线路径

**前置**: Phase R1+R2

**可并行**: 与 R3-R8 并行

---

### Phase R10: 我的 (Profile) 简化（0.5周）

**目标**: 简化的个人中心

**任务**:
1. 重构 `feature/profile/profile_screen.dart`
2. 头像 + 昵称 + 成长值
3. 我的行程 / 收藏 / 设置 / 关于
4. 移除老的会员/钱包/优惠券复杂入口

**前置**: Phase R1+R2

**可并行**: 与 R3-R9 并行

---

### Phase R11: 集成测试 + 优化（1周）

**目标**: 端到端跑通+视觉走查

**任务**:
1. 各页面间跳转测试
2. AI Chat Modal在各页面唤起测试
3. 视觉走查（与设计稿对比）
4. `flutter analyze` 0警告
5. iOS+Android双端验证
6. 性能 Profile（启动时间、滚动流畅度）

**前置**: 全部

---

### Phase R12: 后端接入 (Supabase)（2周）

**目标**: 用真实数据替换Mock

**任务**:
1. Supabase建表 + RLS
2. 部署 Edge Functions（ai-chat, generate-itinerary）
3. Mock Repo 替换为 Supabase Repo
4. 用户认证流程
5. Storage 接入（行程封面、回忆照片）

**前置**: 全部前端完成

---

## 3. 关键时间表

| 周 | Phase | 内容 |
|----|-------|------|
| W1 | R0 + R1 | 重构准备 + Design System |
| W1.5 | R2 | 数据层+路由 |
| W2-3 | R3, R4, R5 (并行) | Home + Plan + Itinerary |
| W3-4 | R6, R7, R8 (并行) | Traveling + Player + AI Chat |
| W4 | R9, R10 (并行) | Memory + Profile |
| W5 | R11 | 集成测试 |
| W6-7 | R12 | Supabase后端接入 |

总计约 **6-7 周** 完成首版（不含线上发布准备）。

---

## 4. 并行开发清单

如果有 N 个开发者并行工作，可分配如下：

| 开发者 | 负责模块 |
|--------|---------|
| Dev A | core/theme + core/widgets + core/router + Profile |
| Dev B | feature/home + feature/plan |
| Dev C | feature/itinerary + feature/memory |
| Dev D | feature/traveling + feature/scenic_player |
| Dev E | feature/ai_chat + Edge Functions |

第一周所有人共同建立 core 基础，第二周开始按模块分头并行。

---

## 5. 当前项目状态对照

| 旧实现 | 新方向 | 处理 |
|--------|--------|------|
| feature/home | feature/home (新版) | 重写 |
| feature/explore | 删除（合并入 itinerary 各处） | 归档/删除 |
| feature/trip | feature/itinerary | 重命名+重写 |
| feature/route | 合并入 itinerary | 删除 |
| feature/scenic_detail | feature/scenic_player | 简化合并 |
| feature/player | feature/scenic_player | 合并 |
| feature/member/* | feature/profile (简化) | 大幅简化 |
| feature/coupon/wallet/message/feedback | 删除 | 归档/删除 |
| feature/settings | feature/profile 子页 | 简化 |
| 新增 | feature/plan, feature/itinerary, feature/traveling, feature/memory, feature/ai_chat | 新建 |
