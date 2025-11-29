import 'package:flutter/material.dart';

class PagLogin extends StatefulWidget {
  const PagLogin({super.key});

  @override
  State<PagLogin> createState() => _PagLoginState();
}

class _PagLoginState extends State<PagLogin> {
  int screen = 0; 
  // 0 = Tela Escolha
  // 1 = Tela login
  // 2 = Tela registro

  // Text controllers
  final TextEditingController emailCtrl = TextEditingController();
  final TextEditingController passCtrl = TextEditingController();
  final TextEditingController confirmCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF3E3E5B),
      body: Center(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          child: _buildPage(),
        ),
      ),
    );
  }

  // -----------------------------------------
  // PAG ESCOLHA
  // -----------------------------------------
  Widget _buildChoicePage() {
    return Column(
      key: const ValueKey("choice"),
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.nightlight_round, size: 80, color: Colors.white),
        const SizedBox(height: 10),
        const Text("DormirBem",
            style: TextStyle(fontSize: 26, color: Colors.white)),

        const SizedBox(height: 40),

        ElevatedButton(
          onPressed: () => setState(() { screen = 1; }),
          child: const Text("Entrar"),
        ),
        const SizedBox(height: 12),
        ElevatedButton(
          onPressed: () => setState(() { screen = 2; }),
          child: const Text("Registrar"),
        ),
      ],
    );
  }

  // -----------------------------------------
  // PAG LOGIN
  // -----------------------------------------
  Widget _buildLoginPage() {
    bool enabled = emailCtrl.text.isNotEmpty && passCtrl.text.isNotEmpty;

    return Column(
      key: const ValueKey("login"),
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.nightlight_round, size: 80, color: Colors.white),
        const SizedBox(height: 10),
        const Text("DormirBem",
            style: TextStyle(fontSize: 26, color: Colors.white)),
        const SizedBox(height: 40),

        SizedBox(
          width: 260,
          child: TextField(
            controller: emailCtrl,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(
              filled: true,
              fillColor: Colors.white,
              labelText: "Email",
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: 260,
          child: TextField(
            controller: passCtrl,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(
              filled: true,
              fillColor: Colors.white,
              labelText: "Senha",
            ),
            obscureText: true,
          ),
        ),
        const SizedBox(height: 20),

        ElevatedButton(
          onPressed: enabled
          ? () {
            Navigator.pushReplacementNamed(context, "/home");
          }
          : null,
          child: const Text("Entrar"),
        ),

        const SizedBox(height: 20),
        TextButton(
          onPressed: () => setState(() { screen = 0; }),
          child: const Text("Voltar",
              style: TextStyle(color: Colors.white)),
        )
      ],
    );
  }

  // -----------------------------------------
  // PÁG REGISTRO
  // -----------------------------------------
  Widget _buildRegisterPage() {
    bool enabled = emailCtrl.text.isNotEmpty &&
        passCtrl.text.isNotEmpty &&
        confirmCtrl.text.isNotEmpty &&
        passCtrl.text == confirmCtrl.text;

    return Column(
      key: const ValueKey("register"),
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.nightlight_round, size: 80, color: Colors.white),
        const SizedBox(height: 10),
        const Text("DormirBem",
            style: TextStyle(fontSize: 26, color: Colors.white)),
        const SizedBox(height: 40),

        SizedBox(
          width: 260,
          child: TextField(
            controller: emailCtrl,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(
              filled: true,
              fillColor: Colors.white,
              labelText: "Email",
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: 260,
          child: TextField(
            controller: passCtrl,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(
              filled: true,
              fillColor: Colors.white,
              labelText: "Senha",
            ),
            obscureText: true,
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: 260,
          child: TextField(
            controller: confirmCtrl,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(
              filled: true,
              fillColor: Colors.white,
              labelText: "Confirmar Senha",
            ),
            obscureText: true,
          ),
        ),

        const SizedBox(height: 20),

        ElevatedButton(
          onPressed: enabled
              ? () {
                  Navigator.pushReplacementNamed(context, "/home");
                }
              : null,
          child: const Text("Registrar"),
        ),

        const SizedBox(height: 20),
        TextButton(
          onPressed: () => setState(() { screen = 0; }),
          child: const Text("Voltar",
              style: TextStyle(color: Colors.white)),
        )
      ],
    );
  }

  // -----------------------------------------
  // CHOOSE BUILDER
  // -----------------------------------------
  Widget _buildPage() {
    switch (screen) {
      case 1: return _buildLoginPage();
      case 2: return _buildRegisterPage();
      default: return _buildChoicePage();
    }
  }
}