import 'package:flutter/material.dart';

import '../../domain/entities/post.dart';

class NewPostPage extends StatefulWidget {
  const NewPostPage({super.key});

  @override
  State<NewPostPage> createState() => _NewPostPageState();
}

class _NewPostPageState extends State<NewPostPage> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _detail = TextEditingController();
  final _author = TextEditingController();
  PostKind _kind = PostKind.have;

  @override
  void dispose() {
    _title.dispose();
    _detail.dispose();
    _author.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    Navigator.of(context).pop(
      Post(
        id: 'post-${DateTime.now().millisecondsSinceEpoch}',
        kind: _kind,
        title: _title.text.trim(),
        detail: _detail.text.trim().isEmpty ? null : _detail.text.trim(),
        latitude: 31.5204,
        longitude: 74.3587,
        authorName: _author.text.trim(),
        createdAt: DateTime.now(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New post')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            SegmentedButton<PostKind>(
              segments: const [
                ButtonSegment(value: PostKind.have, label: Text('Have')),
                ButtonSegment(value: PostKind.need, label: Text('Need')),
              ],
              selected: {_kind},
              onSelectionChanged: (value) {
                setState(() => _kind = value.first);
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _title,
              decoration: const InputDecoration(labelText: 'What'),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Add a short title';
                }
                return null;
              },
            ),
            TextFormField(
              controller: _detail,
              decoration: const InputDecoration(labelText: 'Details (optional)'),
              maxLines: 3,
            ),
            TextFormField(
              controller: _author,
              decoration: const InputDecoration(labelText: 'Your name'),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Add your name';
                }
                return null;
              },
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _submit,
              child: const Text('Post'),
            ),
          ],
        ),
      ),
    );
  }
}
