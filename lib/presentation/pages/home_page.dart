import 'package:flutter/material.dart';

import '../../domain/entities/post.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static final _posts = <Post>[
    Post(
      id: 'post-ladder',
      kind: PostKind.have,
      title: 'Ladder',
      detail: 'Six foot, free to borrow this weekend',
      latitude: 31.5204,
      longitude: 74.3587,
      authorName: 'Hassan',
      createdAt: DateTime.utc(2026, 9, 8),
    ),
    Post(
      id: 'post-drill',
      kind: PostKind.need,
      title: 'Drill',
      detail: 'Need for a couple of hours on Saturday',
      latitude: 31.5211,
      longitude: 74.3599,
      authorName: 'Noor',
      createdAt: DateTime.utc(2026, 9, 8),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Swap')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(
            'Nearby',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          const Text(
            'See what neighbours have or need within walking distance.',
          ),
          const SizedBox(height: 24),
          ..._posts.map(
            (post) => ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text('${post.kindLabel}: ${post.title}'),
              subtitle: Text('${post.detail} · ${post.authorName}'),
            ),
          ),
        ],
      ),
    );
  }
}
