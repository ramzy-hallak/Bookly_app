import 'package:flutter/widgets.dart';
import 'package:bookly_app/core/utils/assets.dart';

class SplashViewBody extends StatelessWidget {
  const SplashViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      
      children: [
        Image(
          image: AssetImage(AssetsData.logo),
        ),
      ],
    );
  }
}