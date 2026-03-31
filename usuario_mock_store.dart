import '../models/usuario_model.dart';

class UsuarioMockStore {
  // Singleton
  static final UsuarioMockStore _instance = UsuarioMockStore._internal();
  factory UsuarioMockStore() => _instance;
  UsuarioMockStore._internal();

  final List<UsuarioModel> _usuarios = [
    // Usuários mockados para teste inicial
    UsuarioModel(nome: 'Admin', email: 'admin@email.com', senha: '123456'),
    UsuarioModel(nome: 'João Silva', email: 'joao@email.com', senha: 'senha123'),
  ];

  List<UsuarioModel> get usuarios => List.unmodifiable(_usuarios);

  void adicionar(UsuarioModel usuario) {
    _usuarios.add(usuario);
  }

  bool emailJaCadastrado(String email) {
    return _usuarios.any(
      (u) => u.email.toLowerCase() == email.toLowerCase(),
    );
  }

  UsuarioModel? autenticar(String email, String senha) {
    try {
      return _usuarios.firstWhere(
        (u) =>
            u.email.toLowerCase() == email.toLowerCase() &&
            u.senha == senha,
      );
    } catch (_) {
      return null;
    }
  }
}
