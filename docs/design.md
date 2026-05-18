# 旅伴 (Travel Companion) - 设计文档

> 版本: 2.0 | 更新日期: 2026-05-18 | 技术栈: Flutter + Supabase

## 1. 系统架构

### 1.1 整体架构

采用 **Feature-First + Riverpod** 架构，按业务功能划分模块，使用 Riverpod 进行状态管理，GoRouter 处理导航，Supabase 作为后端。

```
┌──────────────────────────────────────────────────┐
│            Presentation (Flutter)                 │
│  feature/home  feature/plan  feature/itinerary   │
│  feature/traveling  feature/memory  feature/ai   │
│  (Widgets + StateNotifier/Provider + GoRoute)    │
├──────────────────────────────────────────────────┤
│              State (Riverpod)                     │
│  Providers, StateNotifiers, Future/Stream Provs  │
├──────────────────────────────────────────────────┤
│              Data (Repositories)                  │
│  TripRepository  ScenicRepository                │
│  ChatRepository  MemoryRepository                │
├──────────────────────────────────────────────────┤
│            Core (Infrastructure)                  │
│  SupabaseClient  Theme  Router  Models  Utils    │
├──────────────────────────────────────────────────┤
│              Supabase Backend                     │
│  Auth · Postgres · Storage · Edge Functions      │
└──────────────────────────────────────────────────┘
```

### 1.2 目录结构

```
lib/
├── main.dart                       # 入口、Supabase 初始化
├── app.dart                        # MaterialApp、GoRouter、根Shell
│
├── core/
│   ├── theme/                      # 主题系统（颜色、排版、间距、圆角）
│   │   └── theme.dart
│   ├── router/                     # 路由配置
│   │   └── app_router.dart
│   ├── supabase/                   # Supabase 客户端
│   │   └── supabase_client.dart
│   ├── widgets/                    # 通用组件
│   │   ├── tc_button.dart
│   │   ├── tc_card.dart
│   │   ├── tc_top_bar.dart
│   │   ├── tc_chip.dart
│   │   └── ai_companion_fab.dart
│   ├── utils/                      # 工具函数
│   │   ├── date_utils.dart
│   │   └── image_utils.dart
│   └── model/                      # 公共领域模型
│       ├── trip.dart
│       ├── trip_day.dart
│       ├── activity.dart
│       ├── task.dart
│       ├── memory.dart
│       ├── chat_message.dart
│       ├── scenic_spot.dart
│       └── user.dart
│
├── data/
│   ├── mock/                       # Mock 数据（开发期）
│   │   ├── mock_trips.dart
│   │   ├── mock_activities.dart
│   │   └── mock_chat.dart
│   └── repository/                 # 仓库层
│       ├── trip_repository.dart
│       ├── scenic_repository.dart
│       ├── chat_repository.dart
│       └── memory_repository.dart
│
└── feature/
    ├── home/                       # 首页（Hi Emma 仪表盘）
    │   ├── home_screen.dart
    │   └── widgets/
    │       ├── hero_trip_card.dart
    │       ├── countdown_card.dart
    │       ├── trip_phase_grid.dart
    │       └── today_tasks_list.dart
    │
    ├── plan/                       # 行程规划
    │   ├── plan_screen.dart
    │   └── widgets/
    │       ├── plan_form_card.dart
    │       └── inspiration_carousel.dart
    │
    ├── itinerary/                  # 行程详情/每日行程
    │   ├── itinerary_screen.dart
    │   ├── itinerary_overview_tab.dart
    │   ├── itinerary_daily_tab.dart
    │   ├── itinerary_map_tab.dart
    │   ├── itinerary_budget_tab.dart
    │   └── widgets/
    │       ├── day_sidebar.dart
    │       └── activity_timeline.dart
    │
    ├── traveling/                  # 旅行中
    │   ├── traveling_screen.dart
    │   └── widgets/
    │       ├── distance_card.dart
    │       ├── current_destination_card.dart
    │       └── tools_grid.dart
    │
    ├── memory/                     # 旅行回忆
    │   ├── memory_screen.dart
    │   └── widgets/
    │       ├── memory_cover_card.dart
    │       ├── memory_stats.dart
    │       └── footprint_map.dart
    │
    ├── ai_chat/                    # AI 旅伴
    │   ├── ai_chat_modal.dart
    │   └── widgets/
    │       ├── chat_bubble.dart
    │       └── recommendation_card.dart
    │
    ├── scenic_player/              # 景点讲解播放器
    │   └── scenic_player_screen.dart
    │
    └── profile/                    # 个人中心（保留）
        └── profile_screen.dart
```

