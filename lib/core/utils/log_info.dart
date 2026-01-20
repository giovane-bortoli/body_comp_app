import 'package:flutter/foundation.dart';
import 'dart:io';

void successLog(String message, {String? tag, Object? data}) =>
    _safePrint(_colorize('\u2714 $message', '32'), tag, data);

void debugLog(String message, {String? tag, Object? data}) => _safePrint(_colorize('\u26A0 $message', '33'), tag, data);

void infoLog(String message, {String? tag, Object? data}) => _safePrint(_colorize('\u24D8 $message', '36'), tag, data);

void errorLog(String message, {String? tag, Object? data}) => _safePrint(_colorize('\u2718 $message', '31'), tag, data);

void completeLog(bool success, String message, {String? tag, Object? data}) =>
    success ? successLog(message, tag: tag) : errorLog(message, tag: tag, data: data);

void _safePrint(Object? o, String? tag, Object? data) {
  if (!kDebugMode) return;
  final message = _getPrefix;
  if (tag != null) message.write(_colorize("[$tag] ", '35'));
  message.write(o);
  if (data != null) {
    if (data is Map) {
      if (kDebugMode) {
        print(message.toString());
      }
      return data.forEach((key, value) {
        if (kDebugMode) {
          print("${_getPrefix.toString()}  \u25C6 $key \u25B6 ${_colorize(value.toString(), '37')}");
        }
      });
    }
    message.write(" \u25C6 ${_colorize(data.toString(), '37')}");
  }
  if (kDebugMode) {
    print(message.toString());
  }
}

StringBuffer get _getPrefix => StringBuffer()..write("${DateTime.now()} --\u33D2-- ");

String _colorize(String message, String colorCode) {
  if (Platform.isIOS) return message;
  return '\x1B[${colorCode}m$message\x1B[0m';
}
