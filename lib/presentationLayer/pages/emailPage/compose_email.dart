import 'package:flutter/material.dart';

class ComposeEmail extends StatefulWidget {
  const ComposeEmail({Key? key}) : super(key: key);

  @override
  State<ComposeEmail> createState() => _ComposeEmailState();
}

class _ComposeEmailState extends State<ComposeEmail> {
  final TextEditingController _tenderId = TextEditingController();
  final TextEditingController _subject = TextEditingController();
  final TextEditingController _body = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Compose",
        ),
        centerTitle: false,
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.attach_file)),
          IconButton(
              onPressed: () {
                // BlocProvider.of<BidderEmailBloc>(context).add(
                //     BidderPreAuctionSend(
                //         tenderCode: _tenderId.text,
                //         subject: _subject.text,
                //         body: _body.text));
              },
              icon: const Icon(Icons.send)),
          IconButton(
              onPressed: () {
                // BlocProvider.of<BidderEmailBloc>(context).add(
                //     BidderPreAuctionDraftSave(
                //         tenderCode: _tenderId.text,
                //         subject: _subject.text,
                //         body: _body.text));
              },
              icon: const Icon(Icons.drafts)),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            customEmailForm(),
            const Divider(
              height: 2,
              thickness: 1,
            ),
            customEmailForm1(
              max: 1,
              hint: "Subject",
            ),
            const Divider(
              thickness: 1,
              height: 2,
              //  color: ,
            ),
            customEmailForm2(
              max: 20,
              hint: "body",
            ),
          ],
        ),
      ),
    );
  }

  customEmailForm1({
    String? hint,
    int? max,
  }) {
    return Padding(
      padding: const EdgeInsets.only(left: 15.0),
      child: TextFormField(
        controller: _subject,
        maxLines: max,
        style: Theme.of(context).textTheme.headline2,
        decoration: InputDecoration(
            isDense: true,
            filled: false,
            border: InputBorder.none,
            hintText: hint!,
            hintStyle: const TextStyle(fontSize: 14)),
      ),
    );
  }

  customEmailForm2({
    String? hint,
    int? max,
  }) {
    return Padding(
      padding: const EdgeInsets.only(left: 15.0),
      child: TextFormField(
        controller: _body,
        maxLines: max,
        style: Theme.of(context).textTheme.headline2,
        decoration: InputDecoration(
            isDense: true,
            filled: false,
            border: InputBorder.none,
            hintText: hint!,
            hintStyle: const TextStyle(fontSize: 14)),
      ),
    );
  }

  customEmailForm({String? title, String? hint}) {
    return Padding(
      padding: const EdgeInsets.only(left: 15.0),
      child: Row(
        children: [
          Expanded(
              flex: 2,
              child: Text(title ?? "Tender ID",
                  style: Theme.of(context).textTheme.headline2)),
          Expanded(
            flex: 7,
            child: TextFormField(
              controller: _tenderId,
              textInputAction: TextInputAction.next,
              keyboardType: TextInputType.emailAddress,
              style: const TextStyle(fontSize: 13),
              autofocus: false,
              decoration: InputDecoration(
                  isDense: true,
                  filled: false,
                  border: InputBorder.none,
                  hintText: hint ?? '',
                  hintStyle: const TextStyle(fontSize: 14)),
            ),
          ),
        ],
      ),
    );
  }
}
