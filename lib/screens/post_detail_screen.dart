import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/post_controller.dart';

class PostDetailScreen extends StatefulWidget {
  final int postId;

  const PostDetailScreen({super.key, required this.postId});

  @override
  State<PostDetailScreen> createState() => _PostDetailScreenState();
}

class _PostDetailScreenState extends State<PostDetailScreen> {
  late TextEditingController _titleController;
  final RxBool _isEditing = false.obs;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController();
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final PostController postController = Get.find<PostController>();
    final post = postController.getPostById(widget.postId);

    if (post == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Post Not Found')),
        body: const Center(child: Text('Post not found')),
      );
    }

    if (_titleController.text.isEmpty) {
      _titleController.text = post.title;
    }

    return Scaffold(
      appBar: AppBar(
        title: Obx(
          () => Text(
            _isEditing.value ? 'Edit Title' : post.title.capitalizeFirst!,
          ),
        ),
        actions: [
          Obx(
            () =>
                !_isEditing.value
                    ? IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () => _isEditing.value = true,
                    )
                    : const SizedBox.shrink(),
          ),
        ],
      ),
      body: Obx(
        () => SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (_isEditing.value) ...[
                const Text(
                  'Title',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _titleController,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'Enter title',
                  ),
                  maxLines: null,
                ),
                const SizedBox(height: 24),
              ],

              Text(post.body, style: const TextStyle(fontSize: 16)),

              if (_isEditing.value) ...[
                const SizedBox(height: 32),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          final updatedPost = post.copyWith(
                            title: _titleController.text.trim(),
                          );
                          postController.updatePost(updatedPost);
                          _isEditing.value = false;
                          Get.back();
                        },
                        child: const Text('Save'),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          _titleController.text = post.title;
                          _isEditing.value = false;
                        },
                        child: const Text('Cancel'),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
