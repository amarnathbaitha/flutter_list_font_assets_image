import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  var arrName = ["Amar", "Nath", "Baitha", "Honey", "Appu", "Tanu","Amar", "Nath", "Baitha", "Honey", "Appu", "Tanu"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Example of Container")),
      body: ListView.separated(
        itemBuilder: (BuildContext context, int index) {
          return ListTile(
            leading: CircleAvatar(backgroundImage: AssetImage("assets/images/girl.webp")),
            title: Text(arrName[index],style: TextStyle(fontFamily: "MontserratSemiBold"),),
            subtitle: Text("Subtitle"),
            trailing: Icon(Icons.add)
          );
        },
        itemCount: arrName.length,
        separatorBuilder: (BuildContext context, int index) {
          return Divider(
            height: 20,
            thickness: 1,
            color: Colors.black,
          );
        },
      ),
    );
  }
}
