// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ko locale. All the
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
  String get localeName => 'ko';

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "address": MessageLookupByLibrary.simpleMessage("주소"),
    "appTitle": MessageLookupByLibrary.simpleMessage("플러터 데모"),
    "cancel": MessageLookupByLibrary.simpleMessage("취소"),
    "coordinates": MessageLookupByLibrary.simpleMessage("좌표"),
    "counterText": MessageLookupByLibrary.simpleMessage("버튼을 누른 횟수:"),
    "currentLocation": MessageLookupByLibrary.simpleMessage("현재 위치"),
    "homePageTitle": MessageLookupByLibrary.simpleMessage("플러터 데모 홈 페이지"),
    "incrementTooltip": MessageLookupByLibrary.simpleMessage("증가"),
    "latitude": MessageLookupByLibrary.simpleMessage("위도"),
    "locationPermissionDenied": MessageLookupByLibrary.simpleMessage(
      "위치 권한이 거부되었습니다",
    ),
    "locationPermissionRequired": MessageLookupByLibrary.simpleMessage(
      "이 기능을 사용하려면 위치 권한이 필요합니다",
    ),
    "longitude": MessageLookupByLibrary.simpleMessage("경도"),
    "mapTitle": MessageLookupByLibrary.simpleMessage("지도"),
    "openSettings": MessageLookupByLibrary.simpleMessage("설정 열기"),
    "tapToSelectLocation": MessageLookupByLibrary.simpleMessage(
      "지도를 탭하여 위치를 선택하세요",
    ),
  };
}
