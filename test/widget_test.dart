import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:une_app/app/une_app.dart';
import 'package:une_app/core/mock/mock_app_data.dart';
import 'package:une_app/features/history/presentation/history_screen.dart';
import 'package:une_app/features/home/presentation/dashboard_screen.dart';
import 'package:une_app/features/search/presentation/consultation_invoice_screen.dart';
import 'package:une_app/features/search/presentation/consultation_overview_screen.dart';

void main() {
  testWidgets('renders login screen', (WidgetTester tester) async {
    await tester.pumpWidget(const UneApp());

    expect(find.text('UNE'), findsOneWidget);
    expect(find.text('Entrar'), findsOneWidget);
  });

  testWidgets('opens consultation overview from dashboard and client detail', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: DashboardScreen(data: _mockDashboardData())),
    );

    await tester.tap(find.text('Consultas'));
    await tester.pumpAndSettle();

    expect(find.text('Vista general'), findsOneWidget);

    await tester.enterText(find.byType(TextField).at(0), '100293');
    await tester.pump();

    await tester.tap(find.text('Roberto Gómez Bolaños'));
    await tester.pumpAndSettle();

    expect(find.text('TOTAL A PAGAR'), findsOneWidget);
  });

  testWidgets('returns to dashboard from consultations home button', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: ConsultationOverviewScreen(dashboardData: _mockDashboardData()),
      ),
    );

    await tester.tap(find.text('Inicio'));
    await tester.pumpAndSettle();

    expect(find.text('Hola, Lector'), findsOneWidget);
  });

  testWidgets('opens profile from dashboard app bar', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: DashboardScreen(
          data: _mockDashboardData(),
          userId: 'usuario_prueba',
        ),
      ),
    );

    await tester.tap(find.byTooltip('Perfil'));
    await tester.pumpAndSettle();

    expect(find.text('Perfil'), findsOneWidget);
    expect(find.text('usuario_prueba'), findsOneWidget);
  });

  testWidgets('opens profile from consultations app bar', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: ConsultationOverviewScreen(
          dashboardData: _mockDashboardData(),
          userId: 'usuario_prueba',
        ),
      ),
    );

    await tester.tap(find.byTooltip('Perfil'));
    await tester.pumpAndSettle();

    expect(find.text('Perfil'), findsOneWidget);
    expect(find.text('usuario_prueba'), findsOneWidget);
  });

  testWidgets('opens profile from history app bar', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: HistoryScreen(
          dashboardData: _mockDashboardData(),
          userId: 'usuario_prueba',
        ),
      ),
    );

    await tester.tap(find.byTooltip('Perfil'));
    await tester.pumpAndSettle();

    expect(find.text('Perfil'), findsOneWidget);
    expect(find.text('usuario_prueba'), findsOneWidget);
  });

  testWidgets('pressing Guardar PDF shows snackbar', (
    WidgetTester tester,
  ) async {
    final data = _mockDashboardData();
    final client = data.folioClients.first;

    // Provide a fake pdf generator that returns a path without touching FS
    Future<String> fakeGen(MockFolioClient c, {String? outputDirPath}) async {
      return '/tmp/fake_factura_${c.folio}.pdf';
    }

    await tester.pumpWidget(
      MaterialApp(
        home: ConsultationInvoiceScreen(
          client: client,
          dashboardData: data,
          pdfGenerator: fakeGen,
        ),
      ),
    );

    await tester.tap(find.text('Guardar PDF'));
    await tester.pumpAndSettle();

    expect(find.byType(SnackBar), findsOneWidget);
    expect(find.textContaining('PDF guardado en'), findsOneWidget);
  });
}

MockDashboardData _mockDashboardData() {
  return MockDashboardData(
    appTitle: 'UNE LECTORES',
    greeting: 'Hola, Lector',
    assignedRouteLabel: 'Ruta asignada:',
    assignedRoute: 'Norte 04',
    pendingClients: 14,
    pendingSubtitle: 'Lecturas faltantes',
    recentTitle: 'Consultas recientes',
    recentItems: [
      MockRecentItem(
        folio: '100293',
        timeAgo: 'Hace 10 min',
        status: 'Pagado',
        statusTone: 'success',
      ),
      MockRecentItem(
        folio: '100290',
        timeAgo: 'Hace 45 min',
        status: 'Mora',
        statusTone: 'danger',
      ),
      MockRecentItem(
        folio: '100299',
        timeAgo: 'Hace 2 horas',
        status: 'Pendiente',
        statusTone: 'warning',
      ),
      MockRecentItem(
        folio: '100292',
        timeAgo: 'Hace 3 horas',
        status: 'Pagado',
        statusTone: 'success',
      ),
      MockRecentItem(
        folio: '100291',
        timeAgo: 'Hace 4 horas',
        status: 'Pendiente',
        statusTone: 'warning',
      ),
    ],
    actions: [
      MockActionCard(title: 'Buscar por folio', icon: 'hash', color: 'blue'),
      MockActionCard(title: 'Buscar por ruta', icon: 'route', color: 'amber'),
    ],
    bottomNav: ['Inicio', 'Consultas', 'Historial'],
    folioClients: [
      MockFolioClient(
        folio: '100293',
        name: 'Roberto Gómez Bolaños',
        address: 'Calle Independencia 405, Int 2. Colonia Centro, C.P. 44100',
        route: 'Norte 04',
        status: 'Pendiente',
        statusTone: 'warning',
        consumptionKwh: 482,
        rechargeAmount: 145.5,
        totalToPay: 1280,
      ),
      MockFolioClient(
        folio: '100290',
        name: 'María Elena Ruiz',
        address: 'Avenida Juárez 128, Colonia Americana, C.P. 44160',
        route: 'Norte 04',
        status: 'Pagado',
        statusTone: 'success',
        consumptionKwh: 318,
        rechargeAmount: 0,
        totalToPay: 860,
      ),
      MockFolioClient(
        folio: '100299',
        name: 'Carlos Alberto Pérez',
        address: 'Calle Morelos 74, Colonia Centro, C.P. 44100',
        route: 'Sur 02',
        status: 'Mora',
        statusTone: 'danger',
        consumptionKwh: 521,
        rechargeAmount: 198,
        totalToPay: 1495,
      ),
      MockFolioClient(
        folio: '100292',
        name: 'Laura Méndez Torres',
        address: 'Privada del Sol 18, Colonia Ladrón de Guevara, C.P. 44600',
        route: 'Centro 01',
        status: 'Pagado',
        statusTone: 'success',
        consumptionKwh: 267,
        rechargeAmount: 0,
        totalToPay: 720,
      ),
      MockFolioClient(
        folio: '100291',
        name: 'Jorge Luis Navarro',
        address: 'Calle Reforma 211, Colonia Chapalita, C.P. 45040',
        route: 'Norte 04',
        status: 'Pendiente',
        statusTone: 'warning',
        consumptionKwh: 401,
        rechargeAmount: 95,
        totalToPay: 1040,
      ),
    ],
  );
}
