import 'package:flutter/material.dart';

import '../services/storage_service.dart';
import '../theme/app_theme.dart';
import '../widgets/brand_mark.dart';
import 'home_screen.dart';

/// Giriş ekranı: selamlama, e-posta/şifre formu, sosyal alternatifler.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _obscure = true;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    await StorageService.markWelcomeSeen();
    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const HomeScreen()),
      (route) => false,
    );
  }

  void _socialLogin(String provider) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$provider ile giriş yakında eklenecek.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFF3DA), AppTheme.cream, AppTheme.cream],
            stops: [0.0, 0.3, 1.0],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Üst geri + marka ──
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () => Navigator.maybePop(context),
                      borderRadius: BorderRadius.circular(999),
                      child: Container(
                        width: 44,
                        height: 44,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppTheme.card,
                          shape: BoxShape.circle,
                          border: Border.all(color: AppTheme.outline),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF4A3B22).withValues(
                                alpha: 0.06,
                              ),
                              blurRadius: 10,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.arrow_back_rounded,
                          color: AppTheme.textPrimary,
                          size: 22,
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        const BrandMark(size: 30, showGlow: false),
                        const SizedBox(width: 8),
                        Text(
                          'Kalori AI',
                          style: AppTheme.title(
                            size: 16,
                            weight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 28),

                // ── Selamlama ──
                Text(
                  'Tekrar hoş geldin.',
                  style: AppTheme.display(size: 30, letterSpacing: -0.5),
                ),
                const SizedBox(height: 8),
                Text(
                  'Günlük kalori hedefine ve öğün geçmişine ulaşmak için giriş yap.',
                  style: AppTheme.body(
                    size: 14,
                    height: 1.5,
                    color: AppTheme.textSecondary,
                  ),
                ),

                const SizedBox(height: 24),

                // ── Form kartı ──
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: AppTheme.card,
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(
                      color: AppTheme.outline.withValues(alpha: 0.4),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF4A3B22).withValues(alpha: 0.06),
                        blurRadius: 24,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // E-posta
                        Text(
                          'E-posta',
                          style: AppTheme.label(
                            size: 12,
                            weight: FontWeight.w600,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 6),
                        TextFormField(
                          controller: _emailCtrl,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          style: AppTheme.body(size: 14, color: AppTheme.textPrimary),
                          decoration: const InputDecoration(
                            hintText: 'ornek@kaloriai.com',
                            prefixIcon: Icon(Icons.mail_outline_rounded),
                          ),
                          validator: (v) {
                            final value = v?.trim() ?? '';
                            if (value.isEmpty) return 'E-posta gerekli';
                            if (!value.contains('@')) return 'Geçerli bir e-posta girin';
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),

                        // Şifre
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Şifre',
                              style: AppTheme.label(
                                size: 12,
                                weight: FontWeight.w600,
                                color: AppTheme.textPrimary,
                              ),
                            ),
                            InkWell(
                              onTap: () => ScaffoldMessenger.of(context)
                                  .showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Şifre sıfırlama bağlantısı e-postanıza gönderilecek.',
                                  ),
                                ),
                              ),
                              child: Text(
                                'Şifremi unuttum',
                                style: AppTheme.label(
                                  size: 12,
                                  weight: FontWeight.w600,
                                  color: AppTheme.amberInk,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        TextFormField(
                          controller: _passwordCtrl,
                          obscureText: _obscure,
                          textInputAction: TextInputAction.done,
                          onFieldSubmitted: (_) => _submit(),
                          style: AppTheme.body(size: 14, color: AppTheme.textPrimary),
                          decoration: InputDecoration(
                            hintText: '••••••••',
                            prefixIcon: const Icon(Icons.lock_outline_rounded),
                            suffixIcon: IconButton(
                              icon: Icon(
                                _obscure
                                    ? Icons.visibility_outlined
                                    : Icons.visibility_off_outlined,
                                size: 20,
                              ),
                              onPressed: () => setState(() => _obscure = !_obscure),
                            ),
                          ),
                          validator: (v) =>
                              (v == null || v.isEmpty) ? 'Şifre gerekli' : null,
                        ),
                        const SizedBox(height: 20),

                        // Giriş Yap
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _submit,
                            child: const Text('Giriş Yap'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // ── Ayırıcı ──
                Row(
                  children: [
                    Expanded(
                      child: Container(height: 1, color: AppTheme.outline),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        'veya şununla devam et',
                        style: AppTheme.label(
                          size: 12,
                          weight: FontWeight.w500,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(height: 1, color: AppTheme.outline),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // ── Sosyal ──
                Row(
                  children: [
                    Expanded(
                      child: _SocialButton(
                        icon: Icons.account_circle_outlined,
                        label: 'Google',
                        onTap: () => _socialLogin('Google'),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _SocialButton(
                        icon: Icons.phone_iphone_rounded,
                        label: 'Apple',
                        onTap: () => _socialLogin('Apple'),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // ── Kayıt ol ──
                Center(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Henüz hesabın yok mu?',
                        style: AppTheme.body(
                          size: 14,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                      const SizedBox(width: 4),
                      InkWell(
                        onTap: _submit,
                        child: Text(
                          'Kayıt Ol',
                          style: AppTheme.label(
                            size: 15,
                            weight: FontWeight.w700,
                            color: AppTheme.amberInk,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _SocialButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: AppTheme.card,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: AppTheme.outline),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF4A3B22).withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: AppTheme.textPrimary, size: 20),
            const SizedBox(width: 8),
            Text(
              label,
              style: AppTheme.label(size: 15, weight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
