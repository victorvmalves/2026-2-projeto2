import 'package:flutter/material.dart';
void main(){
  runApp(app1());
}
class app1 extends StatelessWidget {
  app1({super.key});
  TextEditingController controller1 = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          title: Text("Componentes"),
        ),
        body: Container(
          padding: EdgeInsets.all(15),
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height*0.7,
          margin: EdgeInsets.all(30),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.black)
          ),
          child: Column(
            children: [
              ElevatedButton(onPressed: (){
                print("botao 1");
              }, child: Text("Botao1")),
              SizedBox(height: 10,),
              ElevatedButton(onPressed: (){
                print("botao 2");
              }, child: Text("Botao2")),
              SizedBox(height: 40,),
              ElevatedButton(onPressed: (){
                print(controller1.text);
              }, child: Text("Botao3")),
              SizedBox(height: 10,),
              TextField(
                controller: controller1,
                decoration: InputDecoration(
                  labelText: "Digite alguma coisa"
                ),
              )
            ],
          ),
        )
      ),
    );
  }
}