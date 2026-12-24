import 'package:bookly_app/features/home/presentation/viewes/book_details_view.dart';
import 'package:bookly_app/features/home/presentation/viewes/home_view.dart';
import 'package:bookly_app/features/presentation/viwes/splash_viwes.dart';
import 'package:bookly_app/features/search/presentation/viewes/searchview.dart';
import 'package:go_router/go_router.dart';

abstract class AppRouter {
  static const kHomeView = '/homeView';
  static const kBookDetailsView = '/bookDetailsView';
static const ksearchView = '/SearchView';
  static final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashView(),
      ),
      GoRoute(
        path: kHomeView,
        builder: (context, state) => const HomeView(),
      ),
      GoRoute(
        path: kBookDetailsView,
        builder: (context, state) => const BookDetailsView(),
      ),
         GoRoute(
        path: ksearchView,
        builder: (context, state) => const Searchview(),
      ),
    ],
  );
}
