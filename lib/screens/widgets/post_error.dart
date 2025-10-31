part of '../home_screen.dart';

class PostError extends StatelessWidget {
  const PostError({super.key, required this.postController});

  final PostController postController;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 48, color: Colors.red),
          const SizedBox(height: 16),
          Text('Error: ${postController.error.value}'),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => postController.fetchPosts(),
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }
}
