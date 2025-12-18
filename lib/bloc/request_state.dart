import 'package:my_app/models/posts_model.dart';
import 'package:my_app/models/product_model.dart';

class RequestState {
  final String? selectedType;
  final ProductModel? productData;
  final PostModel? postData;
  final Products? products;
  final List<Posts>? allPosts;
  bool? loading;
  int? currentPage;
  int? totalPages;

  RequestState({
    this.selectedType,
    this.productData,
    this.postData,
    this.loading = false,
    this.currentPage = 1,
    this.totalPages = 1,
    this.products,
    this.allPosts,
  });

  factory RequestState.initial() {
    return RequestState(
      selectedType: null,
      productData: null,
      postData: null,
      loading: false,
      currentPage: 1,
      totalPages: 1,
      products: null,
      allPosts: [],
    );
  }

  RequestState copyWith({
    String? selectedType,
    ProductModel? productData,
    bool? loading,
    PostModel? postData,
    int? currentPage,
    int? totalPages,
    Products? products,
    List<Posts>? allPosts,
  }) {
    return RequestState(
      selectedType: selectedType ?? this.selectedType,
      productData: productData ?? this.productData,
      loading: loading ?? this.loading,
      postData: postData ?? this.postData,
      currentPage: currentPage ?? this.currentPage,
      totalPages: totalPages ?? this.totalPages,
      products: products ?? this.products,
      allPosts: allPosts ?? this.allPosts,
    );
  }
}
