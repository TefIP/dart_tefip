import 'package:freezed_annotation/freezed_annotation.dart';

/// Defines the kinds of order (card) accepted by the TEF IP order queue
/// (`/card`).
///
/// Possible values:
/// - [payment]: Charge run by the operator.
/// - [reversal]: Reversal of a paid order or transaction.
/// - [printText], [printImage], [printXml], [printAcbr]: Print jobs.
/// - [ask], [askForm]: Questions to the operator.
/// - [notification]: Local notification on the terminal.
/// - [displayText], [displayImage]: Content shown on the display.
/// - [unknown]: A type this SDK version does not recognize yet.
enum TefIPCardType {
  /// Charge run by the operator.
  @JsonValue('payment')
  payment,

  /// Reversal of a paid order or transaction.
  @JsonValue('reversal')
  reversal,

  /// Prints formatted text.
  @JsonValue('print_text')
  printText,

  /// Prints a base64 image.
  @JsonValue('print_image')
  printImage,

  /// Prints an NFC-e/DANFE XML.
  @JsonValue('print_xml')
  printXml,

  /// Prints ACBr formatted content.
  @JsonValue('print_acbr')
  printAcbr,

  /// Asks the operator a single question.
  @JsonValue('ask')
  ask,

  /// Asks the operator a multi-question form.
  @JsonValue('ask_form')
  askForm,

  /// Shows a local notification on the terminal.
  @JsonValue('notification')
  notification,

  /// Shows formatted text on the display.
  @JsonValue('display_text')
  displayText,

  /// Shows an image on the display.
  @JsonValue('display_image')
  displayImage,

  /// A type this SDK version does not recognize yet.
  unknown,
}
