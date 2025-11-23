import 'package:flutter/material.dart';

class Tarefa {
  String id;
  String titulo;
  bool concluida;
  DateTime data;

  Tarefa({
    required this.id,
    required this.titulo,
    required this.concluida,
    required this.data,
  });
}

class TelaListaTarefas extends StatefulWidget {
  final DateTime dataSelecionada;
  final String nomeUsuario;

  const TelaListaTarefas({
    Key? key,
    required this.dataSelecionada,
    required this.nomeUsuario,
  }) : super(key: key);

  @override
  _TelaListaTarefasState createState() => _TelaListaTarefasState();
}

class _TelaListaTarefasState extends State<TelaListaTarefas> {
  List<Tarefa> _tarefas = [];

  @override
  void initState() {
    super.initState();
    _tarefas = [];
  }

  // [MANTER TODOS OS MÉTODOS DE GESTÃO DE TAREFAS]
  void _ordenarTarefas() {
    setState(() {
      _tarefas.sort((a, b) {
        if (a.concluida == b.concluida) {
          return a.titulo.compareTo(b.titulo);
        }
        return a.concluida ? 1 : -1;
      });
    });
  }

  void _adicionarTarefa(String titulo) {
    setState(() {
      _tarefas.add(
        Tarefa(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          titulo: titulo,
          concluida: false,
          data: widget.dataSelecionada,
        ),
      );
      _ordenarTarefas();
    });
  }

  void _removerTarefa(String id) {
    setState(() {
      _tarefas.removeWhere((tarefa) => tarefa.id == id);
    });
  }

  void _alternarConclusaoTarefa(String id) {
    setState(() {
      final tarefa = _tarefas.firstWhere((tarefa) => tarefa.id == id);
      tarefa.concluida = !tarefa.concluida;
      _ordenarTarefas();
    });
  }

