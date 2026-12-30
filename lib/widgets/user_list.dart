import 'package:material_ui/material_ui.dart';

import '../models/user.dart';
import '../config/api_config.dart';

class UserList extends StatelessWidget {
  final User user;
  final VoidCallback onTap;
  final bool showDivider;

  const UserList({
    super.key,
    required this.user,
    required this.onTap,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: Container(
            width: double.infinity,

            padding: const EdgeInsets.symmetric(
              horizontal: 32,
              vertical: 16,
            ),

            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 8
              ),
              child: Row(
                children: [
                  // Avatar
                  ClipOval(
                    child: Image.network(
                      '${ApiConfig.baseUrl}/api/images/${Uri.parse(user.avatar).pathSegments.last}',
                      width: 49,
                      height: 49,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const CircleAvatar(
                          radius: 24.5,
                          child: Icon(Icons.person),
                        );
                      },
                    ),
                  ),

                  const SizedBox(width: 18),

                  // User information
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${user.firstName} ${user.lastName}',
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF000000),
                            letterSpacing: 0,
                          ),
                        ),

                        const SizedBox(height: 2),

                        Text(
                          user.email,
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF686777),
                            letterSpacing: 0,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            )

            
          ),
        ),

        // Divider (only when showDivider is true)
        if (showDivider)
          const Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 24,
            ),
            child:  Divider(
              height: 1,
              thickness: 0.5,
            ),
          )
      ],
    );
  }
}