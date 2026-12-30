import 'package:material_ui/material_ui.dart';

import '../utility/palindrome_check.dart';

import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';

class FirstScreen extends StatefulWidget {
  const FirstScreen({super.key});

  @override
  State<FirstScreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController sentenceController = TextEditingController();

  void palindromeCheck() {
    final sentence = sentenceController.text.trim();

    if (sentence.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a sentence')),
      );

      return;
    }

    final bool result = PalindromeCheck.isPalindrome(sentence);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(
          "Palindrome Result:",
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 21,
            fontWeight: FontWeight.w500,
            letterSpacing: 0
          ),
        ),
        content: Text(
          result ? 'isPalindrome' : 'not Palindrome',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 15,
            fontWeight: FontWeight.w500,
            letterSpacing: 0
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            style: TextButton.styleFrom(
              foregroundColor: Colors.black,
            ),
            child: const Text(
              'Proceed',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 13,
                fontWeight: FontWeight.w500,
                letterSpacing: 0
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    sentenceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/gradient.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) => SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/images/add_photo.png',
                      width: 116,
                      height: 116,
                    ),

                    const SizedBox(height: 50),

                    // text fields
                    CustomTextField(
                      controller: nameController,
                      hintText: 'Name',
                    ),

                    const SizedBox(height: 20),

                    CustomTextField(
                      controller: sentenceController,
                      hintText: 'Palindrome',
                    ),

                    const SizedBox(height: 40),

                    CustomButton(
                      onTap: palindromeCheck,
                      text: "CHECK",
                    ),

                    const SizedBox(height: 16),

                    CustomButton(
                      text: 'NEXT',
                      onTap: () {
                        final name = nameController.text.trim();

                        if (name.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Please enter your name first'),
                            ),
                          );

                          return;
                        }

                        Navigator.pushNamed(
                          context,
                          '/second',
                          arguments: name,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
