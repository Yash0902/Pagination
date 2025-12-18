import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_app/models/posts_model.dart';
import 'package:my_app/models/product_model.dart';
import 'request_event.dart';
import 'request_state.dart';
import 'package:http/http.dart' as http;

class RequestBloc extends Bloc<RequestEvent, RequestState> {
  RequestBloc() : super(RequestState()) {
    final int _limit = 10;

    on<RequestFetchingData>((event, emit) async {
      if (state.loading!) return;
      if (event.page > state.totalPages!) return;


      emit(state.copyWith(loading: true));
      final skip = (event.page - 1) * _limit;

      final response = await http.get(
        Uri.parse('https://dummyjson.com/posts?limit=$_limit&skip=$skip'),
      );



      if (response.statusCode == 200) {
        final PostModel data = PostModel.fromJson(jsonDecode(response.body));
        List<Posts> postList = data.posts ?? [];



        print("API → received posts count: ${data.posts?.length}");
        print("API → total posts available: ${data.total}");

        emit(state.copyWith(
          postData: data,
          currentPage: event.page,
          totalPages: (data.total! / _limit).ceil(),
          allPosts:[...state.allPosts ??[] , ...postList],
          loading: false
        ));

        // print(jsonMap);
        //
        // final productResponse = ProductModel.fromJson(jsonMap);
        //
        // emit(state.copyWith(productData: productResponse));
      }
    });
  }
}
