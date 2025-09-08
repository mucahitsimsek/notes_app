extension StringExtensions on String {
  String replaceIndexed(List<String> replacements) {
    var result = this;
    for (var i = 0; i < replacements.length; i++) {
      result = result.replaceFirst('{}', replacements[i]);
    }
    return result;
  }
}
