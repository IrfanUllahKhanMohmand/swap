import 'package:flutter/material.dart';

import '../../domain/entities/post.dart';
import 'new_post_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, this.initialPosts = const []});

  final List<Post> initialPosts;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final List<Post> _posts =
      List<Post>.from(widget.initialPosts.isEmpty ? _seed : widget.initialPosts);

  static final _seed = <Post>[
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

  Future<void> _openForm() async {
    final post = await Navigator.of(context).push<Post>(
      MaterialPageRoute(builder: (context) => const NewPostPage()),
    );
    if (post == null) {
      return;
    }
    setState(() => _posts.insert(0, post));
  }

  @override
  Widget build(BuildContext context) {
    final posts = _posts;
    return Scaffold(
      appBar: AppBar(title: const Text('Swap')),
      floatingActionButton: FloatingActionButton(
        onPressed: _openForm,
        tooltip: 'New post',
        child: const Icon(Icons.add),
      ),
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
          ...posts.map(
            (post) => ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text('${post.kindLabel}: ${post.title}'),
              subtitle: Text(
                [post.detail, post.authorName]
                    .whereType<String>()
                    .join(' · '),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
