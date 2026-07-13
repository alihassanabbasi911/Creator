/// Script generation model
class Script {
  final String id;
  final String content;
  final String tone;
  final String length;
  final String audience;
  final DateTime createdAt;

  const Script({
    required this.id,
    required this.content,
    required this.tone,
    required this.length,
    required this.audience,
    required this.createdAt,
  });
}

/// Dummy generated script output
const String dummyScriptContent = '''Hey there! Welcome to today's video where we're going to explore the top 5 productivity hacks that actually work.

Number one: The Two-Minute Rule. If a task takes less than two minutes, do it right now.

Number two: Time Blocking. Assign specific time slots for specific tasks throughout your day.

Number three: The Pomodoro Technique. Work for 25 minutes, then take a 5-minute break.

Number four: Digital Detox. Set aside one hour each day completely free from screens.

Number five: Morning Routine. Start your day with exercise, meditation, and a healthy breakfast.

Which hack are you going to try first? Let me know in the comments!''';

/// Caption generation model
class Caption {
  final String title;
  final String description;
  final List<String> hashtags;
  final DateTime createdAt;

  const Caption({
    required this.title,
    required this.description,
    required this.hashtags,
    required this.createdAt,
  });
}

/// Dummy generated caption output
final Caption dummyCaption = Caption(
  title: '5 Productivity Hacks That Changed My Life 🚀',
  description:
      'Stop wasting time and start being productive! These 5 simple hacks will transform your daily routine and help you get more done in less time. Save this for later! ✨',
  hashtags: [
    '#productivity',
    '#lifehacks',
    '#timemanagement',
    '#motivation',
    '#success',
    '#creatorai',
  ],
  createdAt: DateTime(2025, 1, 15, 10, 30),
);