  void _mostrarDialogoAdicionarTarefa() {
    showDialog(
      context: context,
      builder: (context) {
        final ControladorTarefa = TextEditingController();

        return Dialog(
          backgroundColor: Colors.transparent,
          child: Container(
            padding: EdgeInsets.all(30),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF1A1A1A), Color(0xFF0A0A0A)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(25),
              border: Border.all(color: Color(0xFF00F5FF), width: 2),
              boxShadow: [
                BoxShadow(
                  color: Color(0xFF00F5FF).withOpacity(0.3),
                  blurRadius: 30,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Color(0xFF00FF88), width: 2),
                  ),
                  child: Icon(
                    Icons.add_task,
                    color: Color(0xFF00FF88),
                    size: 35,
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  'NOVA TAREFA CYBER',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF00F5FF),
                    letterSpacing: 1.5,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Data: ${_formatarData(widget.dataSelecionada).toUpperCase()}',
                  style: TextStyle(fontSize: 14, color: Color(0xFF00FF88)),
                ),
                SizedBox(height: 25),
                Container(
                  decoration: BoxDecoration(
                    color: Color(0xFF0A0A0A),
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(
                      color: Color(0xFF00F5FF).withOpacity(0.5),
                    ),
                  ),
                  child: TextField(
                    controller: ControladorTarefa,
                    maxLines: 3,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Descreva a missão... 🚀',
                      hintStyle: TextStyle(color: Colors.grey[600]),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.all(20),
                    ),
                  ),
                ),
                SizedBox(height: 25),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 55,
                        decoration: BoxDecoration(
                          color: Color(0xFFFF0080).withOpacity(0.2),
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: Color(0xFFFF0080)),
                        ),
                        child: TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text(
                            'CANCELAR',
                            style: TextStyle(
                              color: Color(0xFFFF0080),
                              fontWeight: FontWeight.w800,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 15),
                    Expanded(
                      child: Container(
                        height: 55,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0xFF00F5FF), Color(0xFF00FF88)],
                          ),
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                              color: Color(0xFF00F5FF).withOpacity(0.4),
                              blurRadius: 10,
                              offset: Offset(0, 5),
                            ),
                          ],
                        ),
                        child: ElevatedButton(
                          onPressed: () {
                            if (ControladorTarefa.text.isNotEmpty) {
                              _adicionarTarefa(ControladorTarefa.text);
                              Navigator.pop(context);
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                          ),
                          child: Text(
                            'CONFIRMAR',
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w800,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  String _formatarData(DateTime data) {
    final hoje = DateTime.now();
    final amanha = DateTime.now().add(Duration(days: 1));

    if (data.year == hoje.year &&
        data.month == hoje.month &&
        data.day == hoje.day) {
      return 'Hoje';
    } else if (data.year == amanha.year &&
        data.month == amanha.month &&
        data.day == amanha.day) {
      return 'Amanhã';
    } else {
      return '${data.day}/${data.month}/${data.year}';
    }
  }

  Color _getCorCard(int index) {
    List<Color> cores = [
      Color(0xFF00F5FF).withOpacity(0.1),
      Color(0xFFFF0080).withOpacity(0.1),
      Color(0xFF00FF88).withOpacity(0.1),
    ];
    return cores[index % cores.length];
  }

  Color _getCorBorda(int index) {
    List<Color> cores = [
      Color(0xFF00F5FF),
      Color(0xFFFF0080),
      Color(0xFF00FF88),
    ];
    return cores[index % cores.length];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0A0A0A),
      body: Column(
        children: [
          // Header Cyber
          Container(
            padding: EdgeInsets.only(top: 60, left: 24, right: 24, bottom: 30),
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
                  children: [
                    _CyberBackButton(),
                    Expanded(
                      child: Text(
                        'MISSÕES CYBER',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF00F5FF),
                          letterSpacing: 2,
                        ),
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xFFFF0080).withOpacity(0.2),
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(color: Color(0xFFFF0080)),
                      ),
                      child: Text(
                        '${_tarefas.length}',
                        style: TextStyle(
                          color: Color(0xFFFF0080),
                          fontWeight: FontWeight.w800,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 15),
                Text(
                  _formatarData(widget.dataSelecionada).toUpperCase(),
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xFF00FF88),
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.2,
                  ),
                ),
              ],
            ),
          ),

          // Lista de Tarefas Cyber
          Expanded(
            child: _tarefas.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Color(0xFF00F5FF),
                              width: 3,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Color(0xFF00F5FF).withOpacity(0.3),
                                blurRadius: 20,
                              ),
                            ],
                          ),
                          child: Icon(
                            Icons.rocket_launch,
                            size: 50,
                            color: Color(0xFF00F5FF),
                          ),
                        ),
                        SizedBox(height: 25),
                        Text(
                          'SISTEMA VAZIO',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF00F5FF),
                            letterSpacing: 2,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          'Adicione sua primeira missão\npara esta data',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[400],
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: EdgeInsets.all(20),
                    itemCount: _tarefas.length,
                    itemBuilder: (context, index) {
                      final tarefa = _tarefas[index];
                      return AnimatedContainer(
                        duration: Duration(milliseconds: 400),
                        margin: EdgeInsets.only(bottom: 15),
                        decoration: BoxDecoration(
                          color: _getCorCard(index),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: _getCorBorda(index).withOpacity(0.5),
                            width: 1.5,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: _getCorBorda(index).withOpacity(0.2),
                              blurRadius: 15,
                              offset: Offset(0, 5),
                            ),
                          ],
                        ),
                        child: ListTile(
                          leading: Transform.scale(
                            scale: 1.3,
                            child: Checkbox(
                              value: tarefa.concluida,
                              onChanged: (value) {
                                _alternarConclusaoTarefa(tarefa.id);
                              },
                              activeColor: _getCorBorda(index),
                              checkColor: Colors.black,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                          ),
                          title: Text(
                            tarefa.titulo,
                            style: TextStyle(
                              decoration: tarefa.concluida
                                  ? TextDecoration.lineThrough
                                  : TextDecoration.none,
                              color: tarefa.concluida
                                  ? Colors.grey
                                  : Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                          trailing: Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: Color(0xFFFF0080).withOpacity(0.1),
                              shape: BoxShape.circle,
                              border: Border.all(color: Color(0xFFFF0080)),
                            ),
                            child: IconButton(
                              icon: Icon(
                                Icons.close,
                                color: Color(0xFFFF0080),
                                size: 18,
                              ),
                              onPressed: () => _removerTarefa(tarefa.id),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: Container(
        width: 70,
        height: 70,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: [Color(0xFF00F5FF), Color(0xFF00FF88)],
          ),
          boxShadow: [
            BoxShadow(
              color: Color(0xFF00F5FF).withOpacity(0.5),
              blurRadius: 20,
              spreadRadius: 3,
            ),
          ],
        ),
        child: FloatingActionButton(
          onPressed: _mostrarDialogoAdicionarTarefa,
          backgroundColor: Colors.transparent,
          elevation: 0,
          child: Icon(Icons.add, color: Colors.black, size: 30),
        ),
      ),
    );
  }
}

class _CyberBackButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 45,
      height: 45,
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Color(0xFF00FF88).withOpacity(0.5),
          width: 1.5,
        ),
      ),
      child: IconButton(
        icon: Icon(Icons.arrow_back_ios, color: Color(0xFF00FF88), size: 18),
        onPressed: () => Navigator.pop(context),
      ),
    );
  }
}
