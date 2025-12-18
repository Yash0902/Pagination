

abstract class RequestEvent{
  const RequestEvent();

  @override
  List<Object?> get props => [];
}

class RequestFetchingData extends RequestEvent {
  final int page;
  RequestFetchingData(this.page);
}

class FetchPostsByPage extends RequestEvent {

}