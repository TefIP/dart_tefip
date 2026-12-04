import 'package:freezed_annotation/freezed_annotation.dart';

/// Defines the payment types (`tPag`) accepted by a payment order (card).
///
/// Only these codes are accepted by `POST /card`; leave the type out to let
/// the operator choose it on the terminal.
///
/// Possible values:
/// - [credit]: Credit card (`03`).
/// - [debit]: Debit card (`04`).
/// - [voucherFood]: Food voucher (`10`).
/// - [voucherMeal]: Meal voucher (`11`).
/// - [voucherFuel]: Fuel voucher (`13`).
/// - [pix]: PIX (`17`).
enum TefIPCardPaymentType {
  /// Credit card.
  @JsonValue('03')
  credit('03'),

  /// Debit card.
  @JsonValue('04')
  debit('04'),

  /// Food voucher.
  @JsonValue('10')
  voucherFood('10'),

  /// Meal voucher.
  @JsonValue('11')
  voucherMeal('11'),

  /// Fuel voucher.
  @JsonValue('13')
  voucherFuel('13'),

  /// PIX.
  @JsonValue('17')
  pix('17');

  /// The `tPag` code sent in JSON.
  final String tPag;

  const TefIPCardPaymentType(this.tPag);
}
