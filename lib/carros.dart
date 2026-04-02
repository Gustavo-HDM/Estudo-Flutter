import 'package:flutter/material.dart';

class CadastroCarro extends StatefulWidget {
  const CadastroCarro({super.key});

  @override
  State<CadastroCarro> createState() => _CadastroCarroState();
}

class _CadastroCarroState extends State<CadastroCarro> {

  TextEditingController marcaController = TextEditingController();
  TextEditingController modeloController = TextEditingController();
  TextEditingController anoController = TextEditingController();

  String resultado = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text('Cadastro de Carros')),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          TextField(decoration: InputDecoration(labelText: 'Marca'), controller: marcaController),
          TextField(decoration: InputDecoration(labelText: 'Modelo'), controller: modeloController),
          TextField(decoration: InputDecoration(labelText: 'Ano'), controller: anoController),
          SizedBox(
            width: double.infinity,
            child: FloatingActionButton(
              onPressed: () {
                String marca = marcaController.text;
                String modelo = modeloController.text;
                String ano = anoController.text;

                setState(() {resultado = 'Carro: $marca, Modelo: $modelo, Ano: $ano';});
              },
              child: Text('Salvar'),
            ),
          ),
          Text(resultado),
        ],
      ),
    );
  }
}
