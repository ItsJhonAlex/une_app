import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:une_app/core/mock/mock_app_data.dart';
import 'package:une_app/core/utils/pdf_helper.dart';

void main() {
  test('generateInvoicePdf creates a file in provided directory', () async {
    final tempDir = await Directory.systemTemp.createTemp('une_test_pdf');
    final client = MockFolioClient(
      folio: 'TEST100',
      name: 'Test User',
      address: 'Test Address',
      route: 'TestRoute',
      status: 'Pagado',
      statusTone: 'success',
      consumptionKwh: 10,
      rechargeAmount: 0,
      totalToPay: 100,
    );

    final path = await generateInvoicePdf(client, outputDirPath: tempDir.path);
    final file = File(path);
    expect(await file.exists(), isTrue);
    final bytes = await file.length();
    expect(bytes, greaterThan(0));

    // cleanup
    await file.delete();
    await tempDir.delete();
  });
}
