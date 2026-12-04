import 'package:dart_tefip/src/core/models/answer/answer_model.dart';
import 'package:dart_tefip/src/core/models/card_charge_result/card_charge_result_model.dart';
import 'package:dart_tefip/src/core/models/card_reversal_result/card_reversal_result_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'card_result_model.freezed.dart';
part 'card_result_model.g.dart';

/// Model representing the result of an order (card).
///
/// Fields:
/// - [charge]: Charge result of a payment order.
/// - [reversal]: Result of a reversal order.
/// - [answers]: Operator answers of an `ask` / `ask_form` order.
/// - [resolvedExternally]: `true` when the order was completed through
///   `POST /card/{referenceId}/complete` or by the operator.
@freezed
abstract class CardResultModel with _$CardResultModel {
  const factory CardResultModel({
    CardChargeResultModel? charge,
    CardReversalResultModel? reversal,
    List<AnswerModel>? answers,
    bool? resolvedExternally,
  }) = _CardResultModel;

  factory CardResultModel.fromJson(Map<String, dynamic> json) =>
      _$CardResultModelFromJson(json);
}
