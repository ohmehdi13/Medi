import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../patient/patient_home_screen.dart';
import 'login_patient_screen.dart';

class RegisterPatientScreen extends StatefulWidget {
  const RegisterPatientScreen({super.key});
  @override
  State<RegisterPatientScreen> createState() => _RegisterPatientScreenState();
}

class _RegisterPatientScreenState extends State<RegisterPatientScreen> {
  final _nomController = TextEditingController();
  final _emailController = TextEditingController();
  final _passController = TextEditingController();
  final _dateController = TextEditingController();
  final _tailleController = TextEditingController();
  final _poidsController = TextEditingController();
  String _sexe = 'Homme';
  bool _loading = false;
  bool _obscure = true;

  void _finish() async {
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 800));
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(context,
      MaterialPageRoute(builder: (_) => const PatientHomeScreen()),
      (r) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0D47A1), Color(0xFF1565C0), Color(0xFFF0F4F8)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: [0.0, 0.3, 0.5],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Text('Inscription Patient', style: GoogleFonts.poppins(
                      fontSize: 18, fontWeight: FontWeight.w600, color: Colors.white)),
                  ],
                ),
              ),
              Expanded(
                child: Container(
                  margin: const EdgeInsets.only(top: 8),
                  decoration: const BoxDecoration(
                    color: Color(0xFFF0F4F8),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(32), topRight: Radius.circular(32)),
                  ),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(28),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Créer un compte', style: GoogleFonts.poppins(
                          fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.textDark)),
                        Text('Remplissez vos informations pour commencer', style: GoogleFonts.poppins(
                          fontSize: 13, color: AppColors.textGrey)),
                        const SizedBox(height: 24),

                        // ── Identifiants ──
                        _buildLabel('Nom complet'),
                        TextField(controller: _nomController,
                          decoration: const InputDecoration(
                            hintText: 'Votre nom complet',
                            prefixIcon: Icon(Icons.person_outline, color: AppColors.primary))),
                        const SizedBox(height: 16),
                        _buildLabel('Email'),
                        TextField(controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          decoration: const InputDecoration(
                            hintText: 'votre@email.com',
                            prefixIcon: Icon(Icons.email_outlined, color: AppColors.primary))),
                        const SizedBox(height: 16),
                        _buildLabel('Mot de passe'),
                        TextField(controller: _passController,
                          obscureText: _obscure,
                          decoration: InputDecoration(
                            hintText: 'Créez un mot de passe',
                            prefixIcon: const Icon(Icons.lock_outline, color: AppColors.primary),
                            suffixIcon: IconButton(
                              icon: Icon(_obscure ? Icons.visibility_off : Icons.visibility, color: AppColors.textGrey),
                              onPressed: () => setState(() => _obscure = !_obscure),
                            ),
                          )),
                        const SizedBox(height: 24),

                        // ── Séparateur ──
                        Row(
                          children: [
                            Expanded(child: Divider(color: Colors.grey.shade300)),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 12),
                              child: Text('Informations personnelles', style: GoogleFonts.poppins(
                                fontSize: 12, color: AppColors.textGrey, fontWeight: FontWeight.w500)),
                            ),
                            Expanded(child: Divider(color: Colors.grey.shade300)),
                          ],
                        ),
                        const SizedBox(height: 16),

                        // ── Infos patient ──
                        _buildLabel('Date de naissance'),
                        TextField(controller: _dateController,
                          readOnly: true,
                          onTap: () async {
                            final date = await showDatePicker(
                              context: context,
                              initialDate: DateTime(1990),
                              firstDate: DateTime(1920),
                              lastDate: DateTime.now(),
                            );
                            if (date != null) {
                              _dateController.text =
                                  '${date.day.toString().padLeft(2,'0')}/${date.month.toString().padLeft(2,'0')}/${date.year}';
                            }
                          },
                          decoration: const InputDecoration(
                            hintText: 'JJ/MM/AAAA',
                            prefixIcon: Icon(Icons.calendar_today, color: AppColors.primary))),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                              _buildLabel('Taille (cm)'),
                              TextField(controller: _tailleController,
                                keyboardType: TextInputType.number,
                                decoration: const InputDecoration(
                                  hintText: '170',
                                  prefixIcon: Icon(Icons.height, color: AppColors.primary))),
                            ])),
                            const SizedBox(width: 12),
                            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                              _buildLabel('Poids (kg)'),
                              TextField(controller: _poidsController,
                                keyboardType: TextInputType.number,
                                decoration: const InputDecoration(
                                  hintText: '70',
                                  prefixIcon: Icon(Icons.monitor_weight_outlined, color: AppColors.primary))),
                            ])),
                          ],
                        ),
                        const SizedBox(height: 16),
                        _buildLabel('Sexe'),
                        Row(
                          children: [
                            _SexeButton(label: 'Homme', icon: Icons.male, selected: _sexe == 'Homme',
                              onTap: () => setState(() => _sexe = 'Homme')),
                            const SizedBox(width: 12),
                            _SexeButton(label: 'Femme', icon: Icons.female, selected: _sexe == 'Femme',
                              onTap: () => setState(() => _sexe = 'Femme')),
                          ],
                        ),
                        const SizedBox(height: 32),
                        SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: ElevatedButton(
                            onPressed: _loading ? null : _finish,
                            child: _loading
                                ? const SizedBox(width: 22, height: 22,
                                    child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                                : Text("S'inscrire", style: GoogleFonts.poppins(
                                    fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white)),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text("Déjà un compte ? ", style: GoogleFonts.poppins(
                                color: AppColors.textGrey, fontSize: 13)),
                            GestureDetector(
                              onTap: () => Navigator.pushReplacement(context,
                                MaterialPageRoute(builder: (_) => const LoginPatientScreen())),
                              child: Text("Se connecter", style: GoogleFonts.poppins(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13)),
                            ),
                          ],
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

  Widget _buildLabel(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(text, style: GoogleFonts.poppins(
      fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.textDark)),
  );
}

class _SexeButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;
  const _SexeButton({required this.label, required this.icon, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: selected ? AppColors.primary : Colors.grey.shade300),
        ),
        child: Row(
          children: [
            Icon(icon, color: selected ? Colors.white : AppColors.textGrey, size: 20),
            const SizedBox(width: 8),
            Text(label, style: GoogleFonts.poppins(
              color: selected ? Colors.white : AppColors.textGrey, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }
}
