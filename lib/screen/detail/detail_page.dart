import 'package:flutter/cupertino.dart';

class DetailPage extends StatelessWidget {
  final String id;

  const DetailPage({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text("Detail Page for ID: $id"));
  }
}
