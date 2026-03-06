import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../notifiers/home_screen_notifier.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final posts = ref.watch(homeScreenProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text('Posts')),
      body: switch (posts) {
        AsyncData(:final value) => SafeArea(
          child: ListView.builder(
            itemCount: value.length,
            itemBuilder: (context, index) => Container(
              padding: .all(10),
              margin: .symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                borderRadius: .circular(10),
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black,
                    blurRadius: 5,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: Column(
                spacing: 10,
                crossAxisAlignment: .start,
                children: [
                  Text(
                    value[index].title,
                    style: theme.textTheme.headlineSmall,
                  ),
                  Text(value[index].body),
                ],
              ),
            ),
          ),
        ),
        AsyncLoading() => Center(child: CircularProgressIndicator()),
        AsyncError(:final error) => Center(
          child: Text('Error: ${error.runtimeType}'),
        ),
      },
    );
  }
}
