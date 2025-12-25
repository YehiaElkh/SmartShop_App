class Log {
  static List<String> actions = [];

  static void add(String action) {
    final timestamp = DateTime.now().toString().substring(0, 19);
    actions.insert(0, '[$timestamp] $action');
  }

  static void clear() {
    actions.clear();
  }

  static void remove(int index) {
    if (index >= 0 && index < actions.length) {
      actions.removeAt(index);
    }
  }
}
