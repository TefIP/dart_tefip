import 'package:dart_tefip/src/core/utils/money/tef_ip_money.dart';
import 'dart:convert';

import 'package:dart_tefip/src/core/enums/tef_ip_card_type.dart';
import 'package:dart_tefip/src/core/enums/tef_ip_installment_type.dart';
import 'package:dart_tefip/src/core/models/ask_form_request/ask_form_request_model.dart';
import 'package:dart_tefip/src/core/models/ask_single_question_request/ask_single_question_request_model.dart';
import 'package:dart_tefip/src/core/models/card_payment_payload/card_payment_payload_model.dart';
import 'package:dart_tefip/src/core/models/display_image_request/display_image_request_model.dart';
import 'package:dart_tefip/src/core/models/display_text_request/display_text_request_model.dart';
import 'package:dart_tefip/src/core/models/notification_request/notification_request_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'card_request_model.freezed.dart';
part 'card_request_model.g.dart';

/// Request body of `POST /card`, which queues an order (card) on the
/// terminal for the operator to run.
///
/// Build it through one of the named factories; each one fixes the [type]
/// and builds the matching [payload], so a type can never be sent with the
/// payload of another.
///
/// Fields:
/// - [referenceId]: POS reference of the order (1–64 characters). Sending
///   the same [referenceId] again returns the existing order (idempotent).
/// - [type]: Order type, serialized in snake case (e.g. `print_text`).
/// - [description]: Text shown to the operator (up to 80 characters).
///   Omitted when `null`.
/// - [payload]: Type-specific body.
///
/// Generated:
/// - `toJson` method via Freezed/JsonSerializable.
@Freezed(
  toJson: true,
  fromJson: false,
  copyWith: false,
  map: FreezedMapOptions.none,
  when: FreezedWhenOptions.none,
)
abstract class CardRequestModel with _$CardRequestModel {
  const factory CardRequestModel._build({
    required String referenceId,
    required TefIPCardType type,
    @JsonKey(includeIfNull: false) String? description,
    required Map<String, dynamic> payload,
  }) = _CardRequestModel;

  /// Payment order charged by the operator.
  ///
  /// Throws [ArgumentError] when [CardPaymentPayloadModel.installmentType]
  /// is not [TefIPInstallmentType.single] and no payment type is given:
  /// installments require `tPag`.
  factory CardRequestModel.payment({
    required String referenceId,
    String? description,
    required CardPaymentPayloadModel payload,
  }) {
    final isInstallment =
        payload.installmentType != TefIPInstallmentType.single;
    if (isInstallment && payload.type == null) {
      throw ArgumentError.value(
        payload.type,
        'payload.type',
        'tPag is required when installmentType is seller or buyer',
      );
    }
    final amount = TefIPMoney.toChargeAmount(payload.amount, 'payload.amount');
    return CardRequestModel._build(
      referenceId: referenceId,
      type: TefIPCardType.payment,
      description: description,
      payload: {..._deepCopy(payload.toJson()), 'amount': amount},
    );
  }

  /// Reversal of the payment order identified by [cardReferenceId].
  factory CardRequestModel.reversalByCard({
    required String referenceId,
    String? description,
    required String cardReferenceId,
  }) => CardRequestModel._build(
    referenceId: referenceId,
    type: TefIPCardType.reversal,
    description: description,
    payload: {'cardReferenceId': cardReferenceId},
  );

  /// Reversal of the transaction identified by [transactionReferenceId].
  factory CardRequestModel.reversalByTransaction({
    required String referenceId,
    String? description,
    required String transactionReferenceId,
  }) => CardRequestModel._build(
    referenceId: referenceId,
    type: TefIPCardType.reversal,
    description: description,
    payload: {'transactionReferenceId': transactionReferenceId},
  );

  /// Prints structured text, with the same [content] as `/print/text`.
  factory CardRequestModel.printText({
    required String referenceId,
    String? description,
    required List<Map<String, dynamic>> content,
  }) => CardRequestModel._build(
    referenceId: referenceId,
    type: TefIPCardType.printText,
    description: description,
    payload: _deepCopy({'content': content}),
  );

  /// Prints a base64 [image].
  factory CardRequestModel.printImage({
    required String referenceId,
    String? description,
    required String image,
  }) => CardRequestModel._build(
    referenceId: referenceId,
    type: TefIPCardType.printImage,
    description: description,
    payload: {'image': image},
  );

  /// Prints an NFC-e/DANFE [xml].
  factory CardRequestModel.printXml({
    required String referenceId,
    String? description,
    required String xml,
  }) => CardRequestModel._build(
    referenceId: referenceId,
    type: TefIPCardType.printXml,
    description: description,
    payload: {'xml': xml},
  );

  /// Prints ACBr formatted [content].
  factory CardRequestModel.printAcbr({
    required String referenceId,
    String? description,
    required String content,
  }) => CardRequestModel._build(
    referenceId: referenceId,
    type: TefIPCardType.printAcbr,
    description: description,
    payload: {'content': content},
  );

  /// Asks the operator a single question, as in `/ask`.
  factory CardRequestModel.ask({
    required String referenceId,
    String? description,
    required AskSingleQuestionRequestModel payload,
  }) => CardRequestModel._build(
    referenceId: referenceId,
    type: TefIPCardType.ask,
    description: description,
    payload: payload.toJson(),
  );

  /// Asks the operator a multi-question form, as in `/ask/form`.
  factory CardRequestModel.askForm({
    required String referenceId,
    String? description,
    required AskFormRequestModel payload,
  }) => CardRequestModel._build(
    referenceId: referenceId,
    type: TefIPCardType.askForm,
    description: description,
    payload: payload.toJson(),
  );

  /// Shows a local notification, as in `/notification`.
  factory CardRequestModel.notification({
    required String referenceId,
    String? description,
    required NotificationRequestModel payload,
  }) => CardRequestModel._build(
    referenceId: referenceId,
    type: TefIPCardType.notification,
    description: description,
    payload: payload.toJson(),
  );

  /// Shows formatted text on the display, as in `/display/text`.
  factory CardRequestModel.displayText({
    required String referenceId,
    String? description,
    required DisplayTextRequestModel payload,
  }) => CardRequestModel._build(
    referenceId: referenceId,
    type: TefIPCardType.displayText,
    description: description,
    payload: _deepCopy(payload.toJson()),
  );

  /// Shows an image from a URL or base64 on the display, as in
  /// `/display/image`.
  factory CardRequestModel.displayImage({
    required String referenceId,
    String? description,
    required DisplayImageRequestModel payload,
  }) => CardRequestModel._build(
    referenceId: referenceId,
    type: TefIPCardType.displayImage,
    description: description,
    payload: payload.toJson(),
  );

  /// Copies [json] and every nested list and map, so changing what the
  /// caller passed in never changes the body of a resend.
  static Map<String, dynamic> _deepCopy(Map<String, dynamic> json) =>
      jsonDecode(jsonEncode(json)) as Map<String, dynamic>;
}
