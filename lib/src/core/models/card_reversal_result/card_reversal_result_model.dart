import 'package:freezed_annotation/freezed_annotation.dart';

part 'card_reversal_result_model.freezed.dart';
part 'card_reversal_result_model.g.dart';

/// Model representing the result of a reversal order (card).
///
/// Fields:
/// - [transactionReferenceId]: Reference ID of the reversed transaction.
/// - [alreadyReversed]: Whether the transaction had already been reversed.
///   Default: `false`.
@freezed
abstract class CardReversalResultModel with _$CardReversalResultModel {
  const factory CardReversalResultModel({
    required String transactionReferenceId,
    @Default(false) bool alreadyReversed,
  }) = _CardReversalResultModel;

  factory CardReversalResultModel.fromJson(Map<String, dynamic> json) =>
      _$CardReversalResultModelFromJson(json);
}
