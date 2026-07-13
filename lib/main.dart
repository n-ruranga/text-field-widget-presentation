import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

/// Root widget of the application
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TextField Widget Demo',
      home: const TextFieldExamplesScreen(),
    );
  }
}

/// Screen that displays all TextField examples
class TextFieldExamplesScreen extends StatefulWidget {
  const TextFieldExamplesScreen({super.key});

  @override
  State<TextFieldExamplesScreen> createState() =>
      _TextFieldExamplesScreenState();
}

class _TextFieldExamplesScreenState extends State<TextFieldExamplesScreen> {
  // Controller used to demonstrate reading user input
  final TextEditingController controller = TextEditingController();

  // Stores text entered in the controller example
  String controllerText = '';

  // Stores text entered in the onChanged example
  String liveText = '';

  @override
  void dispose() {
    // Always dispose controllers when no longer needed
    controller.dispose();
    super.dispose();
  }

  /// Reusable section title widget
  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 24, bottom: 10),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  /// Reusable spacing widget
  Widget gap() => const SizedBox(height: 10);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter TextField Examples'),
      ),

      // ListView makes the examples scrollable
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ======================================================
          // BASIC TEXTFIELD
          // ======================================================
          sectionTitle('1. Basic TextField'),

          const Text(
            'The simplest form of a TextField.',
          ),

          gap(),

          const TextField(),

          // Take screenshot here
          const Divider(height: 40),

          // ======================================================
          // LABEL TEXT
          // ======================================================
          sectionTitle('2. labelText'),

          const Text(
            'Displays a label inside the field.',
          ),

          gap(),

          const TextField(
            decoration: InputDecoration(
              labelText: 'Username',
            ),
          ),

          const Divider(height: 40),

          // ======================================================
          // HINT TEXT
          // ======================================================
          sectionTitle('3. hintText'),

          const Text(
            'Displays placeholder text before typing.',
          ),

          gap(),

          const TextField(
            decoration: InputDecoration(
              hintText: 'Enter your email',
            ),
          ),

          const Divider(height: 40),

          // ======================================================
          // PREFIX ICON
          // ======================================================
          sectionTitle('4. prefixIcon'),

          const Text(
            'Adds an icon before the text.',
          ),

          gap(),

          const TextField(
            decoration: InputDecoration(
              prefixIcon: Icon(Icons.email),
              hintText: 'Email Address',
            ),
          ),

          const Divider(height: 40),

          // ======================================================
          // SUFFIX ICON
          // ======================================================
          sectionTitle('5. suffixIcon'),

          const Text(
            'Adds an icon after the text.',
          ),

          gap(),

          const TextField(
            decoration: InputDecoration(
              suffixIcon: Icon(Icons.visibility),
              hintText: 'Password',
            ),
          ),

          const Divider(height: 40),

          // ======================================================
          // BORDER
          // ======================================================
          sectionTitle('6. Outline Border'),

          const Text(
            'Uses OutlineInputBorder for a visible border.',
          ),

          gap(),

          const TextField(
            decoration: InputDecoration(
              border: OutlineInputBorder(),
            ),
          ),

          const Divider(height: 40),

          // ======================================================
          // PASSWORD FIELD
          // ======================================================
          sectionTitle('7. obscureText'),

          const Text(
            'Hides text for password input.',
          ),

          gap(),

          const TextField(
            obscureText: true,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Password',
            ),
          ),

          const Divider(height: 40),

          // ======================================================
          // EMAIL KEYBOARD
          // ======================================================
          sectionTitle('8. keyboardType (Email)'),

          const Text(
            'Shows an email-friendly keyboard.',
          ),

          gap(),

          const TextField(
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Email',
            ),
          ),

          const Divider(height: 40),

          // ======================================================
          // NUMBER KEYBOARD
          // ======================================================
          sectionTitle('9. keyboardType (Number)'),

          const Text(
            'Shows a numeric keyboard.',
          ),

          gap(),

          const TextField(
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Age',
            ),
          ),

          const Divider(height: 40),

          // ======================================================
          // PHONE KEYBOARD
          // ======================================================
          sectionTitle('10. keyboardType (Phone)'),

          const Text(
            'Shows a phone number keyboard.',
          ),

          gap(),

          const TextField(
            keyboardType: TextInputType.phone,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Phone Number',
            ),
          ),

          const Divider(height: 40),

          // ======================================================
          // MAX LENGTH
          // ======================================================
          sectionTitle('11. maxLength'),

          const Text(
            'Limits the number of characters.',
          ),

          gap(),

          const TextField(
            maxLength: 20,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Username',
            ),
          ),

          const Divider(height: 40),

          // ======================================================
          // MULTILINE TEXTFIELD
          // ======================================================
          sectionTitle('12. maxLines'),

          const Text(
            'Allows multiple lines of text.',
          ),

          gap(),

          const TextField(
            maxLines: 4,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Comment',
            ),
          ),

          const Divider(height: 40),

          // ======================================================
          // CONTROLLER EXAMPLE
          // ======================================================
          sectionTitle('13. TextEditingController'),

          const Text(
            'Used to read user input.',
          ),

          gap(),

          TextField(
            controller: controller,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Controlled TextField',
            ),
          ),

          gap(),

          ElevatedButton(
            onPressed: () {
              setState(() {
                controllerText = controller.text;
              });
            },
            child: const Text('Read Value'),
          ),

          Text(
            'Value: $controllerText',
            style: const TextStyle(fontSize: 16),
          ),

          const Divider(height: 40),

          // ======================================================
          // ON CHANGED
          // ======================================================
          sectionTitle('14. onChanged'),

          const Text(
            'Runs every time the text changes.',
          ),

          gap(),

          TextField(
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Type Something',
            ),
            onChanged: (value) {
              setState(() {
                liveText = value;
              });
            },
          ),

          gap(),

          Text(
            'Live Value: $liveText',
            style: const TextStyle(fontSize: 16),
          ),

          const Divider(height: 40),

          // ======================================================
          // ON SUBMITTED
          // ======================================================
          sectionTitle('15. onSubmitted'),

          const Text(
            'Runs when the user presses Enter/Done.',
          ),

          gap(),

          TextField(
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Press Enter After Typing',
            ),
            onSubmitted: (value) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Submitted: $value'),
                ),
              );
            },
          ),

          const Divider(height: 40),

          // ======================================================
          // STYLED TEXTFIELD
          // ======================================================
          sectionTitle('16. Styled TextField'),

          const Text(
            'Customized using TextStyle.',
          ),

          gap(),

          const TextField(
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.blue,
            ),
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Styled TextField',
            ),
          ),

          const SizedBox(height: 50),
        ],
      ),
    );
  }
}