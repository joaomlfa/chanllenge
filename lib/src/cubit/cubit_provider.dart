import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nubank_challenge/src/config/dependencies/dependencies.dart';
import 'package:nubank_challenge/src/cubit/home/home_page_cubit.dart';
import 'package:nubank_challenge/src/service/shorten_link/shorten_link_service_interface.dart';
import 'package:nubank_challenge/src/service/shortened_link_local/shortened_link_local_service_interface.dart';

class CubitProvider {
  CubitProvider._();

  static final List<BlocProvider> providers = [
    BlocProvider<HomePageCubit>(
      create: (context) => HomePageCubit(
        shortenLinkService: Dependencies.resolve<IShortenLinkService>(),
        shortenedLinkLocalService:
            Dependencies.resolve<IShortenedLinkLocalService>(),
      ),
    ),
  ];
}
