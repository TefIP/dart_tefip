import 'package:dart_tefip/src/core/converters/tef_ip_details_converter.dart';
import 'package:dart_tefip/src/core/enums/tef_ip_card_payment_type.dart';
import 'package:dart_tefip/src/core/enums/tef_ip_installment_type.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'card_payment_payload_model.freezed.dart';
part 'card_payment_payload_model.g.dart';

/// Payload of a payment order (card), used by [CardRequestModel.payment].
///
/// Fields:
/// - [amount]: Amount in BRL, with at most two decimal places.
/// - [type]: Payment type, serialized as `tPag`. When `null` the key is
///   omitted and the operator chooses the payment type on the terminal.
///   Required when [installmentType] is not [TefIPInstallmentType.single].
/// - [installments]: Number of installments. Default: `1`.
/// - [installmentType]: Installment modality.
///   Default: [TefIPInstallmentType.single].
/// - [details]: Acquirer parameters, as in `/transaction` (optional).
@Freezed(toJson: true, fromJson: false, copyWith: false)
abstract class CardPaymentPayloadModel with _$CardPaymentPayloadModel {
  const factory CardPaymentPayloadModel({
    required double amount,
    @JsonKey(name: 'tPag', includeIfNull: false) TefIPCardPaymentType? type,
    @Default(1) int installments,
    @Default(TefIPInstallmentType.single) TefIPInstallmentType installmentType,
    @JsonKey(includeIfNull: false)
    @TefIPDetailsConverter()
    Map<String, dynamic>? details,
  }) = _CardPaymentPayloadModel;
}
