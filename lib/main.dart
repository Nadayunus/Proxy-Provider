// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:provider_demo/controller/controller.dart';
// import 'package:provider_demo/views/controller_screen.dart';

// void main(){
//   runApp(
//     MultiProvider(providers: [
//       ChangeNotifierProvider(create: (context)=>UserProvider(),),
//       ChangeNotifierProxyProvider<UserProvider,GreetingProvider>(
//         create: (context)=>GreetingProvider(),
//         update: (_,userProvider,greetingProvider){
//            greetingProvider??=GreetingProvider()..update(userProvider);
//           return greetingProvider;
//       } ),
//       ChangeNotifierProvider(create: (context)=>GreetingProvider()),
//       ChangeNotifierProvider(create: (context)=>ThemeProvider())
//     ],
//     child: const MyApp(),
//   ));
// }
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return  Builder(
//       builder: (context) {
//         return MaterialApp(
//           debugShowCheckedModeBanner: false,
//           theme: ThemeData.light(),
//           darkTheme: ThemeData.dark(),
//           themeMode: context.watch<ThemeProvider>().currentMode(),
//           home: Home(),
//         );
//       }
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_demo/controller/controller.dart';
import 'package:provider_demo/views/controller_screen.dart';

void main(){
  runApp(
    MultiProvider(providers: [
      ChangeNotifierProvider(create: (context)=>UserProvider()),
      ChangeNotifierProvider(create: (context)=>ThemeProvider()),
      ChangeNotifierProxyProvider<UserProvider,GreetingProvider>(
        create:(context)=>GreetingProvider() , 
        update: (_, userProvider, greetingProvider) {
         return greetingProvider?? GreetingProvider()..updateGreeting(userProvider);
        },)
    ],
    child: const MyApp(),
    )
  );
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: context.watch<ThemeProvider>().currentTheme,
      home: Home(),
    );
  }
}