import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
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
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<RequestBloc>().add(RequestFetchingData(1));

    _scrollController.addListener(() {
      if (_scrollController.position.userScrollDirection ==
          ScrollDirection.reverse &&
          _scrollController.position.pixels >=
              _scrollController.position.maxScrollExtent - 300) {

        final bloc = context.read<RequestBloc>();
        bloc.add(RequestFetchingData(bloc.state.currentPage! + 1));
      }
    });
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
                Expanded(child: _buildContent(state,_scrollController)),
                Container(
                  child:Center(
                     child:state.loading!
                          ? CircularProgressIndicator():SizedBox.shrink()
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }
}

Widget _buildContent(RequestState state,ScrollController _scrollController) {
  final posts = state.allPosts;
  return posts != null ?  ListView.builder(

    controller: _scrollController,
    itemCount: posts.length,
    itemBuilder: (context, index) {
      final post = posts[index];
      return ListTile(
        leading:Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            color: Colors.blue.shade100,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Center(
            child: Text(post.id.toString() ?? ''),
          ),
        ),
        title: Text(post.title ?? ''),
        subtitle: Text(post.body ?? ''),
      );
    },
  ): Center(
    child: Text("No Data Available"),
  );
}
