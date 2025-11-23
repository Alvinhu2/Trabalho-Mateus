import 'package:flutter/material.dart';
import 'tela_lista_tarefas.dart';
import 'tela_login.dart';

class TelaCalendario extends StatefulWidget {
  final String nomeUsuario;

  const TelaCalendario({Key? key, required this.nomeUsuario}) : super(key: key);

  @override
  _TelaCalendarioState createState() => _TelaCalendarioState();
}

class _TelaCalendarioState extends State<TelaCalendario> {
  DateTime _dataAtual = DateTime.now();
  DateTime _dataSelecionada = DateTime.now();

  // [Métodos _gerarDiasCalendario, _mesAnterior, _proximoMes, etc...]
  // MANTER OS MESMOS MÉTODOS DO CÓDIGO ANTERIOR, APENAS ATUALIZAR O BUILD

  @override
  Widget build(BuildContext context) {
    final diasCalendario = _gerarDiasCalendario();
    final diasSemana = ['DOM', 'SEG', 'TER', 'QUA', 'QUI', 'SEX', 'SÁB'];

    return Scaffold(
      backgroundColor: Color(0xFF0A0A0A),
      body: Stack(
        children: [
          // Fundo cyber
          _buildCyberBackground(),

          Column(
            children: [
              // Header Cyber
              Container(
                padding: EdgeInsets.only(
                  top: 60,
                  left: 24,
                  right: 24,
                  bottom: 30,
                ),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(0xFF00F5FF).withOpacity(0.1),
                      Color(0xFFFF0080).withOpacity(0.1),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  border: Border(
                    bottom: BorderSide(
                      color: Color(0xFF00F5FF).withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'CYBER CALENDAR',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFF00F5FF),
                            letterSpacing: 2,
                            shadows: [
                              Shadow(blurRadius: 10, color: Color(0xFF00F5FF)),
                            ],
                          ),
                        ),
                        Row(
                          children: [
                            _CyberIconButton(
                              icon: Icons.today,
                              onPressed: _voltarParaDataAtual,
                              color: Color(0xFF00FF88),
                            ),
                            SizedBox(width: 10),
                            _CyberIconButton(
                              icon: Icons.logout,
                              onPressed: _sairParaLogin,
                              color: Color(0xFFFF0080),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    Text(
                      'USUÁRIO: ${widget.nomeUsuario.toUpperCase()}',
                      style: TextStyle(
                        fontSize: 16,
                        color: Color(0xFF00FF88),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),

              // Controles de navegação Cyber
              Container(
                margin: EdgeInsets.all(20),
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Color(0xFF1A1A1A).withOpacity(0.8),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Color(0xFF00F5FF).withOpacity(0.3),
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0xFF00F5FF).withOpacity(0.1),
                      blurRadius: 20,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _CyberNavButton(
                      icon: Icons.arrow_back_ios,
                      onPressed: _mesAnterior,
                      color: Color(0xFF00F5FF),
                    ),
                    GestureDetector(
                      onTap: _mostrarSeletorAno,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 25,
                          vertical: 15,
                        ),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0xFF00F5FF), Color(0xFF00FF88)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(25),
                          boxShadow: [
                            BoxShadow(
                              color: Color(0xFF00F5FF).withOpacity(0.4),
                              blurRadius: 15,
                              offset: Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Text(
                          '${_obterNomeMes().toUpperCase()} ${_dataAtual.year}',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: Colors.black,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ),
                    ),
                    _CyberNavButton(
                      icon: Icons.arrow_forward_ios,
                      onPressed: _proximoMes,
                      color: Color(0xFFFF0080),
                    ),
                  ],
                ),
              ),

              // Calendário Cyber
              Expanded(
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 20),
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Color(0xFF1A1A1A).withOpacity(0.6),
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(
                      color: Color(0xFF00F5FF).withOpacity(0.2),
                      width: 1,
                    ),
                  ),
                  child: Column(
                    children: [
                      // Dias da semana
                      GridView.builder(
                        shrinkWrap: true,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 7,
                          childAspectRatio: 1.5,
                        ),
                        itemCount: 7,
                        itemBuilder: (context, index) {
                          return Center(
                            child: Text(
                              diasSemana[index],
                              style: TextStyle(
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF00F5FF),
                                fontSize: 12,
                                letterSpacing: 1,
                              ),
                            ),
                          );
                        },
                      ),

                      SizedBox(height: 15),

                      // Grid de dias
                      Expanded(
                        child: GridView.builder(
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 7,
                                childAspectRatio: 1.2,
                              ),
                          itemCount: diasCalendario.length,
                          itemBuilder: (context, index) {
                            final dia = diasCalendario[index];
                            final ehDiaAtual =
                                dia?.day == DateTime.now().day &&
                                dia?.month == DateTime.now().month &&
                                dia?.year == DateTime.now().year;
                            final ehMesAtual = dia?.month == _dataAtual.month;
                            final ehSelecionado =
                                dia?.day == _dataSelecionada.day &&
                                dia?.month == _dataSelecionada.month &&
                                dia?.year == _dataSelecionada.year;

                            return GestureDetector(
                              onTap: dia != null
                                  ? () {
                                      setState(() {
                                        _dataSelecionada = dia;
                                      });
                                      Navigator.push(
                                        context,
                                        PageRouteBuilder(
                                          pageBuilder: (_, __, ___) =>
                                              TelaListaTarefas(
                                                dataSelecionada: dia,
                                                nomeUsuario: widget.nomeUsuario,
                                              ),
                                          transitionsBuilder:
                                              (_, animation, __, child) {
                                                return RotationTransition(
                                                  turns: animation,
                                                  child: child,
                                                );
                                              },
                                        ),
                                      );
                                    }
                                  : null,
                              child: Container(
                                margin: EdgeInsets.all(3),
                                decoration: BoxDecoration(
                                  color: ehSelecionado
                                      ? Color(0xFF00F5FF)
                                      : (ehDiaAtual
                                            ? Color(0xFFFF0080).withOpacity(0.3)
                                            : Colors.transparent),
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: ehMesAtual
                                        ? (ehDiaAtual
                                              ? Color(0xFF00FF88)
                                              : Color(
                                                  0xFF00F5FF,
                                                ).withOpacity(0.3))
                                        : Colors.grey.withOpacity(0.1),
                                    width: ehDiaAtual ? 2 : 1,
                                  ),
                                  boxShadow: ehSelecionado
                                      ? [
                                          BoxShadow(
                                            color: Color(
                                              0xFF00F5FF,
                                            ).withOpacity(0.5),
                                            blurRadius: 10,
                                            spreadRadius: 2,
                                          ),
                                        ]
                                      : [],
                                ),
                                child: Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        dia?.day.toString() ?? '',
                                        style: TextStyle(
                                          color: ehMesAtual
                                              ? (ehSelecionado
                                                    ? Colors.black
                                                    : (ehDiaAtual
                                                          ? Color(0xFF00FF88)
                                                          : Colors.white))
                                              : Colors.grey.withOpacity(0.5),
                                          fontWeight:
                                              (ehDiaAtual || ehSelecionado)
                                              ? FontWeight.w800
                                              : FontWeight.w500,
                                          fontSize: ehSelecionado ? 16 : 14,
                                        ),
                                      ),
                                      if (ehMesAtual &&
                                          dia != null &&
                                          dia.day % 7 == 0)
                                        Container(
                                          margin: EdgeInsets.only(top: 2),
                                          width: 4,
                                          height: 4,
                                          decoration: BoxDecoration(
                                            color: Color(0xFFFF0080),
                                            shape: BoxShape.circle,
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCyberBackground() {
    return Stack(
      children: [
        Positioned(
          top: -100,
          right: -100,
          child: Container(
            width: 300,
            height: 300,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  Color(0xFF00F5FF).withOpacity(0.1),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  // [MANTER TODOS OS OUTROS MÉTODOS EXISTENTES]
  List<DateTime?> _gerarDiasCalendario() {
    final primeiroDiaMes = DateTime(_dataAtual.year, _dataAtual.month, 1);
    final ultimoDiaMes = DateTime(_dataAtual.year, _dataAtual.month + 1, 0);

    List<DateTime?> dias = [];

    int diasMesAnterior = primeiroDiaMes.weekday - 1;
    for (int i = diasMesAnterior - 1; i >= 0; i--) {
      dias.add(
        DateTime(_dataAtual.year, _dataAtual.month - 1, ultimoDiaMes.day - i),
      );
    }

    for (int i = 1; i <= ultimoDiaMes.day; i++) {
      dias.add(DateTime(_dataAtual.year, _dataAtual.month, i));
    }

    int diasRestantes = 42 - dias.length;
    for (int i = 1; i <= diasRestantes; i++) {
      dias.add(DateTime(_dataAtual.year, _dataAtual.month + 1, i));
    }

    return dias;
  }

  void _mesAnterior() {
    setState(() {
      _dataAtual = DateTime(_dataAtual.year, _dataAtual.month - 1, 1);
    });
  }

  void _proximoMes() {
    setState(() {
      _dataAtual = DateTime(_dataAtual.year, _dataAtual.month + 1, 1);
    });
  }

  void _voltarParaDataAtual() {
    setState(() {
      _dataAtual = DateTime.now();
      _dataSelecionada = DateTime.now();
    });
  }

  void _sairParaLogin() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => TelaLogin()),
      (route) => false,
    );
  }

  String _obterNomeMes() {
    List<String> meses = [
      'JANEIRO',
      'FEVEREIRO',
      'MARÇO',
      'ABRIL',
      'MAIO',
      'JUNHO',
      'JULHO',
      'AGOSTO',
      'SETEMBRO',
      'OUTUBRO',
      'NOVEMBRO',
      'DEZEMBRO',
    ];
    return meses[_dataAtual.month - 1];
  }

  void _mostrarSeletorAno() {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: Color(0xFF1A1A1A),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(color: Color(0xFF00F5FF), width: 1),
          ),
          child: Container(
            padding: EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF1A1A1A), Color(0xFF0A0A0A)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'SELECIONAR ANO',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF00F5FF),
                    letterSpacing: 1.5,
                  ),
                ),
                SizedBox(height: 20),
                Container(
                  height: 200,
                  child: ListView.builder(
                    itemCount: 10,
                    itemBuilder: (context, index) {
                      int ano = DateTime.now().year - 2 + index;
                      return ListTile(
                        leading: Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [Color(0xFF00F5FF), Color(0xFF00FF88)],
                            ),
                          ),
                        ),
                        title: Text(
                          ano.toString(),
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: ano == _dataAtual.year
                                ? FontWeight.w800
                                : FontWeight.w500,
                          ),
                        ),
                        trailing: ano == _dataAtual.year
                            ? Icon(Icons.check, color: Color(0xFF00FF88))
                            : null,
                        onTap: () {
                          setState(() {
                            _dataAtual = DateTime(ano, _dataAtual.month, 1);
                          });
                          Navigator.pop(context);
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _CyberIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  final Color color;

  const _CyberIconButton({
    required this.icon,
    required this.onPressed,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 45,
      height: 45,
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.5), width: 1.5),
      ),
      child: IconButton(
        icon: Icon(icon, color: color, size: 20),
        onPressed: onPressed,
      ),
    );
  }
}

class _CyberNavButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  final Color color;

  const _CyberNavButton({
    required this.icon,
    required this.onPressed,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: Color(0xFF0A0A0A),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: color.withOpacity(0.5), width: 2),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.2),
            blurRadius: 10,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: IconButton(
        icon: Icon(icon, color: color, size: 20),
        onPressed: onPressed,
      ),
    );
  }
}
