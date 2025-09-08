import 'dart:convert';
import 'dart:io';

dynamic readFile({required String path, bool isJson = false}) {
  final file = File(path);

  final result = file.readAsStringSync();

  if (isJson) return json.decode(result);

  return result;
}

void writeFile(String path, String data) {
  File(path).writeAsStringSync(data);
}

extension ToCamelCase on String {
  String toCamelCase() {
    return split('_').map((e) => e[0].toUpperCase() + e.substring(1)).join();
  }
}

extension StringExtension on String {
  String toFirstUpperCase() => this[0].toUpperCase() + substring(1);

  String snakeToCamelCase() {
    final words = split('_');
    final fileExtension = words.last.split('.').last.toFirstUpperCase();
    words.last = words.last.split('.').first;

    late final String result;

    if (words.length == 1) {
      result = words.first + fileExtension;
    } else if (words.length > 1) {
      result =
          words[0] +
          words.skip(1).toList().map((word) => word.toFirstUpperCase()).join() +
          fileExtension;
    }

    return result;
  }
}

extension ToPascalCase on String {
  String toPascalCase() {
    return split('_')
        .map(
          (e) => indexOf(e) == 0
              ? e[0].toLowerCase() + e.substring(1)
              : e[0].toUpperCase() + e.substring(1),
        )
        .join();
  }
}

extension ToSnakeCase on String {
  String toSnakeCase() {
    final regExp = RegExp('(?<=[a-z])[A-Z]');
    return replaceAllMapped(
      regExp,
      (Match m) => '_${m.group(0)!}',
    ).toLowerCase();
  }
}

String getSubstring(String line, String start, String end) {
  final startIndex = line.indexOf(start);
  final endIndex = line.indexOf(end, startIndex + start.length);
  final substring = line.substring(startIndex + start.length, endIndex);
  return substring;
}
