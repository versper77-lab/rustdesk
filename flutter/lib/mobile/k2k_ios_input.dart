import 'dart:async';

/// The iOS Hangul keyboard recomposes a syllable by deleting the text before
/// the caret, including the hidden field's '1' filler, and reinserting it at
/// once. Applying that deletion on its own makes the reinserted filler look
/// typed, so the remote gets a stray '1'.
class K2kIosInputHold {
  static const delay = Duration(milliseconds: 60);

  Timer? _timer;

  /// Returns true when [newValue] only deletes down to filler. [release] then
  /// runs after [delay] unless another change arrives first.
  bool hold(String oldValue, String newValue, void Function() release) {
    _timer?.cancel();
    _timer = null;
    if (newValue.length >= oldValue.length ||
        newValue.replaceAll('1', '').isNotEmpty) {
      return false;
    }
    _timer = Timer(delay, release);
    return true;
  }
}