---

## 2. UI 设计规范

### 2.1 色彩体系（薄荷绿主题）

| 角色 | 色值 | 用途 |
|------|------|------|
| Primary | `#10B981` (emerald-500) | 主按钮、强调、当前态 |
| Primary Dark | `#059669` (emerald-600) | 按下态 |
| Primary Light | `#D1FAE5` (emerald-100) | 浅色背景、徽章 |
| Primary Bg | `#ECFDF5` (emerald-50) | 卡片浅底 |
| Text Primary | `#111827` (gray-900) | 标题 |
| Text Secondary | `#6B7280` (gray-500) | 副标题 |
| Text Tertiary | `#9CA3AF` (gray-400) | 辅助提示 |
| Background | `#F9FAFB` (gray-50) | 页面底色 |
| Surface | `#FFFFFF` | 卡片背景 |
| Border | `#F3F4F6` (gray-100) | 分割线、边框 |
| Tag Blue | `#3B82F6` / `#EFF6FF` | 交通类型 |
| Tag Orange | `#F97316` / `#FFF7ED` | 美食类型 |
| Tag Purple | `#A855F7` / `#FAF5FF` | 住宿类型 |
| Error | `#EF4444` | 错误 |

### 2.2 排版

| 样式 | 字号 | 字重 | 用途 |
|------|------|------|------|
| Display | 24sp | w700 | 头部欢迎语 |
| H1 | 20sp | w700 | 卡片标题 |
| H2 | 18sp | w600 | 区域标题 |
| H3 | 16sp | w600 | 列表项标题 |
| Body | 14sp | w400 | 正文 |
| Caption | 12sp | w400 | 副标题、说明 |
| Tiny | 10sp | w500 | 标签、提示 |

字体: PingFang SC (中文) / SF Pro (英文)。

### 2.3 圆角与间距

- 卡片: 24dp（rounded-3xl）
- 中卡片: 16dp（rounded-2xl）
- 小元素: 12dp（rounded-xl）
- 标签: 8dp
- 胶囊按钮: pill (9999dp)
- 头像/圆点: 50%
- 页面边距: 20dp
- 卡片间距: 16dp
- 元素内边距: 8-20dp

### 2.4 阴影

- 卡片轻阴影: `0 1px 3px rgba(0,0,0,0.04)`
- 浮动按钮: `0 8px 24px rgba(16,185,129,0.30)` (主色发散)
- Modal阴影: `0 -4px 24px rgba(0,0,0,0.08)`

---

## 3. 数据库设计 (Supabase Postgres)

### 3.1 用户与认证

```sql
CREATE TABLE public.user_profiles (
    id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
    nickname TEXT NOT NULL DEFAULT 'Traveler',
    avatar_url TEXT,
    growth_value INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
```

### 3.2 行程核心

