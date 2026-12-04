import 'dart:convert';
import 'dart:io';
import 'package:dart_tefip/dart_tefip.dart';
import 'dart:typed_data';

void main(List<String> arguments) async {
  final tefIP = TefIP.instance;

  // Get terminal info
  final info = await tefIP.info.get();
  print(info);

  // Get terminal status
  final status = await tefIP.status.get();
  print(status);

  // Retrieve all transactions
  final transactions = await tefIP.transaction.getAll();
  print(transactions);

  if (transactions.isNotEmpty) {
    // Retrieve a specific transaction
    final transaction = await tefIP.transaction.get(
      referenceId: transactions.first.referenceId!,
    );
    print(transaction);
  }

  // Create a new transaction
  final referenceId = DateTime.now().toIso8601String();
  final postTransaction = await tefIP.transaction.post(
    transactionRequest: TransactionRequestModel(
      referenceId: referenceId,
      type: TefIPTransactionType.pix,
      amount: 777,
    ),
    callerName: 'Caixa Loja 1',
  );
  print(postTransaction);

  // Perform a reversal
  final reversalTransaction = await tefIP.reversal.post(
    referenceId: referenceId,
    callerName: 'Caixa Loja 1',
  );
  print(reversalTransaction);

  // Verify transaction after reversal
  final revertedTransaction = await tefIP.transaction.get(
    referenceId: referenceId,
  );
  print(revertedTransaction);
  print(revertedTransaction.chargeOrigin);
  print(revertedTransaction.cancelledAt);

  // Print an image
  final printImageResult = await tefIP.printImage.post(
    imageData: await _imageFromPathToBytes('assets/example.png'),
  );
  print(printImageResult);

  // Print text
  final printTextResult = await tefIP.printText.post(
    text: List<Map<String, dynamic>>.from(
      await _jsonFromPath('assets/print_text_example.json'),
    ),
  );
  print(printTextResult);

  // Print XML
  final printXmlResult = await tefIP.printXml.post(
    xml: await _xmlFromPath('assets/example.xml'),
  );
  print(printXmlResult);

  // Print ACBr
  final printAcbrResult = await tefIP.printAcbr.post(
    content: await _xmlFromPath('assets/example_acbr.txt'),
  );
  print(printAcbrResult);

  // Display carousel
  final carouselImages = await Future.wait([
    _imageFromPathToBase64('assets/example_carousel1.jpeg'),
    _imageFromPathToBase64('assets/example_carousel2.jpeg'),
    _imageFromPathToBase64('assets/example_carousel3.jpeg'),
  ]);

  final displayCarouselResult = await tefIP.displayCarousel.post(
    displayCarouselRequest: DisplayCarouselRequestModel(
      images: carouselImages,
      intervalMs: 3000,
      transition: TefIPCarouselTransition.fade,
      backgroundColor: 'white',
      showCloseButton: false,
    ),
  );
  print(displayCarouselResult);

  // Clear display
  final displayPopResult = await tefIP.displayPop.post();
  print(displayPopResult);

  // Display a single image
  final displayImageResult = await tefIP.displayImage.post(
    imageData: await _imageFromPathToBytes('assets/example_display.png'),
  );
  print(displayImageResult);

  // Display a single image without the close button
  final displayImageNoCloseButtonResult = await tefIP.displayImage.post(
    imageData: await _imageFromPathToBytes('assets/example_display.png'),
    showCloseButton: false,
  );
  print(displayImageNoCloseButtonResult);

  // Display an image from a base64 string (an http(s) URL also works)
  final displayImageUrlResult = await tefIP.displayImage.postSource(
    request: DisplayImageRequestModel(
      image: await _imageFromPathToBase64('assets/example_display.png'),
    ),
  );
  print(displayImageUrlResult);

  // Display text
  final displayTextResult = await tefIP.displayText.post(
    displayTextRequest: DisplayTextRequestModel(
      content: List<Map<String, dynamic>>.from(
        await _jsonFromPath('assets/display_text_example.json'),
      ),
      backgroundColor: 'white',
      showCloseButton: false,
    ),
  );
  print(displayTextResult);

  // Clear display
  final displayClearResult = await tefIP.displayClear.post();
  print(displayClearResult);

  // Ask a question
  final askParameters = AskParametersModel(
    showCancelButton: true,
  );

  final askResult = await tefIP.ask.post(
    questionRequest: AskSingleQuestionRequestModel(
      parameters: askParameters,
      question: AskQuestionModel(
        type: TefIPQuestionType.text,
      ),
    ),
  );

  print(askResult);

  // Ask form
  final askFormResult = await tefIP.askForm.post(
    form: AskFormRequestModel(
      parameters: askParameters,
      questions: [
        AskQuestionModel(
          type: TefIPQuestionType.text,
        ),
        AskQuestionModel(
          type: TefIPQuestionType.cnpj,
        ),
      ],
    ),
  );
  print(askFormResult);

  // Ask a question
  SuccessResponseModel? askCancelResult;
  tefIP.ask
      .post(
        questionRequest: AskSingleQuestionRequestModel(
          parameters: askParameters,
          question: AskQuestionModel(),
        ),
      )
      .catchError((_) => AnswerModel(id: 0, value: '', displayValue: ''));

  await Future.delayed(Duration(milliseconds: 500));
  askCancelResult = await tefIP.askCancel.post();

  print(askCancelResult);

  // Start a sale
  final saleResult = await tefIP.sale.post(
    request: SaleStartRequestModel(
      customerName: 'Joao da Silva',
      sellerName: 'Maria Souza',
      additionalInfo: 'Mesa 12',
      total: 150.0,
    ),
  );
  print(saleResult);

  // Get a sale
  final coupon = await tefIP.sale.get();

  print(coupon.sale);
  print(coupon.items);
  print(coupon.payments);
  print(coupon.discounts);
  print(coupon.additions);
  print(coupon.summary);

  // Update a sale
  final saleUpdateResult = await tefIP.sale.patch(
    request: SaleStartRequestModel(
      customerName: 'João',
      sellerName: 'Maria',
      additionalInfo: 'Mesa 07',
      total: 120.0,
    ),
  );
  print(saleUpdateResult);

  // Add an item to the sale
  final addItemResult = await tefIP.saleItem.post(
    item: SaleItemModel(
      id: 'ITEM-001',
      code: '7891000100103',
      description: 'Produto Exemplo',
      quantity: 2.0,
      unitPrice: 10.0,
      total: 20.0,
      discount: 10.0,
      addition: 15.0,
    ),
  );
  print(addItemResult);

  // Update an item in the sale
  final updateItemResult = await tefIP.saleItem.patch(
    itemId: 'ITEM-001',
    item: SaleItemModel(
      code: '7891000100103',
      description: 'Produto Exemplo Atualizado',
      quantity: 3.0,
      unitPrice: 10.0,
      total: 30.0,
      discount: 10.0,
      addition: 2.0,
    ),
  );
  print(updateItemResult);

  // Cancel an item in the sale
  final cancelItemResult = await tefIP.saleItem.cancel(
    itemId: 'ITEM-001',
  );
  print(cancelItemResult);

  // Remove an item from the sale
  final deleteItemResult = await tefIP.saleItem.delete(
    itemId: 'ITEM-001',
  );
  print(deleteItemResult);

  // Add a payment to the sale
  final addPaymentResult = await tefIP.salePayment.post(
    payment: SalePaymentModel(
      id: 'PGTO-001',
      type: TefIPSalePaymentType.money,
      description: 'Dinheiro',
      value: 30.0,
    ),
  );
  print(addPaymentResult);

  // Add a payment to the sale
  final updatePaymentResult = await tefIP.salePayment.patch(
    paymentId: 'PGTO-001',
    payment: SalePaymentModel(
      type: TefIPSalePaymentType.money,
      description: 'Dinheiro',
      value: 30.0,
    ),
  );
  print(updatePaymentResult);

  // Remove a payment from the sale
  final deletePaymentResult = await tefIP.salePayment.delete(
    paymentId: 'PGTO-001',
  );
  print(deletePaymentResult);

  // Clear all payments from the sale
  final clearPaymentsResult = await tefIP.salePayment.clear();
  print(clearPaymentsResult);

  // Add a sale discount
  final addDiscountResult = await tefIP.saleDiscount.post(
    discount: SaleDiscountModel(
      id: 'DESC-001',
      description: 'Desconto VIP',
      value: 10.0,
    ),
  );
  print(addDiscountResult);

  // Update a sale discount
  final updateDiscountResult = await tefIP.saleDiscount.patch(
    discountId: 'DESC-001',
    discount: SaleDiscountModel(
      id: 'DESC-001',
      description: 'Desconto VIP Atualizado',
      value: 15.0,
    ),
  );
  print(updateDiscountResult);

  // Remove a sale discount
  final deleteDiscountResult = await tefIP.saleDiscount.delete(
    discountId: 'DESC-001',
  );
  print(deleteDiscountResult);

  // Clear sale discounts
  final clearDiscountsResult = await tefIP.saleDiscount.clear();
  print(clearDiscountsResult);

  // Add a sale addition
  final addAdditionResult = await tefIP.saleAddition.post(
    addition: SaleAdditionModel(
      id: 'TAXA-001',
      description: 'Taxa de serviço',
      value: 5.0,
    ),
  );
  print(addAdditionResult);

  // Update a sale addition
  final updateAdditionResult = await tefIP.saleAddition.patch(
    additionId: 'TAXA-001',
    addition: SaleAdditionModel(
      id: 'TAXA-001',
      description: 'Taxa de serviço Atualizada',
      value: 8.0,
    ),
  );
  print(updateAdditionResult);

  // Remove a sale addition
  final deleteAdditionResult = await tefIP.saleAddition.delete(
    additionId: 'TAXA-001',
  );
  print(deleteAdditionResult);

  // Clear sale additions
  final clearAdditionsResult = await tefIP.saleAddition.clear();
  print(clearAdditionsResult);

  // Clear sale completely
  final clearSaleResult = await tefIP.sale.clear();
  print(clearSaleResult);

  // Finalize the sale
  final finalizeResult = await tefIP.saleFinalize.post(
    params: SaleActionRequestModel(
      message: 'Venda finalizada!',
      showMessage: true,
      messageInterval: 3000,
    ),
  );
  print(finalizeResult);

  // Start a sale
  final saleResult2 = await tefIP.sale.post(
    request: SaleStartRequestModel(
      customerName: 'Joao da Silva',
      sellerName: 'Maria Souza',
      additionalInfo: 'Mesa 12',
    ),
  );
  print(saleResult2);

  // Cancel the sale
  final cancelSaleResult = await tefIP.saleCancel.post(
    params: SaleActionRequestModel(
      message: 'Venda cancelada.',
      showMessage: true,
      messageInterval: 3000,
    ),
  );
  print(cancelSaleResult);

  // Fetch all logs
  final logs = await tefIP.log.getAll();
  print('Total logs: ${logs.length}');
  if (logs.isNotEmpty) print('Latest log: ${logs.first.message}');

  // Fetch logs filtered by level and source
  final errorLogs = await tefIP.log.getAll(
    level: TefIPLogLevel.error,
    source: TefIPLogSource.app,
    limit: 10,
  );
  print('Error logs: ${errorLogs.length}');

  // Download logs as ZIP archive
  final zipBytes = await tefIP.log.downloadZip(
    level: TefIPLogLevel.error,
    limit: 50,
  );
  final zipFile = File('tefip_logs.zip');
  await zipFile.writeAsBytes(zipBytes);
  print('Logs ZIP saved: ${zipFile.path} (${zipBytes.length} bytes)');

  // Stream live logs (SSE) — listens for 5 seconds then cancels
  final logEvents = <LogModel>[];
  final subscription = tefIP.log.stream().listen((log) {
    logEvents.add(log);
    print('Live log [${log.level.name}] ${log.message}');
  });
  await Future.delayed(const Duration(seconds: 5));
  await subscription.cancel();
  print('Stream closed. Received ${logEvents.length} events.');

  // Send a local push notification to the terminal
  final notificationResult = await tefIP.notification.post(
    request: NotificationRequestModel(
      title: 'Venda finalizada',
      message: 'Seu pedido foi processado com sucesso!',
    ),
  );
  print(notificationResult);

  // Queue a payment order for the operator (order queue)
  final cardReferenceId = 'PDV-${DateTime.now().millisecondsSinceEpoch}';
  final order = await tefIP.card.post(
    request: CardRequestModel.payment(
      referenceId: cardReferenceId,
      description: 'Pedido 42',
      payload: CardPaymentPayloadModel(
        amount: 150.0,
        type: TefIPCardPaymentType.credit,
      ),
    ),
  );
  print(order.status);

  // Queue a print order
  final printOrder = await tefIP.card.post(
    request: CardRequestModel.printText(
      referenceId: '$cardReferenceId-print',
      content: List<Map<String, dynamic>>.from(
        await _jsonFromPath('assets/print_text_example.json'),
      ),
    ),
  );
  print(printOrder.type);

  // Query and cancel the pending payment order
  final currentOrder = await tefIP.card.get(referenceId: cardReferenceId);
  print(currentOrder.status);
  final cancelledOrder = await tefIP.card.delete(referenceId: cardReferenceId);
  print(cancelledOrder.status);

  // Restart the terminal (will throw 403 for non-Android/iOS)
  try {
    final restartResult = await tefIP.restart.post();
    print(restartResult);
  } catch (e) {
    print(false);
  }
}

/// Helper function to read XML from path
Future<String> _xmlFromPath(String path) async {
  final file = File(path);
  return await file.readAsString();
}

/// Helper function to read JSON from path
Future<dynamic> _jsonFromPath(String path) async {
  final file = File(path);
  return jsonDecode(await file.readAsString());
}

/// Helper function to read image as bytes
Future<Uint8List> _imageFromPathToBytes(String path) async {
  final file = File(path);
  return await file.readAsBytes();
}

/// Helper function to read image and convert to Base64
Future<String> _imageFromPathToBase64(String path) async {
  return base64Encode(await _imageFromPathToBytes(path));
}
