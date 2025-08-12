
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_demo/controller/controller.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('PROVIDER',style: TextStyle(color: Colors.black,fontSize: 22)),centerTitle: true,backgroundColor: Colors.amber,
        actions: [
          IconButton(onPressed: (){context.read<ThemeProvider>().changeTheme();}, icon: Icon(context.watch<ThemeProvider>().dark? Icons.dark_mode : Icons.light_mode))
        ],),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
                Consumer<GreetingProvider>(builder: (_, value, _) => 
                        Text(value.greeting)),
                SizedBox(height: 12,),
                ElevatedButton(onPressed: (){context.read<UserProvider>().changeName('Bridgeon');}, child:Text('Name upgrading') ),
            ],
          ),
        ),
    );
  }
}