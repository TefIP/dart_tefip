import 'package:dart_tefip/dart_tefip.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

/// Custom JSON converter responsible for mapping transaction type
/// representations returned by the TEF IP API into the
/// [TefIPTransactionType] enum.
///
/// The API may return different string formats for the same
/// transaction type, including:
/// - Short codes (e.g., `03`, `04`, `17`)
/// - Full lowercase names (e.g., `credit`, `debit`, `pix`)
///
/// This converter normalizes those representations into a
/// strongly typed [TefIPTransactionType] value.
///
/// If the value does not match any known type,
/// [TefIPTransactionType.unknown] is returned.
class TefIPTransactionTypeConverter
    implements JsonConverter<TefIPTransactionType, String> {
  /// Creates a constant instance of [TefIPTransactionTypeConverter].
  const TefIPTransactionTypeConverter();

  /// Converts the raw JSON string into a [TefIPTransactionType].
  ///
  /// Supported mappings:
  /// - `03` or `credit` → [TefIPTransactionType.credit]
  /// - `04` or `debit` → [TefIPTransactionType.debit]
  /// - `17` or `pix` → [TefIPTransactionType.pix]
  /// - `01` or `money` → [TefIPTransactionType.money]
  /// - `10`/`11`/`13` or `voucherFood`/`voucherMeal`/`voucherFuel` → vouchers
  ///
  /// Any other value (e.g. `gift`, `adm`) results in
  /// [TefIPTransactionType.unknown].
  @override
  TefIPTransactionType fromJson(String json) {
    return TefIPTransactionType.fromTPag(json);
  }

  /// Serializes a [TefIPTransactionType] into its string representation.
  ///
  /// The enum `name` is used as the serialized value.
  @override
  String toJson(TefIPTransactionType object) {
    return object.tPag;
  }
}
