import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:kalori_hesapla/main.dart';
import 'package:kalori_hesapla/services/storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUpAll(() {
    // Testlerde ağ üzerinden font indirmeyi kapat.
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('Kalori AI açılış (splash) ekranıyla yüklenir', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await StorageService.init();
    await initializeDateFormatting('tr_TR', null);

    await tester.pumpWidget(const KaloriHesaplaApp());
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.byType(KaloriHesaplaApp), findsOneWidget);
    expect(find.text('Kalori AI'), findsWidgets);
    expect(
      find.textContaining('hazırlanıyor'),
      findsOneWidget,
    );
  });
}
