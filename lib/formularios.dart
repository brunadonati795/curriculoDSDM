import 'package:ativ_1_curriculo/main.dart';
import 'package:flutter/material.dart';

class FormularioProjetos extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    TextEditingController nome = TextEditingController();
    TextEditingController inicio = TextEditingController();
    TextEditingController fim = TextEditingController();

    return Scaffold(
      appBar: AppBar(),
      body: ListView(
        padding: EdgeInsets.all(35),
        children: [
          Center(
            child: Text(
              "Cadastrar Projeto",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),

          SizedBox(height: 30),

          Text("Nome"),
          TextField(controller: nome),
          SizedBox(height: 10),
          Text("Início"),
          TextField(controller: inicio),
          SizedBox(height: 10),
          Text("Fim"),
          TextField(controller: fim),

          SizedBox(height: 30),

          ElevatedButton(
            onPressed: () {
              if (nome.text != '' &&
                  fim.text != '' &&
                  inicio.text != '') {
                //para voltar só se tudo for preenchido
                Projeto info = Projeto(nome.text, inicio.text, fim.text);

                Navigator.pop(
                  context,
                  info,
                ); //o pop é pra ir pra posição abaixo -> voltar (passando as informações)
              } else {
                debugPrint("Preencha todos os campos para continuar...");
              }
            },
            child: Text("Salvar"),
          ),
        ],
      ),
    );
  }
}

class FormularioEscolaridade extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    TextEditingController nomeInstituicao = TextEditingController();
    TextEditingController ano = TextEditingController();
    TextEditingController tipoEspecializacao = TextEditingController();

    return Scaffold(
      appBar: AppBar(),
      body: ListView(
        padding: EdgeInsets.all(35),
        children: [
          Center(
            child: Text(
              "Cadastrar ações educativas",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: 30),

          Text("Nome da Instituição"),
          TextField(controller: nomeInstituicao),
          SizedBox(height: 10),
          Text("Ano"),
          TextField(controller: ano),
          SizedBox(height: 10),
          Text("Tipo da Especialização"),
          TextField(controller: tipoEspecializacao),
          
          SizedBox(height: 30),

          ElevatedButton(
            onPressed: () {
              if (nomeInstituicao.text != '' &&
                  ano.text != '' &&
                  tipoEspecializacao.text != '') {
                //para voltar se tudo for preenchido
                Escolaridade info = Escolaridade(nomeInstituicao.text, ano.text, tipoEspecializacao.text);

                Navigator.pop( //volta página inicial
                  context,
                  info,
                );
              } else {
                debugPrint("Preencha todos os campos para continuar...");
              }
            },
            child: Text("Salvar"),
          ),
        ],
      ),
    );
  }
}

class FormularioRecomendacao extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    TextEditingController empresa = TextEditingController();
    TextEditingController ano = TextEditingController();

    return Scaffold(
      appBar: AppBar(),
      body: ListView(
        padding: EdgeInsets.all(35),
        children: [
          Center(
            child: Text(
              "Cadastrar Recomendação",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: 30),

          Text("Empresa"),
          TextField(controller: empresa),
          SizedBox(height: 10),
          Text("Ano"),
          TextField(controller: ano),

          SizedBox(height: 30),

          ElevatedButton(
            onPressed: () {
              if (empresa.text != '' &&
                  ano.text != '') {
                //para voltar se tudo for preenchido
                Recomendacao info = Recomendacao(empresa.text, ano.text,);

                Navigator.pop( //volta página inicial
                  context,
                  info,
                );
              } else {
                debugPrint("Preencha todos os campos para continuar...");
              }
            },
            child: Text("Salvar"),
          ),
        ],
      ),
    );
  }
}