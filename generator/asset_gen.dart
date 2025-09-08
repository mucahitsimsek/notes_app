// ignore_for_file: avoid_print, document_ignores

import 'dart:io';

import 'utils.dart';

void main(List<String> folders) {
  const headerString = '''
// GENERATED CODE - DO NOT MODIFY BY HAND [asset_gen.dart]

// ignore_for_file: eol_at_end_of_file

mixin AssetConstants {\n''';

  final bodyString = StringBuffer();
  const footerString = '}';

  for (final folder in folders) {
    bodyString.write(generateFolderConstants(folder));
  }

  final result = headerString + bodyString.toString() + footerString;

  updateFile('../lib/product/utils/constants/asset_constants.dart', result);

  print('DONE.');
}

String generateFolderConstants(String folder) {
  final buffer = StringBuffer()
    ..write('  // $folder\n')
    ..write("  static const String _${folder}Path = 'assets/$folder';\n\n");

  final files = getFilesInFolder(folder);

  if (files.isEmpty) {
    print('No files found in folder: $folder');
    return '';
  }

  for (final file in files) {
    buffer.write(
      '''  static const String ${file.snakeToCamelCase().replaceAll('Json', 'Lottie')} = '\$_${folder}Path/$file';\n''',
    );
  }

  buffer.write('\n');
  return buffer.toString();
}

List<String> getFilesInFolder(String folder) {
  final directory = Directory('../assets/$folder');

  if (!directory.existsSync()) {
    print('Directory not found: $folder');
    return [];
  }

  final files = directory
      .listSync()
      .map((file) => File(file.path).uri.pathSegments.last)
      .where((file) => file != '.DS_Store')
      .toList();

  if (files.any(
    (file) => file.split('.').first.toLowerCase().contains('json'),
  )) {
    throw Exception('File name should not include json keyword!');
  }

  files.sort();
  return files;
}

void updateFile(String path, String newContent) {
  final file = File(path);

  var existingContent = '';
  if (file.existsSync()) {
    existingContent = file.readAsStringSync();
  }

  if (existingContent.contains(newContent)) {
    print('No new changes detected.');
    return;
  }

  writeFile(path, newContent);
}

void writeFile(String path, String content) {
  File(path).writeAsStringSync(content);
}
