String formatCompactNumber(num value) {
  return value == value.truncate() ? value.toInt().toString() : value.toString();
}
