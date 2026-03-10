part of 'home_page_cubit.dart';

class HomePageState {
  final bool isLoading;
  final bool isSuccess;
  final FailureModel? failure;
  final List<ShortenLinkModel> links;

  HomePageState({
    this.isLoading = false,
    this.isSuccess = false,
    this.failure,
    this.links = const [],
  });

  HomePageState copyWith({
    bool? isLoading,
    bool? isSuccess,
    FailureModel? failure,
    List<ShortenLinkModel>? links,
  }) {
    return HomePageState(
      isLoading: isLoading ?? this.isLoading,
      failure: failure,
      isSuccess: isSuccess ?? this.isSuccess,
      links: links ?? this.links,
    );
  }
}
