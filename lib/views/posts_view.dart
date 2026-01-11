import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/post_bloc.dart';
import '../bloc/post_event.dart';
import '../bloc/post_state.dart';

class PostsPage extends StatelessWidget {
  const PostsPage({super.key});

  Future<void> _handleRefresh(BuildContext context) async {
    context.read<PostBloc>().add(const PostsFetched());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Posts')),
      body: BlocBuilder<PostBloc, PostState>(
        builder: (context, state) {
          switch (state.status) {
            case PostStatus.initial:
            case PostStatus.loading:
              return const Center(child: CircularProgressIndicator());

            case PostStatus.failure:
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(state.errorMessage ?? 'Unknown error'),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () => _handleRefresh(context),
                      child: const Text('Coba Lagi'),
                    ),
                  ],
                ),
              );

            case PostStatus.success:
              return RefreshIndicator(
                onRefresh: () => _handleRefresh(context),
                child: ListView.separated(
                  itemCount: state.posts.length,
                  separatorBuilder: (_, __) => const Divider(height: 0),
                  itemBuilder: (context, index) {
                    final post = state.posts[index];
                    return ListTile(
                      title: Text(post.title),
                      subtitle: Text(
                        post.body,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      leading: CircleAvatar(
                        child: Text(post.id.toString()),
                      ),
                    );
                  },
                ),
              );
          }
        },
      ),
    );
  }
}
