import 'package:flutter/material.dart';
import 'tela_calendario.dart';

class TelaLogin extends StatefulWidget {
  @override
  _TelaLoginState createState() => _TelaLoginState();
}

class _TelaLoginState extends State<TelaLogin> {
  bool _ehLogin = true;
  final _controladorEmail = TextEditingController();
  final _controladorSenha = TextEditingController();
  final _controladorNome = TextEditingController();

  void _efetuarLoginOuCadastro() {
    if (_ehLogin) {
      if (_controladorEmail.text.isNotEmpty &&
          _controladorSenha.text.isNotEmpty) {
        String nome = _controladorEmail.text.split('@').first;
        Navigator.pushReplacement(
          context,
          PageRouteBuilder(
            pageBuilder: (_, __, ___) => TelaCalendario(nomeUsuario: nome),
            transitionDuration: Duration(milliseconds: 800),
            transitionsBuilder: (_, animation, __, child) {
              return SlideTransition(
                position:
                    Tween<Offset>(
                      begin: Offset(1.0, 0.0),
                      end: Offset.zero,
                    ).animate(
                      CurvedAnimation(
                        parent: animation,
                        curve: Curves.easeInOutBack,
                      ),
                    ),
                child: child,
              );
            },
          ),
        );
      }
    } else {
      if (_controladorNome.text.isNotEmpty &&
          _controladorEmail.text.isNotEmpty &&
          _controladorSenha.text.isNotEmpty) {
        Navigator.pushReplacement(
          context,
          PageRouteBuilder(
            pageBuilder: (_, __, ___) =>
                TelaCalendario(nomeUsuario: _controladorNome.text),
            transitionDuration: Duration(milliseconds: 800),
            transitionsBuilder: (_, animation, __, child) {
              return FadeTransition(
                opacity: animation,
                child: ScaleTransition(scale: animation, child: child),
              );
            },
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0A0A0A),
      body: Stack(
        children: [
          // Efeitos de fundo cyber
          _buildBackgroundEffects(),

          SingleChildScrollView(
            child: Container(
              height: MediaQuery.of(context).size.height,
              padding: EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Header Cyber
                  _buildCyberHeader(),

                  SizedBox(height: 30),

                  // Card do formulário
                  _buildCyberForm(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBackgroundEffects() {
    return Stack(
      children: [
        // Linhas de grade
        Positioned.fill(child: CustomPaint(painter: _GridPainter())),
        // Partículas animadas
        Positioned(
          top: 100,
          left: 50,
          child: _AnimatedParticle(color: Color(0xFF00F5FF)),
        ),
        Positioned(
          bottom: 200,
          right: 80,
          child: _AnimatedParticle(color: Color(0xFFFF0080)),
        ),
      ],
    );
  }

  Widget _buildCyberHeader() {
    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Color(0xFF00F5FF), width: 2),
            boxShadow: [
              BoxShadow(
                color: Color(0xFF00F5FF).withOpacity(0.4),
                blurRadius: 15,
                spreadRadius: 1,
              ),
            ],
          ),
          child: Icon(Icons.biotech, color: Color(0xFF00F5FF), size: 40),
        ),
        SizedBox(height: 15),
        Text(
          'CYBER TASK',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w900,
            color: Colors.white,
            letterSpacing: 2,
            shadows: [Shadow(blurRadius: 8, color: Color(0xFF00F5FF))],
          ),
        ),
        SizedBox(height: 5),
      ],
    );
  }

  Widget _buildCyberForm() {
    return AnimatedContainer(
      duration: Duration(milliseconds: 500),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Color(0xFF1A1A1A).withOpacity(0.9),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Color(0xFF00F5FF).withOpacity(0.3), width: 1),
        boxShadow: [
          BoxShadow(
            color: Color(0xFF00F5FF).withOpacity(0.1),
            blurRadius: 20,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            _ehLogin ? 'ACESSO' : 'CADASTRO',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: Color(0xFF00F5FF),
              letterSpacing: 1.2,
            ),
          ),
          SizedBox(height: 20),

          // Campo Nome (apenas cadastro)
          if (!_ehLogin) ...[
            _CyberTextField(
              controller: _controladorNome,
              hintText: 'Nome de usuário',
              icone: Icons.person_outline,
              cor: Color(0xFF00FF88),
            ),
            SizedBox(height: 15),
          ],

          // Campo Email
          _CyberTextField(
            controller: _controladorEmail,
            hintText: 'email@cyber.com',
            icone: Icons.email_outlined,
            cor: Color(0xFF00F5FF),
          ),
          SizedBox(height: 15),

          // Campo Senha
          _CyberTextField(
            controller: _controladorSenha,
            hintText: 'Senha de acesso',
            icone: Icons.lock_outline,
            cor: Color(0xFFFF0080),
            isSenha: true,
          ),
          SizedBox(height: 25),

          // Botão cyber
          Container(
            width: double.infinity,
            height: 55,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF00F5FF), Color(0xFF00FF88)],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Color(0xFF00F5FF).withOpacity(0.4),
                  blurRadius: 10,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: ElevatedButton(
              onPressed: _efetuarLoginOuCadastro,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                _ehLogin ? 'ENTRAR' : 'CRIAR CONTA',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: Colors.black,
                ),
              ),
            ),
          ),

          SizedBox(height: 15),

          // Alternar entre Login/Cadastro
          TextButton(
            onPressed: () {
              setState(() {
                _ehLogin = !_ehLogin;
              });
            },
            child: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: _ehLogin ? 'Novo no sistema? ' : 'Já tem acesso? ',
                    style: TextStyle(color: Colors.grey[400], fontSize: 14),
                  ),
                  TextSpan(
                    text: _ehLogin ? 'CRIAR CONTA' : 'FAZER LOGIN',
                    style: TextStyle(
                      color: Color(0xFFFF0080),
                      fontWeight: FontWeight.w800,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _controladorEmail.dispose();
    _controladorSenha.dispose();
    _controladorNome.dispose();
    super.dispose();
  }
}

class _CyberTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final IconData icone;
  final Color cor;
  final bool isSenha;

  const _CyberTextField({
    required this.controller,
    required this.hintText,
    required this.icone,
    required this.cor,
    this.isSenha = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xFF0A0A0A),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: cor.withOpacity(0.5), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: cor.withOpacity(0.1),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        obscureText: isSenha,
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w500,
          fontSize: 14,
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(color: Colors.grey[600], fontSize: 14),
          border: InputBorder.none,
          contentPadding: EdgeInsets.all(16),
          prefixIcon: Container(
            margin: EdgeInsets.only(left: 12, right: 8),
            child: Icon(icone, color: cor, size: 20),
          ),
        ),
      ),
    );
  }
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Color(0xFF00F5FF).withOpacity(0.03)
      ..strokeWidth = 0.5;

    // Linhas horizontais
    for (double i = 0; i < size.height; i += 25) {
      canvas.drawLine(Offset(0, i), Offset(size.width, i), paint);
    }

    // Linhas verticais
    for (double i = 0; i < size.width; i += 25) {
      canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _AnimatedParticle extends StatefulWidget {
  final Color color;

  const _AnimatedParticle({required this.color});

  @override
  __AnimatedParticleState createState() => __AnimatedParticleState();
}

class __AnimatedParticleState extends State<_AnimatedParticle>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Container(
          width: 6,
          height: 6,
          decoration: BoxDecoration(
            color: widget.color,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: widget.color.withOpacity(_controller.value * 0.5),
                blurRadius: 8,
                spreadRadius: 1,
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
