/// The first [length] UTF-16 units of [value], one fewer when the cut would
/// split a surrogate pair, so an emoji is never left in half.
String cutUtf16(String value, int length) {
  if (value.length <= length) {
    return value;
  }
  int end = length;
  if (end > 0) {
    final int last = value.codeUnitAt(end - 1);
    if (last >= 0xD800 && last <= 0xDBFF) {
      end--;
    }
  }
  return value.substring(0, end);
}
