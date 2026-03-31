import 'package:flutter/material.dart';
import 'package:validatorless/validatorless.dart';
import '../viewmodels/signup_viewmodel.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _formKey = GlobalKey<FormState>();
  final _nomeEC = TextEditingController();
  final _emailEC = TextEditingController();
  final _senhaEC = TextEditingController();
  final _confirmarSenhaEC = TextEditingController();
  final _viewModel = SignupViewModel();

  bool _senhaVisivel = false;
  bool _confirmarVisivel = false;
  bool _carregando = false;

  @override
  void dispose() {
    _nomeEC.dispose();
    _emailEC.dispose();
    _senhaEC.dispose();
    _confirmarSenhaEC.dispose();
    super.dispose();
  }

  Future<void> _cadastrar() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _carregando = true);
    await Future.delayed(const Duration(milliseconds: 400));

    final erro = _viewModel.cadastrar(
      nome: _nomeEC.text.trim(),
      email: _emailEC.text.trim(),
      senha: _senhaEC.text,
    );

    if (!mounted) return;
    setState(() => _carregando = false);

    if (erro != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(erro),
          backgroundColor: Colors.redAccent,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Cadastro realizado com sucesso!'),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: BackButton(color: const Color(0xFF1A73E8)),
        title: const Text(
          'Criar Conta',
          style: TextStyle(
            color: Color(0xFF1A1A2E),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
            child: Column(
              children: [
                const Icon(
                  Icons.person_add_rounded,
                  size: 56,
                  color: Color(0xFF1A73E8),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Crie sua conta',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A1A2E),
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Preencha os dados abaixo',
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
                const SizedBox(height: 28),
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          // Nome
                          TextFormField(
                            controller: _nomeEC,
                            decoration: _inputDecoration(
                              label: 'Nome completo',
                              icon: Icons.person_outline,
                            ),
                            validator: Validatorless.multiple([
                              Validatorless.required('Nome obrigatório'),
                              Validatorless.min(3, 'Mínimo 3 caracteres'),
                            ]),
                          ),
                          const SizedBox(height: 16),
                          // Email
                          TextFormField(
                            controller: _emailEC,
                            keyboardType: TextInputType.emailAddress,
                            decoration: _inputDecoration(
                              label: 'E-mail',
                              icon: Icons.email_outlined,
                            ),
                            validator: Validatorless.multiple([
                              Validatorless.required('E-mail obrigatório'),
                              Validatorless.email('E-mail inválido'),
                            ]),
                          ),
                          const SizedBox(height: 16),
                          // Senha
                          TextFormField(
                            controller: _senhaEC,
                            obscureText: !_senhaVisivel,
                            decoration: _inputDecoration(
                              label: 'Senha',
                              icon: Icons.lock_outline,
                            ).copyWith(
                              suffixIcon: IconButton(
                                icon: Icon(
                                  _senhaVisivel
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                  color: Colors.grey,
                                ),
                                onPressed: () => setState(
                                    () => _senhaVisivel = !_senhaVisivel),
                              ),
                            ),
                            validator: Validatorless.multiple([
                              Validatorless.required('Senha obrigatória'),
                              Validatorless.min(6, 'Mínimo de 6 caracteres'),
                            ]),
                          ),
                          const SizedBox(height: 16),
                          // Confirmar senha
                          TextFormField(
                            controller: _confirmarSenhaEC,
                            obscureText: !_confirmarVisivel,
                            decoration: _inputDecoration(
                              label: 'Confirmar senha',
                              icon: Icons.lock_reset_outlined,
                            ).copyWith(
                              suffixIcon: IconButton(
                                icon: Icon(
                                  _confirmarVisivel
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                  color: Colors.grey,
                                ),
                                onPressed: () => setState(
                                    () => _confirmarVisivel = !_confirmarVisivel),
                              ),
                            ),
                            validator: Validatorless.multiple([
                              Validatorless.required(
                                  'Confirmação obrigatória'),
                              Validatorless.compare(
                                _senhaEC,
                                'As senhas não conferem',
                              ),
                            ]),
                          ),
                          const SizedBox(height: 28),
                          SizedBox(
                            width: double.infinity,
                            height: 48,
                            child: ElevatedButton(
                              onPressed: _carregando ? null : _cadastrar,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF1A73E8),
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: _carregando
                                  ? const SizedBox(
                                      width: 22,
                                      height: 22,
                                      child: CircularProgressIndicator(
                                        color: Colors.white,
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : const Text(
                                      'Cadastrar',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Já tem conta? ',
                      style: TextStyle(color: Colors.grey),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Text(
                        'Entrar',
                        style: TextStyle(
                          color: Color(0xFF1A73E8),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration({
    required String label,
    required IconData icon,
  }) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: const Color(0xFF1A73E8)),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFDDE3F0)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide:
            const BorderSide(color: Color(0xFF1A73E8), width: 2),
      ),
      filled: true,
      fillColor: const Color(0xFFF8FAFF),
    );
  }
}
