import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    home: ResumoAluno(),
    debugShowCheckedModeBanner: false,
  ));
}

class ResumoAluno extends StatelessWidget {
  const ResumoAluno({super.key});

  
  // função para calcular a média
  double calcularMedia(double n1, double n2, double n3) {
    return (n1 + n2 + n3) / 3;
  }

  // função pra definir a situação
  String definirSituacao(double media) {
    if (media >= 7.0) {
      return "Aprovado";
    } else if (media >= 5.0) {
      return "Recuperação";
    } else {
      return "Reprovado";
    }
  }

  @override
  Widget build(BuildContext context) {
    // Variáveis do Aluno
    String nomeAluno = "Cássio J.";
    double nota1 = 2.5;
    double nota2 = 4.0;
    double nota3 = 7.5;
    
    List<String> disciplinas = [
      "Desenvolvimento Mobile",
      "Banco de Dados",
      "Inteligência Artificial"
    ];

    double mediaFinal = calcularMedia(nota1, nota2, nota3);
    String situacao = definirSituacao(mediaFinal);

    // interface
    return Scaffold(
      appBar: AppBar(
        title: const Text("Resumo do Aluno"),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Informações principais
            Text(
              "Aluno: $nomeAluno",
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              "Média Final: ${mediaFinal.toStringAsFixed(1)}",
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 10),
            
            // Container para deixar destacado a situação
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                color: situacao == "Aprovado" ? Colors.green[100] : Colors.orange[100],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                "Situação: $situacao",
                style: TextStyle(
                  fontSize: 18, 
                  fontWeight: FontWeight.bold,
                  color: situacao == "Aprovado" ? Colors.green[800] : Colors.orange[900],
                ),
              ),
            ),
            
            const Divider(height: 40, indent: 50, endIndent: 50),
            
            const Text(
              "Disciplinas:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            
            // Lista de disciplinas usando Column==
            Column(
              children: disciplinas.map((d) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Text(d, style: const TextStyle(fontSize: 16)),
              )).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
