import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Responsive ToDo',
      home: ResponsiveHome(),
    );
  }
}

class ResponsiveHome extends StatelessWidget {
  const ResponsiveHome({super.key});

  // Static list to avoid StatelessWidget field error
  static const List<String> todos = [
    'Buy groceries',
    'Read Flutter docs',
    'Push code to GitHub',
    'Study responsive design',
    'Write unit tests',
  ];

  @override
  Widget build(BuildContext context) {
    // Tool 1: MediaQuery
    final screenWidth = MediaQuery.of(context).size.width;
    final isWide = screenWidth > 600;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isWide
              ? 'Responsive ToDo (Tablet View)'
              : 'Responsive ToDo (Mobile View)',
        ),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),

      // Tool 2: OrientationBuilder
      body: OrientationBuilder(
        builder: (context, orientation) {
          final isLandscape =
              orientation == Orientation.landscape;

          return isLandscape
              ? _buildLandscapeLayout(context)
              : _buildPortraitLayout(context);
        },
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple,
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Add button pressed'),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  // Portrait Layout
  Widget _buildPortraitLayout(BuildContext context) {
    return ListView.builder(
      itemCount: todos.length,
      itemBuilder: (context, index) {
        return _buildTodoTile(todos[index]);
      },
    );
  }

  // Landscape Layout
  Widget _buildLandscapeLayout(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(8),
      itemCount: todos.length,
      gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 4,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemBuilder: (context, index) {
        return _buildTodoTile(todos[index]);
      },
    );
  }

  // Tool 3: LayoutBuilder
  Widget _buildTodoTile(String todo) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final iconSize =
            constraints.maxWidth > 300 ? 24.0 : 16.0;

        return Card(
          elevation: 3,
          child: ListTile(
            leading: Icon(
              Icons.check_box_outline_blank,
              size: iconSize,
              color: Colors.deepPurple,
            ),
            title: Text(
              todo,
              style: const TextStyle(
                fontSize: 16,
              ),
            ),
          ),
        );
      },
    );
  }
}