import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/user_provider.dart';
import '../widgets/user_list.dart';

class ThirdScreen extends StatefulWidget {
  const ThirdScreen({super.key});

  @override
  State<ThirdScreen> createState() => _ThirdScreen();
}

class _ThirdScreen extends State<ThirdScreen> {
  final ScrollController scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    scrollController.addListener(onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<UserProvider>().loadUsers();
    });
  }

  void onScroll() {
    if (!scrollController.hasClients) return;
    final provider = context.read<UserProvider>();
    if (scrollController.position.extentAfter < 200 &&
        !provider.isLoading &&
        !provider.isLoadingMore &&
        provider.hasMore) {
      provider.loadUsers();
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
    final provider = context.watch<UserProvider>();
    final users = provider.users;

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
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : provider.error != null && users.isEmpty
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(provider.error!),
                      TextButton(
                        onPressed: () => provider.loadUsers(),
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                )
              : users.isEmpty
                  ? const Center(child: Text('No users found'))
                  : ListView.builder(
                      controller: scrollController,
                      padding: const EdgeInsets.only(bottom: 64),
                      itemCount: users.length + (provider.hasMore ? 1 : 0),
                      itemBuilder: (context, index) {
                        if (index == users.length) {
                          if (provider.error != null) {
                            return Center(
                              child: TextButton(
                                onPressed: () => provider.loadUsers(),
                                child: const Text('Could not load more users. Retry'),
                              ),
                            );
                          }
                          return const Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 16,
                            ),
                            child: Center(child: CircularProgressIndicator()),
                          );
                        }

                        final user = users[index];
                        return UserList(
                          user: user,
                          onTap: () {
                            context.read<UserProvider>().selectUser(user);
                            Navigator.pop(context);
                          },
                          showDivider: index != users.length - 1,
                        );
                      },
                    ),
    );
  }
}
