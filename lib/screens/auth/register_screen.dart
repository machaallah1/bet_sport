import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../config/theme/app_colors.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/common/gradient_button.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nomCtrl = TextEditingController();
  final _prenomCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _telCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  bool _obscure = true;
  String? _error;

  @override
  void dispose() {
    _nomCtrl.dispose(); _prenomCtrl.dispose(); _emailCtrl.dispose();
    _telCtrl.dispose(); _passCtrl.dispose(); _confirmCtrl.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;
    final auth = context.read<AuthProvider>();
    final err = await auth.register(
      nom: _nomCtrl.text.trim(), prenom: _prenomCtrl.text.trim(),
      email: _emailCtrl.text.trim(), telephone: _telCtrl.text.trim(),
      password: _passCtrl.text,
    );
    if (!mounted) return;
    if (err != null) { setState(() => _error = err); }
    else { context.go('/home'); }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const SizedBox(height: 16),
              IconButton(icon: const Icon(Icons.arrow_back_ios, color: Colors.white), onPressed: () => context.pop()),
              const SizedBox(height: 16),
              Text('Créer un compte', style: GoogleFonts.poppins(fontSize: 28, fontWeight: FontWeight.w700, color: Colors.white)),
              const SizedBox(height: 8),
              Text('Rejoignez BetSport et commencez à parier', style: GoogleFonts.inter(fontSize: 14, color: AppColors.textSecondary)),
              const SizedBox(height: 32),
              Form(key: _formKey, child: Column(children: [
                Row(children: [
                  Expanded(child: TextFormField(controller: _prenomCtrl, style: GoogleFonts.inter(color: Colors.white), decoration: InputDecoration(labelText: 'Prénom', labelStyle: GoogleFonts.inter(color: AppColors.textMuted), prefixIcon: const Icon(Icons.person_outline, color: AppColors.textMuted)), validator: (v) => v == null || v.isEmpty ? 'Requis' : null)),
                  const SizedBox(width: 12),
                  Expanded(child: TextFormField(controller: _nomCtrl, style: GoogleFonts.inter(color: Colors.white), decoration: InputDecoration(labelText: 'Nom', labelStyle: GoogleFonts.inter(color: AppColors.textMuted)), validator: (v) => v == null || v.isEmpty ? 'Requis' : null)),
                ]),
                const SizedBox(height: 16),
                TextFormField(controller: _emailCtrl, keyboardType: TextInputType.emailAddress, style: GoogleFonts.inter(color: Colors.white), decoration: InputDecoration(labelText: 'Email', labelStyle: GoogleFonts.inter(color: AppColors.textMuted), prefixIcon: const Icon(Icons.email_outlined, color: AppColors.textMuted)), validator: (v) => v == null || !v.contains('@') ? 'Email invalide' : null),
                const SizedBox(height: 16),
                TextFormField(controller: _telCtrl, keyboardType: TextInputType.phone, style: GoogleFonts.inter(color: Colors.white), decoration: InputDecoration(labelText: 'Téléphone', labelStyle: GoogleFonts.inter(color: AppColors.textMuted), prefixIcon: const Icon(Icons.phone_outlined, color: AppColors.textMuted)), validator: (v) => v == null || v.isEmpty ? 'Requis' : null),
                const SizedBox(height: 16),
                TextFormField(controller: _passCtrl, obscureText: _obscure, style: GoogleFonts.inter(color: Colors.white), decoration: InputDecoration(labelText: 'Mot de passe', labelStyle: GoogleFonts.inter(color: AppColors.textMuted), prefixIcon: const Icon(Icons.lock_outline, color: AppColors.textMuted), suffixIcon: IconButton(icon: Icon(_obscure ? Icons.visibility_off : Icons.visibility, color: AppColors.textMuted), onPressed: () => setState(() => _obscure = !_obscure))), validator: (v) => v == null || v.length < 6 ? 'Min. 6 caractères' : null),
                const SizedBox(height: 16),
                TextFormField(controller: _confirmCtrl, obscureText: true, style: GoogleFonts.inter(color: Colors.white), decoration: InputDecoration(labelText: 'Confirmer mot de passe', labelStyle: GoogleFonts.inter(color: AppColors.textMuted), prefixIcon: const Icon(Icons.lock_outline, color: AppColors.textMuted)), validator: (v) => v != _passCtrl.text ? 'Ne correspond pas' : null),
                if (_error != null) ...[
                  const SizedBox(height: 12),
                  Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: AppColors.error.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(10)), child: Row(children: [const Icon(Icons.error_outline, color: AppColors.error, size: 18), const SizedBox(width: 8), Expanded(child: Text(_error!, style: GoogleFonts.inter(color: AppColors.error, fontSize: 13)))])),
                ],
                const SizedBox(height: 24),
                Consumer<AuthProvider>(builder: (ctx, auth, _) => GradientButton(text: 'Créer mon compte', onPressed: _register, isLoading: auth.isLoading, icon: Icons.person_add)),
              ])),
              const SizedBox(height: 24),
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Text('Déjà un compte ? ', style: GoogleFonts.inter(color: AppColors.textSecondary, fontSize: 14)),
                GestureDetector(onTap: () => context.pop(), child: Text('Se connecter', style: GoogleFonts.inter(color: AppColors.primary, fontSize: 14, fontWeight: FontWeight.w600))),
              ]),
              const SizedBox(height: 32),
            ]),
          ),
        ),
      ),
    );
  }
}
