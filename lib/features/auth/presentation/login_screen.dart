import 'package:flutter/material.dart';

import '../../../core/mock/mock_app_data.dart';
import '../../../core/repositories/auth_repository.dart';
import '../../home/presentation/dashboard_screen.dart';
import 'widgets/auth_logo.dart';
import 'widgets/connection_status_chip.dart';
import 'widgets/login_form_card.dart';
import 'widgets/version_footer.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _userController = TextEditingController();
  final _passwordController = TextEditingController();
  final AuthRepository _authRepo = MockAuthRepository();

  bool _isPasswordHidden = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _userController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final isValid = _formKey.currentState?.validate() ?? false;
    if (!isValid) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final userId = _userController.text.trim();
      final password = _passwordController.text.trim();

      final ok = await _authRepo.authenticate(
        userId: userId,
        password: password,
      );

      if (!mounted) return;

      if (ok) {
        final data = await MockAppData.load();
        if (!mounted) return;
        await Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (_) => DashboardScreen(
              data: data.dashboard,
              userId: userId,
            ),
          ),
        );
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Usuario o contraseña inválidos.')),
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No se pudo validar el acceso: $error')),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const _BackgroundLayer(),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final screenWidth = MediaQuery.sizeOf(context).width;
                final screenHeight = MediaQuery.sizeOf(context).height;
                final compactScale = (screenHeight / 820).clamp(0.78, 1.0);
                final horizontalPadding = screenWidth < 500 ? 18.0 : 32.0;
                final verticalPadding = 16.0 * compactScale;
                final contentWidth =
                    constraints.maxWidth - (horizontalPadding * 2);

                return Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: horizontalPadding,
                    vertical: verticalPadding,
                  ),
                  child: Center(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.center,
                      child: SizedBox(
                        width: contentWidth,
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 560),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              AuthLogo(scale: compactScale),
                              SizedBox(height: 18 * compactScale),
                              LoginFormCard(
                                scale: compactScale,
                                formKey: _formKey,
                                userController: _userController,
                                passwordController: _passwordController,
                                isPasswordHidden: _isPasswordHidden,
                                isLoading: _isLoading,
                                onTogglePasswordVisibility: () {
                                  setState(() {
                                    _isPasswordHidden = !_isPasswordHidden;
                                  });
                                },
                                onSubmit: _submit,
                              ),
                              SizedBox(height: 16 * compactScale),
                              ConnectionStatusChip(
                                scale: compactScale,
                                statusText: 'Estado de conexión:',
                                valueText: 'Online',
                              ),
                              SizedBox(height: 16 * compactScale),
                              VersionFooter(
                                scale: compactScale,
                                versionText: 'v2.4.1 (Build 8902)',
                                noteText: 'Uso Institucional Exclusivo',
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _BackgroundLayer extends StatelessWidget {
  const _BackgroundLayer();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFF9FBFF), Color(0xFFF2F6FC)],
        ),
      ),
      child: Stack(
        children: const [
          Positioned(
            top: -40,
            right: -20,
            child: _SoftBlob(size: 180, color: Color(0x1A0E5DC7)),
          ),
          Positioned(
            bottom: 130,
            left: -50,
            child: _SoftBlob(size: 120, color: Color(0x0F0E5DC7)),
          ),
        ],
      ),
    );
  }
}

class _SoftBlob extends StatelessWidget {
  const _SoftBlob({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
    );
  }
}
