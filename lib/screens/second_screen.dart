import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/user_provider.dart';

import '../widgets/custom_button.dart';

class SecondScreen extends StatelessWidget {
  const SecondScreen ({super.key});

  @override
  Widget build(BuildContext context) {
    final String name = ModalRoute.of(context)?.settings.arguments as String? ?? '';
    final selectedUser = context.watch<UserProvider>().selectedUser;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        centerTitle: true,
        title: Text(
          'Second Screen',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Color(0xFF000000),
            letterSpacing: 0,
          ),
          )
      ),

      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding (
              padding: EdgeInsets.symmetric(horizontal: 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        letterSpacing: 0
                      ),
                    ),
                    Text(
                      name,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0
                      ),
                    ),
                  ],
                ),
            ),

            Expanded(
              child: Center(
                child: Text(
                  selectedUser == null ? 'Selected User Name'
                  : '${selectedUser!.firstName} ${selectedUser!.lastName}',
                  style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0
                    ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),


            CustomButton(
              text: "Choose a user",
              onTap: () => Navigator.pushNamed(context, '/third'),
            ),

            SizedBox(height: 30),

          ],
        )
      )
    );
  }
}
