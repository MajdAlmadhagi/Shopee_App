import 'package:flutter/material.dart';

class CustomListTile extends StatelessWidget {

  final String title;
  final Widget? trailing;
  void Function()? onTap;


   CustomListTile({
    super.key,
    required this.title,
    this.trailing,
    this.onTap

  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(title, style: const TextStyle(fontSize: 17)),
          trailing: trailing ??  Icon(Icons.chevron_right, color: Colors.grey,size:34,),
          onTap:onTap,
        ),

        Divider(color: Colors.grey[200],)

      ],
    );
  }
}


Widget _sectionTitle(String title) => Padding(
  padding: const EdgeInsets.only(top: 16, bottom: 4),
  child: Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
);
