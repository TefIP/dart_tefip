import 'package:freezed_annotation/freezed_annotation.dart';

/// Defines the supported transaction types recognized by the TEF IP API.
///
/// Each enum value is mapped to its corresponding API representation
/// using [JsonValue], ensuring consistent serialization and deserialization.
///
/// Possible values:
/// - [credit]: Credit card transaction (`03`).
/// - [debit]: Debit card transaction (`04`).
/// - [pix]: PIX transaction (`17`).
/// - [voucherFood]: Food voucher transaction (`10`).
/// - [voucherMeal]: Meal voucher transaction (`11`).
/// - [voucherFuel]: Fuel voucher transaction (`13`).
/// - [unknown]: Fallback value when the transaction type is not recognized (`99`).
enum TefIPTransactionType {
  @JsonValue('01')
  money('01'),

  /// Credit card transaction.
  @JsonValue('03')
  credit('03'),

  /// Debit card transaction.
  @JsonValue('04')
  debit('04'),

  /// PIX transaction.
  @JsonValue('17')
  pix('17'),

  /// Food voucher transaction (NFC-e tPag `10`).
  @JsonValue('10')
  voucherFood('10'),

  /// Meal voucher transaction (NFC-e tPag `11`).
  @JsonValue('11')
  voucherMeal('11'),

  /// Fuel voucher transaction (NFC-e tPag `13`).
  @JsonValue('13')
  voucherFuel('13'),

  /// Unknown or unsupported transaction type.
  @JsonValue('99')
  unknown('99');

  /// The TPag code associated with the transaction type.
  final String tPag;

  const TefIPTransactionType(this.tPag);

  /// Returns the [TefIPTransactionType] matching [value].
  ///
  /// Matches against [tPag] and also against the Dart enum [name], so both
  /// `'03'` and `'credit'` (the name the transaction history returns)
  /// resolve to [TefIPTransactionType.credit].
  ///
  /// If the value is not recognized, [TefIPTransactionType.unknown] is
  /// returned.
  static TefIPTransactionType fromTPag(String value) {
    return TefIPTransactionType.values.firstWhere(
      (type) => type.tPag == value || type.name == value,
      orElse: () => TefIPTransactionType.unknown,
    );
  }
}
