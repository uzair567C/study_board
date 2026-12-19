import 'package:material_ui/material_ui.dart';

void main() => runApp(const StudyBoard());

class StudyBoard extends StatelessWidget {
  const StudyBoard({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Study Board',
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xff304fc9)),
      scaffoldBackgroundColor: const Color(0xfff4f6fb),
    ),
    home: const Board(),
  );
}

class Board extends StatefulWidget {
  const Board({super.key});
  @override
  State<Board> createState() => _BoardState();
}

class Task {
  Task(this.title, [this.done = false]);
  final String title;
  bool done;
}

class _BoardState extends State<Board> {
  final input = TextEditingController();
  final tasks = [
    Task('Review Flutter widgets', true),
    Task('Test the app in Chrome'),
    Task('Push the feature branch'),
    Task('Check the APK download'),
  ];
  bool pendingOnly = false;

  @override
  void dispose() {
    input.dispose();
    super.dispose();
  }

  void add() {
    final title = input.text.trim();
    if (title.isEmpty) return;
    setState(() => tasks.insert(0, Task(title)));
    input.clear();
  }

  @override
  Widget build(BuildContext context) {
    final count = tasks.where((task) => task.done).length;
    final visible = tasks.where((task) => !pendingOnly || !task.done);
    return Scaffold(
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 660),
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                const SizedBox(height: 16),
                const Text(
                  'MOBILE COMPUTING',
                  style: TextStyle(
                    letterSpacing: 2,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff3651c4),
                  ),
                ),
                const Text(
                  'Study Board',
                  style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(22),
                  margin: const EdgeInsets.only(bottom: 20),
                  decoration: BoxDecoration(
                    color: const Color(0xff213493),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Lab progress',
                        style: TextStyle(color: Colors.white70),
                      ),
                      Text(
                        '$count of ${tasks.length} complete',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 23,
                        ),
                      ),
                      const SizedBox(height: 16),
                      LinearProgressIndicator(
                        value: tasks.isEmpty ? 0 : count / tasks.length,
                        color: const Color(0xff7bf2ce),
                        backgroundColor: Colors.white24,
                        minHeight: 8,
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ],
                  ),
                ),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: input,
                        maxLength: 100,
                        decoration: const InputDecoration(
                          counterText: '',
                          hintText: 'Add a study task',
                          border: OutlineInputBorder(),
                          filled: true,
                          fillColor: Colors.white,
                        ),
                        onSubmitted: (_) => add(),
                      ),
                    ),
                    const SizedBox(width: 10),
                    IconButton.filled(
                      tooltip: 'Add task',
                      onPressed: add,
                      icon: const Icon(Icons.add),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 10,
                  children: [
                    ChoiceChip(
                      label: const Text('All tasks'),
                      selected: !pendingOnly,
                      onSelected: (_) => setState(() => pendingOnly = false),
                    ),
                    ChoiceChip(
                      label: const Text('Pending'),
                      selected: pendingOnly,
                      onSelected: (_) => setState(() => pendingOnly = true),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                if (visible.isEmpty)
                  Text(
                    tasks.isEmpty
                        ? 'Add a task to begin.'
                        : 'All tasks complete!',
                  ),
                for (final task in visible)
                  Card(
                    color: Colors.white,
                    elevation: 0,
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 5,
                      ),
                      leading: Checkbox(
                        value: task.done,
                        onChanged: (_) =>
                            setState(() => task.done = !task.done),
                      ),
                      title: Text(
                        task.title,
                        style: TextStyle(
                          decoration: task.done
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                      ),
                      trailing: IconButton(
                        tooltip: 'Delete task',
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () => setState(() => tasks.remove(task)),
                      ),
                    ),
                  ),
                const SizedBox(height: 12),
                const Text(
                  'Tasks reset when you reload the app.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.blueGrey),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
