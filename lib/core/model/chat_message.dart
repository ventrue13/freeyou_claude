/// 聊天消息发送方
enum ChatSender { user, ai }

/// AI 推荐卡片（在 AI 回复中嵌入）
class ChatRecommendation {
  final String name;
  final String tags;            // "¥¥¥ · 寿司 · 步行 5 分钟"
  final String imageUrl;

  const ChatRecommendation({
    required this.name,
    required this.tags,
    required this.imageUrl,
  });
}

/// 单条聊天消息
class ChatMessage {
  final String id;
  final ChatSender sender;
  final String text;
  final String? leadingText;    // AI回复中放在卡片上方的文字
  final List<ChatRecommendation> recommendations;
  final DateTime createdAt;

  const ChatMessage({
    required this.id,
    required this.sender,
    required this.text,
    this.leadingText,
    this.recommendations = const [],
    required this.createdAt,
  });
}
