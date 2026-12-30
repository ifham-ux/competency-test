import 'package:material_ui/material_ui.dart';

import '../services/user_service.dart';
import '../models/user.dart';

import '../widgets/user_list.dart';

class ThirdScreen extends StatefulWidget {
  const ThirdScreen({super.key});

  @override
  State<ThirdScreen> createState() => _ThirdScreen();
}

class _ThirdScreen extends State<ThirdScreen> {
  final UserService userService = UserService();
  final ScrollController scrollController = ScrollController();

  List<User> users = [];
  int currentPage = 1;
  final int perPage = 10;

  bool isLoading = false;
  bool isLoadingMore = false;
  bool hasMore = true;

  @override
  void initState() {
    super.initState();

    scrollController.addListener(onScroll);
    loadUsers();
  }

  Future <void> loadUsers() async {
    if (isLoading || isLoadingMore || !hasMore) return;

    final requestedPage = currentPage;

    setState(() {
      if (requestedPage == 1) {
        isLoading = true;
      } else {
        isLoadingMore = true;
      }
    });

    try {
      final newUsers = await userService.getUsers(
        page: requestedPage,
        perPage: perPage,
      );

      //debugPrint('Requested page: $requestedPage');
      //debugPrint('Users received: ${newUsers.length}');

      if (!mounted) return;

      setState(() {
        users.addAll(newUsers);
        if (newUsers.isEmpty || newUsers.length < perPage) {
          hasMore = false;
        } else {
          currentPage++;
        }

        isLoading = false;
        isLoadingMore = false;
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
        isLoadingMore = false;
      });

      debugPrint('Error loading users: $error');
    }
  }

  void onScroll() {
    if (!scrollController.hasClients) return;
    final position = scrollController.position;

    if (position.extentAfter < 200 && !isLoading && !isLoadingMore && hasMore) {
      loadUsers();
    }
  }

  @override
  void dispose() {
    scrollController.removeListener(onScroll);
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        centerTitle: true,
        title: const Text(
          'Third Screen',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Color(0xFF000000),
            letterSpacing: 0,
          ),
        ),
      ),

      body: isLoading
        ? const Center(
            child: CircularProgressIndicator(),
          )
        : users.isEmpty
            ? const Center(
                child: Text('No users found'),
              )
            : ListView.builder(
                controller: scrollController,
                padding: const EdgeInsets.only(
                  bottom: 64,
                ),

                itemCount: users.length + (hasMore ? 1 : 0),

                itemBuilder: (context, index) {
                  // Loading indicator at the bottom
                  if (index == users.length) {
                    return const Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 16
                      ),
                      child: Center(
                        child: CircularProgressIndicator(),
                      ),
                    );
                  }

                  final user = users[index];

                  return UserList(
                    user: user,
                    onTap:  () {
                      Navigator.pop(context, user);
                    },

                    showDivider: index != users.length - 1,
                  );
                },
              ), 
    );
  }
}
