import 'package:flutter/material.dart';
import 'package:mero_bolee_final/utils/color_manager.dart';
import 'package:mero_bolee_final/utils/value_manager.dart';

class CustomText extends StatelessWidget {
  final String? text;
  const CustomText({Key? key, this.text}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: AppPadding.p15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "Sign In",
            style:
                Theme.of(context).textTheme.headline1!.copyWith(fontSize: 25),
          ),
          const SizedBox(
            height: BoxSize.s5,
          ),
          Text("Fill your details to login\nas a $text",
              style: Theme.of(context)
                  .textTheme
                  .subtitle1!
                  .copyWith(color: Color(0xff6A6A6A), fontSize: 16)),
        ],
      ),
    );
  }
}
