import '../mock/mock_app_data.dart';

/// Interfaz simple para autenticación. Permite cambiar la implementación
/// (mock, API real, etc.) sin tocar la UI.
abstract class AuthRepository {
  Future<bool> authenticate({required String userId, required String password});
}

/// Implementación que usa `MockAppData` como fuente de verdad.
class MockAuthRepository implements AuthRepository {
  MockAuthRepository();

  @override
  Future<bool> authenticate({
    required String userId,
    required String password,
  }) async {
    MockAppData.clearCache();
    final data = await MockAppData.load();
    return userId == data.auth.userId && password == data.auth.password;
  }
}
