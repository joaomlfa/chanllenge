import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:nubank_challenge/generated/l10n.dart';
import 'package:nubank_challenge/src/cubit/home/home_page_cubit.dart';
import 'package:nubank_challenge/src/helper/snack_bar/snack_bar_helper.dart';
import 'package:nubank_challenge/src/helper/url/url_helper.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final TextEditingController _urlController;
  late final HomePageCubit _cubit;

  @override
  void initState() {
    super.initState();
    _urlController = TextEditingController();
    _cubit = context.read<HomePageCubit>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _cubit.getShortenedLinks();
    });
  }

  @override
  void dispose() {
    _urlController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomePageCubit, HomePageState>(
      bloc: _cubit,
      listener: (context, state) {
        if (state.failure != null) {
          SnackBarHelper.error(
            context: context,
            message: state.failure!.message,
          );
        } else if (state.isSuccess) {
          SnackBarHelper.success(
            context: context,
            message: '${S.of(context).shorten} ${S.of(context).successfully}',
          );
        }

        if (state.isLoading) {
          EasyLoading.show(status: S.of(context).loading);
        } else {
          EasyLoading.dismiss();
        }
      },

      builder: (context, state) => Scaffold(
        appBar: AppBar(title: Text(S.of(context).shortLink)),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 16,
            children: [
              TextFormField(
                controller: _urlController,
                decoration: InputDecoration(
                  hintText: 'https://example.com/very/long/url',
                ),
              ),
              Align(
                alignment: Alignment.topRight,
                child: FilledButton(
                  onPressed: state.isLoading
                      ? null
                      : () {
                          final url = _urlController.text;
                          if (UrlHelper.isValidShortenableUrl(url)) {
                            _cubit.shortenLink(url);
                          } else {
                            SnackBarHelper.error(
                              context: context,
                              message: S.of(context).pleaseEnterValidUrl,
                            );
                          }
                        },
                  child: Text(S.of(context).shorten),
                ),
              ),
              Text(
                S.of(context).recentlyShortenedUrls,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              Expanded(
                child: ListView.separated(
                  itemCount: state.links.length,
                  separatorBuilder: (context, index) => Divider(),
                  itemBuilder: (context, index) {
                    final link = state.links[index];
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        link.originalUrl.toString(),
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: TextButton(
                        onPressed: () {
                          Clipboard.setData(
                            ClipboardData(text: link.shortenedUrl.toString()),
                          ).then((_) {
                            if (context.mounted) {
                              SnackBarHelper.success(
                                context: context,
                                message: S.of(context).copiedToClipboard,
                              );
                            }
                          });
                        },
                        child: Text(
                          link.shortenedUrl.toString(),
                          style: TextStyle(fontSize: 12),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
