import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main(){
  runApp(calculator());
}

class calculator extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Calculator App",
      theme: ThemeData(
        primarySwatch: Colors.deepPurple
      ),
      home: calculator_page(),
    );
  }
}


class calculator_page extends StatefulWidget{
  @override
  State<calculator_page> createState() => _calculator_pageState();
}

class _calculator_pageState extends State<calculator_page> {
  TextEditingController firstController = TextEditingController();

  TextEditingController secondController = TextEditingController();


  String result = "Result";

  Future<void> addNumbers() async {
      String a = firstController.text;
      String b = secondController.text;
      final response = await http.get(
        Uri.parse('http://10.0.2.2:9191/add?a=$a&b=$b'),
      );
      if(response.statusCode == 200){
        setState(() {
          result = response.body;
        });
      }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Calculator", style: TextStyle(
          fontStyle: FontStyle.italic,
          fontWeight: FontWeight.bold,
          fontSize: 25,
        ),),
        backgroundColor: Colors.teal,
      ),

      body: Container(
        color: Colors.white,
        child: Center(
          child: Container(
            height: 500,
            width: 500,
            child: Column(
              children: [
                TextField(
                  controller: firstController,
                  decoration: InputDecoration(
                    labelText: "First Number",
                      contentPadding: EdgeInsets.symmetric(
                        vertical: 15,
                        horizontal: 20,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30)
                      )
                  ),
                ),

                SizedBox.fromSize(
                  size: Size(10, 10),
                ),

                TextField(
                  controller: secondController,
                  decoration: InputDecoration(
                      labelText: "Second Number",
                      contentPadding: EdgeInsets.symmetric(
                        vertical: 15,
                        horizontal: 20,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30)
                      )
                  ),
                ),
                SizedBox.fromSize(
                  size: Size(20,20),
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                        ElevatedButton(onPressed: addNumbers, child: Text("Add")),

                    ElevatedButton(onPressed: (){setState(() {
                      int n1 = int.parse(firstController.text);
                      int n2 = int.parse(secondController.text);
                      int mul = n1 - n2;
                      result = mul.toString();
                    });
                    }, child: Text("Sub")),

                    ElevatedButton(onPressed: (){
                      setState(() {
                        int n1 = int.parse(firstController.text);
                        int n2 = int.parse(secondController.text);
                        int mul = n1 * n2;
                        result = mul.toString();
                      });
                    }, child: Text("Mul")),

                    ElevatedButton(onPressed: (){
                      setState(() {
                        int n1 = int.parse(firstController.text);
                        int n2 = int.parse(secondController.text);
                        double div = n1 / n2;
                        result = div.toString();
                      });
                    }, child: Text("Div")),
                  ],
                ),

                SizedBox.fromSize(
                  size: Size(10,10),
                ),

                Text(result,style: TextStyle(
                  fontSize: 45,
                  fontWeight: FontWeight.bold,
                ),),
              ],
            ),
          ),
        ),
      ),
    );
  }
}