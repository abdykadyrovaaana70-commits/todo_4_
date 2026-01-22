import 'package:flutter/material.dart';
import 'add_page.dart';
import 'settings_page.dart';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isDark = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: isDark ? ThemeData.dark() : ThemeData.light(),
      home: MyHomePage(
        isDark: isDark, 
        onThemeChanged: (val) => setState(() => isDark = val),
      ),
    );
  }
}


class Task {
  String title;
  bool isDone;
  Task(this.title, {this.isDone = false});
}

class MyHomePage extends StatefulWidget {
  final bool isDark;
  final Function(bool) onThemeChanged;

  const MyHomePage({super.key, required this.isDark, required this.onThemeChanged});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<Task> tasks = []; 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Мои задачи'),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.tune), 
          onPressed: () => Navigator.push(context, MaterialPageRoute(
            builder: (context) => SettingsPage(isDark: widget.isDark, onThemeChanged: widget.onThemeChanged)
          )),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(15),
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 240, 128, 226),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: CheckboxListTile(
                    title: Text(
                      tasks[index].title, 
                      style: TextStyle(
                        color: Colors.white,
                        
                        decoration: tasks[index].isDone ? TextDecoration.lineThrough : null,
                      )
                    ),
                    subtitle: const Text("8:42", style: TextStyle(color: Colors.white70, fontSize: 8)),
                    value: tasks[index].isDone,
                    activeColor: Colors.white,
                    checkColor: const Color.fromARGB(255, 220, 118, 206),
                    controlAffinity: ListTileControlAffinity.leading, // Галочка слева
                    onChanged: (bool? val) {
                     
                      setState(() {
                        tasks[index].isDone = val!;
                      });
                    },
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(25),
            child: SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: const Color.fromARGB(255, 248, 10, 216)),
                onPressed: () async {
                  final String? result = await Navigator.push(context, MaterialPageRoute(
                    builder: (context) => AddPage(isDark: widget.isDark)
                  ));
                 
                  if (result != null && result.isNotEmpty) {
                    setState(() => tasks.add(Task(result)));
                  }
                },
                child: const Text('Добавить задачу 🗓', style: TextStyle(color: Colors.white)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}