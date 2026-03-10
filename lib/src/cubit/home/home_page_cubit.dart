import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nubank_challenge/src/config/failure/failure_model.dart';
import 'package:nubank_challenge/src/model/shorten_link/shorten_link_model.dart';
import 'package:nubank_challenge/src/service/shorten_link/shorten_link_service_interface.dart';
import 'package:nubank_challenge/src/service/shortened_link_local/shortened_link_local_service_interface.dart';

part 'home_page_state.dart';

class HomePageCubit extends Cubit<HomePageState> {
  final IShortenLinkService shortenLinkService;
  final IShortenedLinkLocalService shortenedLinkLocalService;

  HomePageCubit({
    required this.shortenLinkService,
    required this.shortenedLinkLocalService,
  }) : super(HomePageState());

  void shortenLink(String url) async {
    emit(state.copyWith(isLoading: true, failure: null));

    final result = await shortenLinkService.shortenLink(url);
    result.fold(
      (failure) => emit(state.copyWith(isLoading: false, failure: failure)),
      (data) {
        shortenedLinkLocalService.saveShortenedLink(data);
        emit(
          state.copyWith(
            isLoading: false,
            isSuccess: true,
            links: [data, ...state.links],
          ),
        );
      },
    );
  }

  void getShortenedLinks() async {
    emit(state.copyWith(isLoading: true, failure: null));

    final result = await shortenedLinkLocalService.getShortenedLinks();
    result.fold(
      (failure) => emit(state.copyWith(isLoading: false, failure: failure)),
      (data) {
        emit(state.copyWith(isLoading: false, links: data));
      },
    );
  }
}
