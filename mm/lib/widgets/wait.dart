import 'package:flutter/cupertino.dart';
import 'package:lottie/lottie.dart';

import '../uitles/app_colors.dart';

class Wit extends StatelessWidget {
  const Wit({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .center,
      mainAxisAlignment: .center,
      children: [
        Lottie.asset("assets/animation/empty_list.json"),
        Text(
          "There is No Contacts Added Here",
          style: TextStyle(color: AppColors.whit, fontSize: 20),
        ),
      ],
    );

  }
}
