String formatResponseTime(int? milliseconds) {
  if (milliseconds == null) return '—';
  if (milliseconds < 1000) return '${milliseconds}ms';
  return '${(milliseconds / 1000).toStringAsFixed(1)}s';
}

String formatPercent(double? ratio) {
  if (ratio == null) return '—';
  return '${(ratio * 100).round()}%';
}
