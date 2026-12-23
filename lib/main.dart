import 'package:bookly_app/features/home/presentation/viewes/home_view.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const BooklyApp());
}

class BooklyApp extends StatelessWidget {
  const BooklyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final darkTheme = ThemeData.dark();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: darkTheme.copyWith(
        scaffoldBackgroundColor: const Color(0xFF100B20),
        textTheme: GoogleFonts.montserratTextTheme(darkTheme.textTheme),
      ),
      home: const HomeView(),
    );
  }
}
