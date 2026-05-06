// lib/config/difficulty_config.dart

enum Difficulty { easy, medium, hard }

class DifficultyConfig {
  static double getMultiplier(Difficulty d) {
    switch (d) {
      case Difficulty.easy:
        return 0.8; // أقل ساعات
      case Difficulty.medium:
        return 1.0; // عادي
      case Difficulty.hard:
        return 1.4; // أكتر ساعات
    }
  }

  static String getLabel(Difficulty d) {
    switch (d) {
      case Difficulty.easy:
        return "Easy";
      case Difficulty.medium:
        return "Medium";
      case Difficulty.hard:
        return "Hard";
    }
  }

  static List<String> getTasksForPhase(String phase, Difficulty d) {
    switch (phase) {
      case "Review Basics":
        return d == Difficulty.hard
            ? [
                "Read the full chapter carefully",
                "Summarize key concepts in notes",
                "Review lecture slides",
              ]
            : ["Read summaries", "Highlight key points"];

      case "Deep Study":
        return d == Difficulty.hard
            ? [
                "Solve all practice exercises",
                "Review and correct mistakes",
                "Re-explain concepts aloud",
              ]
            : d == Difficulty.medium
            ? ["Solve exercises", "Review mistakes"]
            : ["Solve basic exercises"];

      case "Final Review":
        return d == Difficulty.hard
            ? [
                "Solve 2 past exam papers",
                "Focus on weak areas",
                "Timed practice session",
              ]
            : ["Solve 1 past exam", "Quick revision of notes"];

      default:
        return ["Study session"];
    }
  }
}