```sql
-- 行程
CREATE TABLE public.trips (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    title TEXT NOT NULL,                    -- 日本 · 东京之旅
    destination TEXT NOT NULL,              -- 东京, 日本
    cover_image_url TEXT,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    status TEXT NOT NULL DEFAULT 'planning'
        CHECK (status IN ('planning','traveling','completed','cancelled')),
    preferences TEXT[] DEFAULT '{}',        -- 文化探索, 美食, 拍照
    budget_min NUMERIC(10,2),
    budget_max NUMERIC(10,2),
    weather_temp INTEGER,                   -- 当前温度
    weather_icon TEXT,                      -- sunny/cloudy/rainy
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 行程天
CREATE TABLE public.trip_days (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    trip_id UUID NOT NULL REFERENCES public.trips(id) ON DELETE CASCADE,
    day_index SMALLINT NOT NULL,            -- 1, 2, 3...
    date DATE NOT NULL,
    title TEXT NOT NULL,                    -- 探索东京经典
    subtitle TEXT,                          -- 抵达东京，体验都市魅力
    cover_image_url TEXT,
    UNIQUE (trip_id, day_index)
);

-- 行程活动
CREATE TABLE public.trip_activities (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    trip_day_id UUID NOT NULL REFERENCES public.trip_days(id) ON DELETE CASCADE,
    sort_order SMALLINT NOT NULL DEFAULT 0,
    activity_type TEXT NOT NULL
        CHECK (activity_type IN ('transport','attraction','food','accommodation','custom')),
    start_time TIME,                        -- 09:00
    end_time TIME,                          -- 10:30
    title TEXT NOT NULL,                    -- 浅草寺
    location_lat DOUBLE PRECISION,
    location_lng DOUBLE PRECISION,
    cover_image_url TEXT,
    notes TEXT,
    status TEXT NOT NULL DEFAULT 'pending'
        CHECK (status IN ('pending','in_progress','completed','skipped'))
);

-- 行程任务（今日待办）
CREATE TABLE public.trip_tasks (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    trip_id UUID NOT NULL REFERENCES public.trips(id) ON DELETE CASCADE,
    title TEXT NOT NULL,                    -- 确认酒店入住信息
    icon_name TEXT NOT NULL,                -- clock/wallet/map
    icon_color TEXT NOT NULL,               -- emerald/blue/orange
    due_date TIMESTAMPTZ,
    completed BOOLEAN NOT NULL DEFAULT FALSE
);
```

### 3.3 景点讲解

```sql
CREATE TABLE public.scenic_spots (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT NOT NULL,                     -- 浅草寺
    name_en TEXT,                           -- Asakusa Temple
    description TEXT,
    cover_image_url TEXT,
    location_lat DOUBLE PRECISION,
    location_lng DOUBLE PRECISION,
    city TEXT,                              -- 东京
    audio_duration_seconds INTEGER
);

CREATE TABLE public.scenic_audio (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    scenic_id UUID NOT NULL REFERENCES public.scenic_spots(id) ON DELETE CASCADE,
    language TEXT NOT NULL DEFAULT 'zh-CN',  -- zh-CN/en-US/ja-JP
    audio_url TEXT NOT NULL,
    transcript TEXT,
    UNIQUE (scenic_id, language)
);
```

### 3.4 AI 聊天

```sql
CREATE TABLE public.chat_sessions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    trip_id UUID REFERENCES public.trips(id) ON DELETE SET NULL,
    title TEXT NOT NULL DEFAULT 'New Chat',
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE public.chat_messages (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    session_id UUID NOT NULL REFERENCES public.chat_sessions(id) ON DELETE CASCADE,
    role TEXT NOT NULL CHECK (role IN ('user','assistant','system')),
    content TEXT NOT NULL,
    metadata JSONB DEFAULT '{}',            -- 结构化卡片数据
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
```

### 3.5 回忆相册

```sql
CREATE TABLE public.memories (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    trip_id UUID NOT NULL REFERENCES public.trips(id) ON DELETE CASCADE,
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    photo_count INTEGER NOT NULL DEFAULT 0,
    location_count INTEGER NOT NULL DEFAULT 0,
    walking_distance_km NUMERIC(6,2) DEFAULT 0,
    summary TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE public.memory_photos (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    memory_id UUID NOT NULL REFERENCES public.memories(id) ON DELETE CASCADE,
    photo_url TEXT NOT NULL,
    thumbnail_url TEXT,
    location_lat DOUBLE PRECISION,
    location_lng DOUBLE PRECISION,
    taken_at TIMESTAMPTZ
);

CREATE TABLE public.memory_footprints (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    memory_id UUID NOT NULL REFERENCES public.memories(id) ON DELETE CASCADE,
    sort_order SMALLINT NOT NULL,
    location_name TEXT NOT NULL,
    location_lat DOUBLE PRECISION NOT NULL,
    location_lng DOUBLE PRECISION NOT NULL
);
```

