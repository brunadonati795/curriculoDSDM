import 'package:flutter/material.dart';
import 'package:ativ_1_curriculo/formularios.dart';
import 'recomendacoes.dart';

void main() {
  runApp(MaterialApp(home: TelaInicial()));
}

class TelaInicial extends StatefulWidget {
  @override
  State<TelaInicial> createState() => _TelaInicialState();
}

class _TelaInicialState extends State<TelaInicial> {
  List<Projeto> projetosList = [
    Projeto("Visão Cidadã", "2026", "2026"),
    Projeto("Site IFC Memórias", "2024", "2025"),
    Projeto("Sistema PIPIPI", "2025", "2026"),
    Projeto("App DW", "2024", "2026"),
  ];
  List<Recomendacao> recomendacaoList = [
    Recomendacao("Sílvia", "2025"),
    Recomendacao("Mega", "2026"),
    Recomendacao("Dona Lia", "2024, 2025, 2026"),
    Recomendacao("Bruno Rabello", "2024"),
  ];
  List<Escolaridade> escolaridadeList = [
    Escolaridade("EBM Ângelo Ary Biezus", "2012 - 2022", "Ensino Fundamental"),
    Escolaridade("IFC", "2024 - 2026", "Técnico em Informática"),
    Escolaridade("UFSC", "2027 - 2031", "Licenciatura em Ciências Sociais"),
  ];

  void _abrirProjetos() async {
    final novoProjeto = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => FormularioProjetos()),
    );

    if (novoProjeto != null) {
      setState(() {
        projetosList.add(novoProjeto);
      });
    }
  }

  void _abrirRecomendacoes() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return RecomendacoesSheet(
          lista: recomendacaoList,
          onDelete: (index) {
            setState(() {
              recomendacaoList.removeAt(index);
            });
          },
          onAdd: (nova) {
            setState(() {
              recomendacaoList.add(nova);
            });
          },
        );
      },
    );
  }

  void _abrirFormularioEscolaridade() async {
    final nova = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => FormularioEscolaridade()),
    );

    if (nova != null) {
      setState(() {
        escolaridadeList.add(nova);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.menu),
        title: Text("Currículo - Bruna S Donati"),
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          ClipOval(
            child: Image.asset(
              'images/fotoPerfil.png',
              width: 120,
              height: 120,
              fit: BoxFit.cover,
            ),
          ),

          SizedBox(height: 10),

          Center(
            child: Text(
              "Bruna da Silva Donati",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),

          Container(
            padding: EdgeInsets.all(16), // espaço interno
            margin: EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: Colors.grey[200], // cor de fundo
              borderRadius: BorderRadius.circular(12), // cantos arredondados
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    Text(
                      "Projetos",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    ElevatedButton(
                      onPressed: _abrirProjetos,
                      child: Text("Adicionar"),
                    ),
                  ],
                ),

                SizedBox(height: 10),

                CarrosselProjetos(
                  projetos: projetosList,
                  onDelete: (index) {
                    setState(() {
                      projetosList.removeAt(index);
                    });
                  },
                ),
              ],
            ),
          ),

          SizedBox(height: 10),

          ElevatedButton(
            onPressed: _abrirRecomendacoes,
            child: Text("Ver Recomendações"),
          ),

          SizedBox(height: 20),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    "Escolaridade:",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(width: 40),

                  ElevatedButton(
                    onPressed: _abrirFormularioEscolaridade,
                    child: Text("Adicionar"),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Column(
                children: escolaridadeList.asMap().entries.map((entry) {
                  final e = entry.value;

                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    child: ItemEscolaridade(
                      e,
                      onDelete: () {
                        setState(() {
                          escolaridadeList.remove(e);
                        });
                      },
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class CarrosselProjetos extends StatelessWidget {
  final List<Projeto> projetos;
  final Function(int) onDelete;

  CarrosselProjetos({required this.projetos, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: CarouselView.weighted(
        scrollDirection: Axis.horizontal,
        flexWeights: const <int>[1],
        children: projetos.asMap().entries.map((entry) {
          final index = entry.key;
          final projeto = entry.value;

          return Card(
            key: ValueKey(projeto.nome),
            margin: EdgeInsets.all(8),
            child: ListTile(
              title: Text(projeto.nome),
              subtitle: Text("${projeto.inicio} - ${projeto.fim}"),
              trailing: IconButton(
                icon: Icon(Icons.delete),
                onPressed: () => onDelete(index),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class ItemEscolaridade extends StatelessWidget {
  final Escolaridade escolaridade;
  final VoidCallback onDelete;

  ItemEscolaridade(this.escolaridade, {required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        //parte da linha (bolinha + linha)
        Column(
          children: [
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: Colors.purple,
                shape: BoxShape.circle,
              ),
            ),
            Container(width: 2, height: 80, color: Colors.grey),
          ],
        ),

        SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                escolaridade.nomeInstituicao,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(escolaridade.tipoEspecializacao),
              Text(escolaridade.ano),
            ],
          ),
        ),
        IconButton(icon: Icon(Icons.delete), onPressed: onDelete),
      ],
    );
  }
}

class Projeto {
  String nome;
  String inicio;
  String fim;

  Projeto(this.nome, this.inicio, this.fim);
}

class Recomendacao {
  String empresa;
  String ano;

  Recomendacao(this.empresa, this.ano);
}

class Escolaridade {
  String nomeInstituicao;
  String ano;
  String tipoEspecializacao;

  Escolaridade(this.nomeInstituicao, this.ano, this.tipoEspecializacao);
}
