import 'package:shared_preferences/shared_preferences.dart';

import '../constants.dart';
import '../operand_range.dart';

const _defaultRange = OperandRange(min: kMinOperand, max: kMaxOperand);

Future<OperandRange> loadLastOperandRange() async {
  final prefs = await SharedPreferences.getInstance();
  final min = prefs.getInt(kRangeMinPrefKey);
  final max = prefs.getInt(kRangeMaxPrefKey);
  if (min == null ||
      max == null ||
      min < kMinOperand ||
      max > kMaxOperand ||
      min > max) {
    return _defaultRange;
  }
  return OperandRange(min: min, max: max);
}

Future<void> saveLastOperandRange(OperandRange range) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setInt(kRangeMinPrefKey, range.min);
  await prefs.setInt(kRangeMaxPrefKey, range.max);
}
