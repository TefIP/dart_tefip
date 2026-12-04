import 'package:dart_tefip/src/core/enums/tef_ip_installment_type.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'card_charge_result_model.freezed.dart';
part 'card_charge_result_model.g.dart';

/// Model representing the charge that completed a payment order (card).
///
/// Orders charged together share the same charge.
///
/// Fields:
/// - [transactionReferenceId]: Reference ID of the resulting transaction.
/// - [chargedTotal]: Total charged, in BRL.
/// - [groupCardIds]: `id` of the orders charged together.
/// - [groupReferenceIds]: `referenceId` of the orders charged together, in
///   the same order as [groupCardIds].
/// - [nsu], [cAut], [tBand], [tPag], [acquirer]: Acquirer data, if any.
/// - [installments]: Number of installments. Default: `1`.
/// - [installmentType]: Installment modality.
///   Default: [TefIPInstallmentType.single].
@freezed
abstract class CardChargeResultModel with _$CardChargeResultModel {
  const factory CardChargeResultModel({
    required String transactionReferenceId,
    required double chargedTotal,
    @Default([]) List<String> groupCardIds,
    @Default([]) List<String> groupReferenceIds,
    String? nsu,
    String? cAut,
    String? tBand,
    String? tPag,
    String? acquirer,
    @Default(1) int installments,
    @Default(TefIPInstallmentType.single) TefIPInstallmentType installmentType,
  }) = _CardChargeResultModel;

  factory CardChargeResultModel.fromJson(Map<String, dynamic> json) =>
      _$CardChargeResultModelFromJson(json);
}
