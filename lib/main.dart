import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const FraseDoDiaApp());
}

class FraseDoDiaApp extends StatelessWidget {
  const FraseDoDiaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Frase do Dia',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
      ),
      home: const FraseDoDiaPage(),
    );
  }
}

class FraseDoDiaPage extends StatefulWidget {
  const FraseDoDiaPage({super.key});

  @override
  State<FraseDoDiaPage> createState() => _FraseDoDiaPageState();
}

class _FraseDoDiaPageState extends State<FraseDoDiaPage> {
  final _random = Random();

  final List<String> _frases = const [
    "Acredite em você e vá além.",
    "Um passo de cada vez já é progresso.",
    "Foco no objetivo, fé no processo.",
    "Disciplina é fazer mesmo sem vontade.",
    "Você não precisa ser perfeita, só constante.",
    "Hoje é um bom dia para recomeçar.",
    "Pequenas ações geram grandes mudanças.",
    "O esforço de hoje é o resultado de amanhã.",
    "Persistir é a diferença entre tentar e conseguir.",
    "Seja sua própria motivação.",
  ];

  String _fraseAtual = "Clique abaixo para gerar uma frase!";

  void _novaFrase() {
    final indice = _random.nextInt(_frases.length);
    setState(() {
      _fraseAtual = _frases[indice];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: const Text(
          "Frase do Dia",
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontStyle: FontStyle.italic,
            fontWeight: FontWeight.w500,
          ),
        ),
        centerTitle: false,
        elevation: 0,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // "logo" textual simples (igual ao exemplo da tela)
              const Text(
                "Frase do Dia",
                style: TextStyle(
                  fontSize: 36,
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 28),

              Text(
                _fraseAtual,
                style: const TextStyle(fontSize: 18),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 18),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple, // cor roxa
                  foregroundColor: Colors.white,  // cor do texto
                ),
                onPressed: _novaFrase,
                child: const Text("Nova Frase"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}