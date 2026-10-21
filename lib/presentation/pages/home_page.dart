import 'package:flutter/material.dart';

import '../../domain/entities/post.dart';
import 'new_post_page.dart';
import 'post_detail_page.dart';

enum PostFilter { all, have, need }

class HomePage extends StatefulWidget {
  const HomePage({super.key, this.initialPosts = const []});

  final List<Post> initialPosts;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final List<Post> _posts =
      List<Post>.from(widget.initialPosts.isEmpty ? _seed : widget.initialPosts);
  PostFilter _filter = PostFilter.all;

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

  List<Post> get _visible {
    return switch (_filter) {
      PostFilter.all => _posts,
      PostFilter.have =>
        _posts.where((post) => post.kind == PostKind.have).toList(),
      PostFilter.need =>
        _posts.where((post) => post.kind == PostKind.need).toList(),
    };
  }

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
    final posts = _visible;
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
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            children: [
              FilterChip(
                label: const Text('All'),
                selected: _filter == PostFilter.all,
                onSelected: (_) => setState(() => _filter = PostFilter.all),
              ),
              FilterChip(
                label: const Text('Have'),
                selected: _filter == PostFilter.have,
                onSelected: (_) => setState(() => _filter = PostFilter.have),
              ),
              FilterChip(
                label: const Text('Need'),
                selected: _filter == PostFilter.need,
                onSelected: (_) => setState(() => _filter = PostFilter.need),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (posts.isEmpty)
            const Text('No posts in this filter.')
          else
            ...posts.map(
              (post) => ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text('${post.kindLabel}: ${post.title}'),
                subtitle: Text(
                  [post.detail, post.authorName]
                      .whereType<String>()
                      .join(' · '),
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (context) => PostDetailPage(post: post),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}
