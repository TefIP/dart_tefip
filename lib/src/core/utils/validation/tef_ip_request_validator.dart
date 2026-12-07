import 'package:meta/meta.dart';

/// Refuses, before sending, values the terminal could not handle safely.
@internal
abstract final class TefIPRequestValidator {
  static final RegExp _callerName = RegExp(r'^[A-Za-z0-9 ._-]{1,64}$');
  static final RegExp _plainSegment = RegExp(
    r"^[A-Za-z0-9\-._~!$&'()*+,;=:@]+$",
  );
  static const List<String> _dotSegments = ['.', '..'];

  static void callerName(String? value) {
    if (value == null || _callerName.hasMatch(value)) return;
    throw ArgumentError.value(
      value,
      'callerName',
      'must be 1 to 64 characters of A-Z a-z 0-9 space . _ -',
    );
  }

  /// For routes where the terminal reads the path as sent, without
  /// percent-decoding: a value needing encoding would never match.
  static void pathSegment(String value, String name) {
    if (_plainSegment.hasMatch(value) && !_dotSegments.contains(value)) return;
    throw ArgumentError.value(
      value,
      name,
      'must be non-empty, without spaces, accents, / ? # or %',
    );
  }

  /// `/sale/<kind>/clear` removes every entry, so it is never a valid id.
  static void saleEntryId(String value, String name) {
    if (value == 'clear') {
      throw ArgumentError.value(value, name, 'must not be "clear"');
    }
    pathSegment(value, name);
  }

  /// `/card` routes are percent-decoded by the terminal.
  static void cardReferenceId(String value) {
    if (value.isNotEmpty && !_dotSegments.contains(value)) return;
    throw ArgumentError.value(
      value,
      'referenceId',
      'must be non-empty and not "." or ".."',
    );
  }
}
