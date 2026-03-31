import '../data/usuario_mock_store.dart';
import '../models/usuario_model.dart';

class SignupViewModel {
  final _store = UsuarioMockStore();

  /// Retorna null se ok, ou mensagem de erro
  String? cadastrar({
    required String nome,
    required String email,
    required String senha,
  }) {
    if (_store.emailJaCadastrado(email)) {
      return 'E-mail já cadastrado.';
    }
    _store.adicionar(UsuarioModel(nome: nome, email: email, senha: senha));
    return null;
  }
}
