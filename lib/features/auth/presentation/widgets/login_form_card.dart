import 'package:flutter/material.dart';

import 'app_text_field.dart';

class LoginFormCard extends StatelessWidget {
  const LoginFormCard({
    super.key,
    required this.scale,
    required this.formKey,
    required this.userController,
    required this.passwordController,
    required this.isPasswordHidden,
    required this.isLoading,
    required this.onTogglePasswordVisibility,
    required this.onSubmit,
  });

  final double scale;
  final GlobalKey<FormState> formKey;
  final TextEditingController userController;
  final TextEditingController passwordController;
  final bool isPasswordHidden;
  final bool isLoading;
  final VoidCallback onTogglePasswordVisibility;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final cardPadding = EdgeInsets.fromLTRB(
      24 * scale,
      24 * scale,
      24 * scale,
      26 * scale,
    );

    return Container(
      width: double.infinity,
      padding: cardPadding,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24 * scale),
        border: Border.all(color: const Color(0xFFD0D8E8)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Form(
        key: formKey,
        child: AutofillGroup(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppTextField(
                scale: scale,
                controller: userController,
                label: 'Usuario',
                hintText: 'Ingrese su ID de operador',
                icon: Icons.person_rounded,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.next,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Ingrese su usuario';
                  }
                  return null;
                },
              ),
              SizedBox(height: 18 * scale),
              AppTextField(
                scale: scale,
                controller: passwordController,
                label: 'Contraseña',
                hintText: 'Ingrese su contraseña',
                icon: Icons.lock_rounded,
                obscureText: isPasswordHidden,
                textInputAction: TextInputAction.done,
                suffixIcon: IconButton(
                  onPressed: onTogglePasswordVisibility,
                  icon: Icon(
                    isPasswordHidden
                        ? Icons.visibility_rounded
                        : Icons.visibility_off_rounded,
                    color: const Color(0xFF7A859A),
                    size: 22 * scale,
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Ingrese su contraseña';
                  }
                  return null;
                },
              ),
              SizedBox(height: 22 * scale),
              SizedBox(
                height: 62 * scale,
                child: ElevatedButton(
                  onPressed: isLoading ? null : onSubmit,
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 180),
                    child: isLoading
                        ? SizedBox(
                            key: const ValueKey('loading'),
                            height: 24 * scale,
                            width: 24 * scale,
                            child: const CircularProgressIndicator(
                              strokeWidth: 2.6,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Colors.white,
                              ),
                            ),
                          )
                        : Row(
                            key: const ValueKey('label'),
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Entrar',
                                style: TextStyle(fontSize: 18 * scale),
                              ),
                              SizedBox(width: 14 * scale),
                              Icon(
                                Icons.arrow_forward_rounded,
                                size: 24 * scale,
                              ),
                            ],
                          ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
