import 'dart:convert';

import 'package:flutter/services.dart';

class MockAppData {
  MockAppData({required this.auth, required this.dashboard});

  static Future<MockAppData>? _cachedFuture;

  final MockAuthData auth;
  final MockDashboardData dashboard;

  static Future<MockAppData> load({bool forceReload = false}) {
    if (forceReload) {
      _cachedFuture = null;
    }
    return _cachedFuture ??= _loadInternal();
  }

  static void clearCache() {
    _cachedFuture = null;
  }

  static Future<MockAppData> _loadInternal() async {
    final rawData = await rootBundle.loadString(
      'assets/mock/app_mock_data.json',
    );
    final decoded = jsonDecode(rawData) as Map<String, dynamic>;
    return MockAppData.fromJson(decoded);
  }

  factory MockAppData.fromJson(Map<String, dynamic> json) {
    return MockAppData(
      auth: MockAuthData.fromJson(json['auth'] as Map<String, dynamic>),
      dashboard: MockDashboardData.fromJson(
        json['dashboard'] as Map<String, dynamic>,
      ),
    );
  }
}

class MockAuthData {
  MockAuthData({required this.userId, required this.password});

  final String userId;
  final String password;

  factory MockAuthData.fromJson(Map<String, dynamic> json) {
    return MockAuthData(
      userId: (json['userId'] as String?) ?? 'usuario_prueba',
      password: (json['password'] as String?) ?? 'UneApp2026!',
    );
  }
}

class MockDashboardData {
  MockDashboardData({
    required this.appTitle,
    required this.greeting,
    required this.assignedRouteLabel,
    required this.assignedRoute,
    required this.pendingClients,
    required this.pendingSubtitle,
    required this.recentTitle,
    required this.recentItems,
    required this.actions,
    required this.bottomNav,
    required this.folioClients,
  });

  final String appTitle;
  final String greeting;
  final String assignedRouteLabel;
  final String assignedRoute;
  final int pendingClients;
  final String pendingSubtitle;
  final String recentTitle;
  final List<MockRecentItem> recentItems;
  final List<MockActionCard> actions;
  final List<String> bottomNav;
  final List<MockFolioClient> folioClients;

  factory MockDashboardData.fromJson(Map<String, dynamic> json) {
    return MockDashboardData(
      appTitle: json['appTitle'] as String? ?? '',
      greeting: json['greeting'] as String? ?? '',
      assignedRouteLabel: json['assignedRouteLabel'] as String? ?? '',
      assignedRoute: json['assignedRoute'] as String? ?? '',
      pendingClients: json['pendingClients'] as int? ?? 0,
      pendingSubtitle: json['pendingSubtitle'] as String? ?? '',
      recentTitle: json['recentTitle'] as String? ?? '',
      recentItems:
          (json['recentItems'] as List<dynamic>?)
              ?.cast<Map<String, dynamic>>()
              .map(MockRecentItem.fromJson)
              .toList() ??
          [],
      actions:
          (json['actions'] as List<dynamic>?)
              ?.cast<Map<String, dynamic>>()
              .map(MockActionCard.fromJson)
              .toList() ??
          [],
      bottomNav:
          (json['bottomNav'] as List<dynamic>?)?.cast<String>().toList() ?? [],
      folioClients:
          (json['folioClients'] as List<dynamic>?)
              ?.cast<Map<String, dynamic>>()
              .map(MockFolioClient.fromJson)
              .toList() ??
          [],
    );
  }
}

class MockFolioClient {
  MockFolioClient({
    required this.folio,
    required this.name,
    required this.address,
    required this.route,
    required this.status,
    required this.statusTone,
    required this.consumptionKwh,
    required this.rechargeAmount,
    required this.totalToPay,
  });

  final String folio;
  final String name;
  final String address;
  final String route;
  final String status;
  final String statusTone;
  final int consumptionKwh;
  final double rechargeAmount;
  final double totalToPay;

  factory MockFolioClient.fromJson(Map<String, dynamic> json) {
    return MockFolioClient(
      folio: json['folio'] as String? ?? '',
      name: json['name'] as String? ?? '',
      address: json['address'] as String? ?? '',
      route: json['route'] as String? ?? '',
      status: json['status'] as String? ?? '',
      statusTone: json['statusTone'] as String? ?? 'success',
      consumptionKwh: json['consumptionKwh'] as int? ?? 0,
      rechargeAmount: ((json['rechargeAmount'] as num?) ?? 0).toDouble(),
      totalToPay: ((json['totalToPay'] as num?) ?? 0).toDouble(),
    );
  }
}

class MockRecentItem {
  MockRecentItem({
    required this.folio,
    required this.timeAgo,
    required this.status,
    required this.statusTone,
  });

  final String folio;
  final String timeAgo;
  final String status;
  final String statusTone;

  factory MockRecentItem.fromJson(Map<String, dynamic> json) {
    return MockRecentItem(
      folio: json['folio'] as String? ?? '',
      timeAgo: json['timeAgo'] as String? ?? '',
      status: json['status'] as String? ?? '',
      statusTone: json['statusTone'] as String? ?? 'success',
    );
  }
}

class MockActionCard {
  MockActionCard({
    required this.title,
    required this.icon,
    required this.color,
  });

  final String title;
  final String icon;
  final String color;

  factory MockActionCard.fromJson(Map<String, dynamic> json) {
    return MockActionCard(
      title: json['title'] as String? ?? '',
      icon: json['icon'] as String? ?? '',
      color: json['color'] as String? ?? '',
    );
  }
}
