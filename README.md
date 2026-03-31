# projeto02 — Flutter App

> Login • Cadastro • Navegação

Aplicativo Flutter com Splash, Login, Cadastro e Home, utilizando dados mockados em memória.

---

## Arquitetura

O projeto segue o padrão **MVVM simplificado**, com separação entre:

```
lib/
├── main.dart                         → Entry point, rotas
└── app/
    ├── models/
    │   └── usuario_model.dart        → Model do usuário (nome, email, senha)
    ├── data/
    │   └── usuario_mock_store.dart   → Singleton com List<UsuarioModel> em memória
    ├── viewmodels/
    │   ├── splash_viewmodel.dart     → Lógica de tempo da splash
    │   ├── login_viewmodel.dart      → Autenticação
    │   └── signup_viewmodel.dart     → Cadastro e validação de duplicidade
    └── views/
        ├── splash_page.dart          → Tela inicial com animação
        ├── login_page.dart           → Formulário de login
        ├── signup_page.dart          → Formulário de cadastro
        └── home_page.dart            → Tela após login
```

---

## Fluxo do app

```
Splash (3s) → Login → [Cadastro → Login] → Home
```

1. **Splash** — exibida por 3 segundos, navega automaticamente para Login
2. **Login** — valida email e senha na lista em memória; erro com SnackBar
3. **Cadastro** — adiciona usuário à lista; valida e impede e-mail duplicado
4. **Home** — exibe nome e e-mail do usuário logado; botão de logout

---

## Dados mockados

Gerenciados pela classe `UsuarioMockStore` (Singleton):

```dart
// Usuários pré-carregados para teste:
email: admin@email.com   senha: 123456
email: joao@email.com    senha: senha123
```

A tela de Cadastro **adiciona** à mesma lista que o Login **consulta**.

---

## Dependências

| Pacote | Uso |
|---|---|
| `flutter` | Framework |
| `validatorless ^1.2.5` | Validação de formulários |
| `cupertino_icons ^1.0.8` | Ícones iOS |

---

## Como rodar

```bash
flutter pub get
flutter run
```

---

## Requisitos atendidos

- ✅ SplashScreen com animação e navegação automática
- ✅ Tela de Login com validação
- ✅ Tela de Cadastro com validação e confirmação de senha
- ✅ Tela Home com ícone e texto centralizado
- ✅ Model `UsuarioModel`
- ✅ `List<UsuarioModel>` em memória via Singleton
- ✅ Compartilhamento de dados entre telas
- ✅ Mensagem de erro no login inválido
- ✅ Mensagem de sucesso no cadastro
- ✅ Arquitetura views / viewmodels / models / data
- ✅ Sem Firebase, banco de dados ou API externa
