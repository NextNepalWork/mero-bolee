import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_bolee_final/businessLayer/blocs/document/document_bloc.dart';
import 'package:mero_bolee_final/dataLayer/model/bottom_bar_model.dart';
import 'package:mero_bolee_final/utils/constants.dart';

class MyDocument extends StatefulWidget {
  const MyDocument({Key? key}) : super(key: key);

  @override
  State<MyDocument> createState() => _MyDocumentState();
}

class _MyDocumentState extends State<MyDocument> {
  final ScrollController scrollController = ScrollController();
  bool isLoadingMore = false;
  @override
  void initState() {
    scrollController.addListener(_onScroll);
    getAllDocuments(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Documents")),
      body: BlocBuilder<DocumentBloc, DocumentState>(
        builder: (context, state) {
          switch (state.status) {
            case DocumentStatus.success:
              _disableLoadMore();
              return SingleChildScrollView(
                controller: scrollController,
                child: Column(
                  children: [
                    GridView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 1.2,
                      ),
                      shrinkWrap: true,
                      itemCount: state.documents!.length,
                      itemBuilder: (context, index) {
                        var document = state.documents![index];
                        return Card(
                          shape: RoundedRectangleBorder(
                              side: BorderSide(color: ColorManager.primaryBlue),
                              borderRadius: BorderRadius.circular(5.0)),
                          margin: const EdgeInsets.all(10.0),
                          elevation: 0,
                          child: Column(
                            children: [
                              Image.network(
                                state.documents![1].documentPath.toString(),
                                height: 110,
                              ),
                              const SizedBox(
                                height: 8,
                              ),
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    document.documentType.toString(),
                                    style:
                                        Theme.of(context).textTheme.headline2,
                                  )
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                    if (!state.hasReachedMax! &&
                        state.documents!.isNotEmpty &&
                        state.documents!.length % 10 == 0)
                      Center(
                        child: Container(
                            margin: const EdgeInsets.all(16.0),
                            width: 24.0,
                            height: 24.0,
                            child: const CircularProgressIndicator()),
                      ),
                  ],
                ),
              );
            case DocumentStatus.failure:
              return const Text("Error");
            default:
              return const Center(
                child: CircularProgressIndicator(),
              );
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: ColorManager.primaryBlue,
        child: const Icon(Icons.upload_file_rounded),
        onPressed: () {
          Navigator.of(context)
              .push(MaterialPageRoute(builder: (_) => const DocumentUpload()));
        },
      ),
    );
  }

  void _onScroll() {
    if (_isBottom && !isLoadingMore) {
      isLoadingMore = true;
      getAllDocuments(context);
    }
  }

  _disableLoadMore() {
    isLoadingMore = false;
  }

  bool get _isBottom {
    if (!scrollController.hasClients) return false;
    final maxScroll = scrollController.position.maxScrollExtent;
    final currentScroll = scrollController.offset;
    return currentScroll >= (maxScroll);
  }

  getAllDocuments(context) {
    BlocProvider.of<DocumentBloc>(context).add(GetAllDocuments(companyId: ""));
  }
}

class DocumentUpload extends StatelessWidget {
  const DocumentUpload({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text("Upload Document"),
        ),
        body: Card(
          margin: const EdgeInsets.symmetric(
              horizontal: AppMargin.m10, vertical: AppMargin.m10),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(BoxRad.br10)),
          elevation: 0,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.only(
                    top: AppPadding.p10,
                    left: AppPadding.p15,
                    bottom: AppPadding.p8),
                child: Text(
                  " Documents Upload",
                  style: Theme.of(context).textTheme.headline1,
                ),
              ),
              Column(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(documentList.length, (index) {
                    var documents = documentList[index];
                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ListTile(
                          horizontalTitleGap: 1.0,
                          leading: Icon(
                            documents.icon,
                            color: ColorManager.primaryBlue,
                          ),
                          title: Text(documents.title.toString(),
                              style: Theme.of(context).textTheme.headline3),
                        ),
                        index == 5
                            ? const SizedBox()
                            : const Divider(
                                height: 1,
                                thickness: 1,
                              ),
                      ],
                    );
                  }))
            ],
          ),
        ));
  }
}
