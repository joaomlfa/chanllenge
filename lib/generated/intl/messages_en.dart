// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'en';

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "copiedToClipboard": MessageLookupByLibrary.simpleMessage(
      "Copied to clipboard",
    ),
    "loading": MessageLookupByLibrary.simpleMessage("Loading"),
    "noInternet": MessageLookupByLibrary.simpleMessage(
      "No internet connection",
    ),
    "pleaseEnterValidUrl": MessageLookupByLibrary.simpleMessage(
      "Please enter a valid URL",
    ),
    "recentlyShortenedUrls": MessageLookupByLibrary.simpleMessage(
      "Recently shortened URLs",
    ),
    "serverError": MessageLookupByLibrary.simpleMessage(
      "Oops, something went wrong. Please try again later!",
    ),
    "shortLink": MessageLookupByLibrary.simpleMessage("Shorten link"),
    "shorten": MessageLookupByLibrary.simpleMessage("Shorten"),
    "successfully": MessageLookupByLibrary.simpleMessage("successfully"),
  };
}