### 3.6 RLS 策略示意

```sql
-- 用户只能访问自己的行程
ALTER TABLE public.trips ENABLE ROW LEVEL SECURITY;
CREATE POLICY "trips_owner" ON public.trips
    FOR ALL USING (auth.uid() = user_id);
```

---

## 4. Edge Functions

| 函数 | 路径 | 用途 |
|------|------|------|
| ai-chat | `/functions/v1/ai-chat` | 接收用户消息+上下文，调用LLM API（OpenAI/Claude/通义），SSE流式返回 |
| generate-itinerary | `/functions/v1/generate-itinerary` | 接收目的地+时间+偏好，调用LLM生成结构化行程 |
| weather | `/functions/v1/weather` | 代理天气API（和风天气） |
| upload-memory-photo | `/functions/v1/upload-memory-photo` | 处理照片上传+EXIF解析 |

---

## 5. Storage Buckets

| Bucket | 访问 | 用途 |
|--------|------|------|
| trip-covers | public | 行程封面图 |
| activity-photos | public | 活动配图 |
| scenic-images | public | 景点图片 |
| scenic-audio | signed URL | 讲解音频 |
| memory-photos | user-scoped | 用户旅行照片 |
| user-avatars | user-scoped | 头像 |

---

## 6. Riverpod Provider 设计

```dart
// 用户
final userProvider = StateNotifierProvider<UserNotifier, UserState>(...)

// 当前活跃行程
final activeTripProvider = FutureProvider<Trip?>((ref) async {...})

// 行程列表
final tripsProvider = FutureProvider.autoDispose<List<Trip>>((ref) async {...})

// 行程详情
final tripDetailProvider = FutureProvider.family<TripDetail, String>(...)

// 当前选中天
final selectedDayIndexProvider = StateProvider<int>((ref) => 0)

// 今日待办
final todayTasksProvider = FutureProvider<List<TripTask>>((ref) async {...})

// AI 聊天会话
final chatSessionProvider = StateNotifierProvider.autoDispose<ChatNotifier, ChatState>(...)

// 主题模式
final themeModeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.light)
```

---

## 7. 关键路由

```dart
GoRouter(routes: [
  ShellRoute(
    builder: ScaffoldWithNavBar,
    routes: [
      GoRoute('/'),               // 首页
      GoRoute('/plan'),            // 规划
      GoRoute('/itinerary'),       // 行程
      GoRoute('/memory'),          // 回忆
      GoRoute('/profile'),         // 我的
    ],
  ),
  GoRoute('/traveling'),           // 旅行中（全屏）
  GoRoute('/scenic-player/:id'),   // 景点讲解播放器
  GoRoute('/trip-detail/:id'),     // 行程详情（备用）
])
```

AI Chat 使用 `showModalBottomSheet` 而非路由。

---

## 8. 关键交互细节

- **Hero 卡片**: 渐变遮罩用 `LinearGradient`，文字阴影 `Shadow(blurRadius: 4, color: black54)`
- **倒计时**: 使用 `DateTime.now().difference(startDate).inDays`，每天午夜刷新
- **DAY 侧边栏**: `ListView.builder` + `AnimatedContainer` 切换激活态
- **时间轴**: 自定义绘制（CustomPaint）画虚线 + 圆点；或用 `Container(border)` + `BorderStyle.dashed` 模拟
- **AI Chat Modal**: `showModalBottomSheet(isScrollControlled: true, useSafeArea: true)`，初始高度85%
- **AI FAB**: `FloatingActionButton.extended` + 自定义图标
- **天气 Pill**: BackdropFilter blur 实现毛玻璃
