import 'package:bookly_app/features/presentation/viwes/splash_viwes.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const BookluApp());
}
class BookluApp extends StatelessWidget {
  const BookluApp({super.key});

  @override
 Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData()
      .copyWith(scaffoldBackgroundColor: const Color(0xFF100B20)),
      home: const SplashView(),
    );
  }
}