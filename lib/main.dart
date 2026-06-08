import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/data/repostitory/aut_repository.dart';
import 'package:flutter_application_1/my_app.dart';

import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'firebase_options.dart';

Future<void> main() async {
  final widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  await GetStorage.init();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  ).then((vas) {
    Get.put(AuthRepository());
  });
  runApp(const MyApp());
}

class AppHome extends StatelessWidget {
  const AppHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [],
        title: Text(
          "AKshay is here",
          style: Theme.of(context).textTheme.headlineLarge,
        ),
        leading: Icon(Icons.video_call_outlined),
      ),
      body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: ListView(
            children: [
              Text(
                "Heading",
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              Text(
                "sub heading",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              Text("Paragraph", style: Theme.of(context).textTheme.bodySmall),
              ElevatedButton(
                  onPressed: () {}, child: const Text("ELevated button")),
              OutlinedButton(onPressed: () {}, child: Text("OutLined button")),
              Padding(
                padding: EdgeInsets.all(10),
                child: Image.network(
                    "https://tse1.mm.bing.net/th/id/OIP.BRfzuv_lNslKjMToY7T3FQHaEt?rs=1&pid=ImgDetMain&o=7&rm=3"),
              )
            ],
          )),
    );
  }
}
