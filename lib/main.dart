import 'package:flutter_dart_aula/Endereco.dart';
import 'package:flutter_dart_aula/ConsultaCep.dart';
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Consulta CEP',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const Home(title: 'Consultando CEP'),
    );
  }
}

class Home extends StatefulWidget {
  const Home({super.key, required this.title});

  final String title;

  @override
  State<Home> createState() => _HomePageState();
}

class _HomePageState extends State<Home> {
  final TextEditingController _controller = TextEditingController();
  final _cepFormatter = MaskTextInputFormatter(
    mask: '#####-###',
    filter: {"#": RegExp(r'[0-9]')},
  );
  Endereco? _endereco;
  String? _error;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              inputFormatters: [_cepFormatter],
              decoration: const InputDecoration(labelText: 'Digite o CEP'),
            ),
            ElevatedButton(
              onPressed: () async {
                try {
                  final endereco = await ConsultaCep.fetchCep(_controller.text);
                  setState(() {
                    _endereco = endereco;
                    _error = null;
                  });
                } catch (e) {
                  setState(() {
                    _endereco = null;
                    _error = e.toString();
                  });
                }
              },
              child: const Text('Consultar'),
            ),
            if (_endereco != null) ...[
              Text('CEP: ${_endereco!.cep}'),
              Text('Logradouro: ${_endereco!.logradouro}'),
              Text('Bairro: ${_endereco!.bairro}'),
              Text('Localidade: ${_endereco!.localidade}'),
              Text('UF: ${_endereco!.uf}'),
            ],
            if (_error != null) ...[
              Text('Erro: $_error', style: const TextStyle(color: Colors.red)),
            ],
          ],
        ),
      ),
    );
  }
}
