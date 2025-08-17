int calculateReadingTime(String content) {
  final wordCount = content.split(RegExp(r'\s+')).length;

  //humans ability to reading s 250 to 300 words per minute
  final readingTime = wordCount / 225;

  return readingTime.ceil();
}
