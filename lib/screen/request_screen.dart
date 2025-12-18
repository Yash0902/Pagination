import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/request_bloc.dart';
import '../bloc/request_event.dart';
import '../bloc/request_state.dart';

class RequestScreen extends StatefulWidget {
  const RequestScreen({super.key});

  @override
  State<RequestScreen> createState() => _RequestScreenState();
}

class _RequestScreenState extends State<RequestScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<RequestBloc>().add(RequestFetchingData(1));
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RequestBloc, RequestState>(
      listener: (context, state) {
        print("Selected: ${state.selectedType}");
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(title: const Text("Request Screen")),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Expanded(child: _buildContent(state)),
                _paginationControls(context, state),
              ],
            ),
          ),
        );
      },
    );
  }
}

Widget _buildContent(RequestState state) {
  final posts = state.postData?.posts;
  return ListView.builder(
    itemCount: posts?.length,
    itemBuilder: (context, index) {
      final post = posts?[index];
      return ListTile(
        splashColor: Colors.red,
        leading: Text(post?.id.toString() ?? ''),
        title: Text(post?.title ?? ''),
        subtitle: Text(post?.body ?? ''),
      );
    },
  );
}

//
Widget _paginationControls(BuildContext context, RequestState state) {
  return state.loading!
      ? CircularProgressIndicator() : Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              icon: const Icon(Icons.chevron_left),
              onPressed: state.currentPage! > 1
                  ? () {
                      context.read<RequestBloc>().add(
                        RequestFetchingData(state.currentPage! - 1),
                      );
                    }
                  : null,
            ),

            Text(
              "${state.currentPage} / ${state.totalPages}",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),

            IconButton(
              icon: const Icon(Icons.chevron_right),
              onPressed: state.currentPage! < state.totalPages!
                  ? () {
                      context.read<RequestBloc>().add(
                        RequestFetchingData(state.currentPage! + 1),
                      );
                    }
                  : null,
            ),
          ],
        )
      ;
}
