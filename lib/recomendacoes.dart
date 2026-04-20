import 'package:flutter/material.dart';
import 'formularios.dart';
import 'main.dart'; // onde está FormularioRecomendacao

class RecomendacoesSheet extends StatefulWidget {
  final List<Recomendacao> lista;
  final Function(int) onDelete;
  final Function(Recomendacao) onAdd;

  RecomendacoesSheet({
    required this.lista,
    required this.onDelete,
    required this.onAdd,
  });

  @override
  State<RecomendacoesSheet> createState() => _RecomendacoesSheetState();
}

class _RecomendacoesSheetState extends State<RecomendacoesSheet> {
  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.5,
      minChildSize: 0.3,
      maxChildSize: 0.9,
      expand: false,
      builder: (context, scrollController) {
        return Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(16),
            ),
          ),
          child: Column(
            children: [
              // 🔹 título + botão adicionar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Recomendações",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.add),
                    onPressed: () async {
                      final nova = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              FormularioRecomendacao(),
                        ),
                      );

                      if (nova != null) {
                        widget.onAdd(nova);
                        setState(() {}); // 🔴 atualiza o sheet
                      }
                    },
                  ),
                ],
              ),

              // 🔹 lista
              Expanded(
                child: ListView.builder(
                  controller: scrollController,
                  itemCount: widget.lista.length,
                  itemBuilder: (context, index) {
                    final rec = widget.lista[index];

                    return ListTile(
                      title: Text(rec.empresa),
                      subtitle: Text(rec.ano),
                      trailing: IconButton(
                        icon: Icon(Icons.delete),
                        onPressed: () {
                          widget.onDelete(index);
                          setState(() {}); // 🔴 atualiza o sheet
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
