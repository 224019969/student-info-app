import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  // Constructor - creates the widget
  const MyApp({super.key});
  // build = This method creates the user interface
  @override
  Widget build(BuildContext context) {
    // MaterialApp = Google-style wrapper for our entire app
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // title = Name shown when switching between apps
      title: 'Student Info App',
      // theme = Visual styling for the whole app
      theme: ThemeData(
        // primarySwatch = Main color scheme (like school uniform)
        primarySwatch: Colors.green,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.green,
          foregroundColor: Colors.white, // Text/icon color
          centerTitle: true,
          elevation: 4, // Shadow depth
        ),
        // BUTTON THEME - styles all elevated buttons
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orange,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.all(15),
            minimumSize: const Size(100, 40),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        // TEXT THEME - styles all text
        textTheme: const TextTheme(
          bodyLarge: TextStyle(fontSize: 16),
          bodyMedium: TextStyle(fontSize: 14, color: Colors.grey),
        ),
      ),
      // home = First screen users see when app opens
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});
  @override
  Widget build(BuildContext context) {
    // Placeholder = Temporary widget that shows nothing
    return Scaffold(
      // ========== APP BAR (TOP SECTION) ==========
      appBar: AppBar(
        // title = Text shown in the app bar
        title: const Text("My Student Card"),

        // centerTitle = Center the title
        centerTitle: true,
        // actions = Buttons in the top bar (right side)
        actions: [
          // IconButton = Button with an icon
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              // print = Shows message in console (for testing)
              print("Settings pressed");
            },
          ),
        ],
      ),
      // ========== BODY (MAIN CONTENT) ==========
      body: const Center(
        // Text = Displays text on screen
        child: Text("Welcome to my first app!"),
      ),
      // ========== FLOATING ACTION BUTTON ==========
      // Round button at bottom right
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          print("FAB pressed");
        },
        // child = What's inside the button
        child: const Icon(Icons.add),
      ),
      // ========== BOTTOM NAVIGATION ==========
      // Tabs at the bottom of the screen
      bottomNavigationBar: BottomNavigationBar(
        // items = List of tabs
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}

class MyHomePage1 extends StatefulWidget {
  const MyHomePage1({super.key});
  // createState = Flutter calls this to create the state object
  @override
  State<MyHomePage1> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage1> {
  // ========== STATE VARIABLES ==========
  // These variables CAN change over time
  // String = Text data
  String studentName = "Mpho";
  // Current favorite subject (will change when button pressed)
  String favoriteSubject = "TPG316C";
  // int = Whole number
  int subjectIndex = 0; // Tracks which subject we're on
  // List<String> = Collection of text items
  List<String> subjects = [
    "TPG316C", // Index 0
    "SOD316C", // Index 1
    "CMN316C", // Index 2
    "ITS316C", // Index 3
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Student Card"),
        backgroundColor: Colors.blue,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              print("Settings pressed");
            },
          ),
        ],
      ),
      // ========== BODY WITH VARIABLES ==========
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // ===========================================
            // STUDENT INFO CARD - THIS IS WHAT WE WILL EXTRACT
            // ===========================================
            Container(
              // padding = Space INSIDE the container
              padding: const EdgeInsets.all(20),
              // decoration = Visual styling
              decoration: BoxDecoration(
                // color = Background color
                color: Colors.white, // Light blue
                // borderRadius = Rounded corners
                borderRadius: BorderRadius.circular(15),
                // border = Outline around the container
                border: Border.all(
                  color: Colors.blue,
                  width: 2, // 2 pixels thick
                ),
              ),
              // child = What's inside the container
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      // Student Name Text (using state variable)
                      Text(
                        "Student Name: $studentName",
                        style: const TextStyle(fontSize: 24),
                      ),
                      // SizedBox = Empty space for spacing
                      const SizedBox(height: 10),
                      // Favorite Subject Text (using state variable)
                      Text(
                        "Favorite Subject: $favoriteSubject",
                        style: const TextStyle(
                          fontSize: 20,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // ===========================================
            // END OF CODE TO EXTRACT
            // ===========================================
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // setState = Tell Flutter "Something changed! Redraw!"
                  setState(() {
                    // Move to next subject, wrap around at end
                    // % = modulo operator (remainder after division)
                    subjectIndex = (subjectIndex + 1) % subjects.length;
                    // Update favoriteSubject with new subject from list
                    favoriteSubject = subjects[subjectIndex];
                  });
                },
                child: const Text("Change Subject"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

@override
Widget build(BuildContext context) {
  // Get the current theme
  final theme = Theme.of(context);
  return Container(
    color: theme.primaryColor, // Uses theme color (green)
    child: Text(
      "Themed Text",
      style: theme.textTheme.bodyLarge, // Uses theme text style
    ),
  );
}
