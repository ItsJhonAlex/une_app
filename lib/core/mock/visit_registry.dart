import 'mock_app_data.dart';

class VisitRegistration {
  const VisitRegistration({
    required this.folio,
    required this.result,
    required this.notes,
    required this.createdAt,
  });

  final String folio;
  final String result;
  final String notes;
  final DateTime createdAt;

  String get status {
    switch (result) {
      case 'Completada':
        return 'Pagado';
      case 'No atendido':
      case 'Reagendada':
      default:
        return 'Pendiente';
    }
  }

  String get badgeLabel {
    return result;
  }

  String get statusTone {
    switch (result) {
      case 'Completada':
        return 'success';
      case 'No atendido':
        return 'warning';
      case 'Reagendada':
        return 'warning';
      default:
        return 'warning';
    }
  }

  String get timeAgo {
    final delta = DateTime.now().difference(createdAt);
    if (delta.inMinutes < 1) return 'Hace un momento';
    if (delta.inMinutes < 60) return 'Hace ${delta.inMinutes} min';
    if (delta.inHours < 24) return 'Hace ${delta.inHours} h';
    return 'Hace ${delta.inDays} d';
  }

  MockRecentItem toRecentItem() {
    return MockRecentItem(
      folio: folio,
      timeAgo: timeAgo,
      status: status,
      statusTone: statusTone,
    );
  }
}

class VisitRegistry {
  static final Map<String, VisitRegistration> _registrations =
      <String, VisitRegistration>{};

  static VisitRegistration? getByFolio(String folio) => _registrations[folio];

  static String? getBadgeLabel(String folio) => _registrations[folio]?.badgeLabel;

  static void upsert(VisitRegistration registration) {
    _registrations[registration.folio] = registration;
  }

  static List<MockRecentItem> mergeRecentItems(List<MockRecentItem> baseItems) {
    final seenFolios = <String>{};
    final merged = <MockRecentItem>[];

    final standaloneRegistrations =
        _registrations.values
            .where((reg) => !baseItems.any((item) => item.folio == reg.folio))
            .toList()
          ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

    for (final reg in standaloneRegistrations) {
      merged.add(reg.toRecentItem());
      seenFolios.add(reg.folio);
    }

    for (final item in baseItems) {
      final registration = _registrations[item.folio];
      merged.add(registration?.toRecentItem() ?? item);
      seenFolios.add(item.folio);
    }

    return merged;
  }
}

String formatVisitDate(DateTime value) {
  final day = value.day.toString().padLeft(2, '0');
  final month = value.month.toString().padLeft(2, '0');
  final year = value.year.toString();
  final hour = value.hour.toString().padLeft(2, '0');
  final minute = value.minute.toString().padLeft(2, '0');
  return '$day/$month/$year $hour:$minute';
}
