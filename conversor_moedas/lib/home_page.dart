import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  double cotacao = 0;
  double resultado = 0;

  final valorController = TextEditingController();

  @override
  void initState() {
    super.initState();
    carregarCotacao();
  }

  Future<void> carregarCotacao() async {
    try {
      final url = Uri.parse('https://api.exchangerate-api.com/v4/latest/USD');
      final response = await http.get(url);
      final data = jsonDecode(response.body);
      setState(() {
        cotacao = data['rates']['BRL'];
      });
    } catch (e) {
      print('Erro: $e');
    }
  }

  void converter() {
    final valorDigitado = double.tryParse(valorController.text);
    if (valorDigitado == null || valorDigitado <= 0) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('  Digite um valor válido!')));
    } else {
      setState(() {
        resultado = valorDigitado * cotacao;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Conversor de Moedas 💱'),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 8.0,
            ),
            child: TextField(
              controller: valorController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                hintText: 'Digite o valor em dólar',

                labelText: 'Valor em dólar',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.monetization_on),
              ),
            ),
          ),
          ElevatedButton(
            onPressed: converter,
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.0),
              ),
            ),
            child: const Text('Converter'),
          ),
          ElevatedButton.icon(
            icon: Icon(Icons.refresh),
            onPressed: carregarCotacao,
            label: Text('Atualizar Cotação'),
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.0),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'Cotação atual: R\$ ${cotacao.toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 18),
            ),
          ),
          Container(
            margin: const EdgeInsets.all(16.0),
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: Colors.blueAccent,
              borderRadius: BorderRadius.circular(10.0),
            ),
            child: Text(
              'Valor em real: R\$ ${resultado.toStringAsFixed(2)}',
              style: const TextStyle(
                fontSize: 24,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
