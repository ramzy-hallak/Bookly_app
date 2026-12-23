import 'package:bookly_app/features/home/presentation/viewes/home_view.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const BooklyApp());
}

class BooklyApp extends StatelessWidget {
  const BooklyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData()
          .copyWith(scaffoldBackgroundColor: const Color(0xFF100B20)),
      home: const HomeView(),
    );
  }
}
