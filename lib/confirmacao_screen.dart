import 'package:flutter/material.dart';

class ConfirmacaoScreen extends StatelessWidget {

  final String nome;
  final int idade;
  final String email;
  final String sexo;
  final bool termos;

  const ConfirmacaoScreen({super.key, 
    required this.nome,
    required this.idade,
    required this.email,
    required this.sexo,
    required this.termos,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Confirmação"),
      ),

      body: Padding(
        padding: EdgeInsets.all(50),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text("Nome: $nome", style: TextStyle(fontSize: 20),),
            Text("Idade: $idade", style: TextStyle(fontSize: 20),),
            Text("Email: $email", style: TextStyle(fontSize: 20),),
            Text("Sexo: $sexo", style: TextStyle(fontSize: 20),),
            Text("Termos aceitos: ${termos ? "Sim" : "Não"}",style: TextStyle(fontSize: 20),),

            SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.greenAccent,
                    padding: EdgeInsets.symmetric(horizontal: 60, vertical: 20),
                    textStyle: TextStyle(fontSize: 15),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },

                  child: Text("Voltar",style: TextStyle(
                    fontFamily: 'RobotoMono',
                    fontSize: 15 + 4,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                    letterSpacing: 1.0,
                  ),)
                  ,
                ),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    padding: EdgeInsets.symmetric(horizontal: 60, vertical: 20),
                    textStyle: TextStyle(fontSize: 15),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text("Editar",style: TextStyle(
                    fontFamily: 'RobotoMono',
                    fontSize: 15 + 4,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                    letterSpacing: 1.0,
                  )),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}