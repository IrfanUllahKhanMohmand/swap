import 'package:flutter/material.dart';

import '../../domain/entities/post.dart';

class PostDetailPage extends StatelessWidget {
  const PostDetailPage({super.key, required this.post});

  final Post post;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(post.title)),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(
            post.kindLabel,
            style: theme.textTheme.labelLarge?.copyWith(
              color: theme.colorScheme.primary,
            ),
          ),
          const SizedBox(height: 8),
          Text(post.title, style: theme.textTheme.headlineSmall),
          if (post.detail != null) ...[
            const SizedBox(height: 16),
            Text(post.detail!, style: theme.textTheme.bodyLarge),
          ],
          const SizedBox(height: 24),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.person_outline),
            title: Text(post.authorName),
            subtitle: const Text('Posted nearby'),
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.place_outlined),
            title: Text(
              '${post.latitude.toStringAsFixed(4)}, '
              '${post.longitude.toStringAsFixed(4)}',
            ),
            subtitle: const Text('Walking distance from you'),
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Message sent to ${post.authorName}.')),
              );
            },
            icon: const Icon(Icons.chat_bubble_outline),
            label: const Text('Message neighbour'),
          ),
        ],
      ),
    );
  }
}
