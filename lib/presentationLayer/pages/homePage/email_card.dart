import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mero_bolee_final/dataLayer/response/email_response.dart';
import 'package:mero_bolee_final/utils/constants.dart';

class EmailCard extends StatefulWidget {
  final int index;
  final EmailDataResponse response;
  const EmailCard({Key? key, required this.index, required this.response})
      : super(key: key);

  @override
  State<EmailCard> createState() => _EmailCardState();
}

class _EmailCardState extends State<EmailCard> {
  int? currentIndex;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: AppPadding.p10, vertical: AppPadding.p5),
      child: ListTile(
        onTap: () {
          setState(() {
            currentIndex = widget.index;
          });
        },
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(BoxRad.br8)),
        tileColor: currentIndex == widget.index
            ? ColorManager.decorationColor.withOpacity(.5)
            : Colors.transparent,
        contentPadding: const EdgeInsets.all(0),
        horizontalTitleGap: 5.0,
        leading: const CircleAvatar(
          radius: 40,
          backgroundImage: AssetImage(ImageAssets.profilePicture),
        ),
        title: Text(
          widget.response.authorName.toString(),
          style: Theme.of(context)
              .textTheme
              .headline1!
              .copyWith(fontWeight: FontWeight.w500),
        ),
        subtitle: Text(widget.response.subject.toString(),
            style: Theme.of(context).textTheme.subtitle1),
        trailing: Padding(
          padding: const EdgeInsets.only(right: AppPadding.p8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                DateFormat(' kk:mm a').format(widget.response.sentDate!),
                style: Theme.of(context).textTheme.subtitle1,
              ),
              // Container(
              //   padding: const EdgeInsets.all(AppPadding.p8),
              //   decoration: BoxDecoration(
              //       shape: BoxShape.circle, color: ColorManager.primaryBlue),
              //   child: Text(
              //     "5",
              //     style: Theme.of(context).textTheme.headline2!.copyWith(
              //         color: Colors.white, fontSize: MeroFontSize.s13),
              //   ),
              // )
            ],
          ),
        ),
      ),
    );
  }
}
