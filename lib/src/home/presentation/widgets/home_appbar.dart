import 'package:flutter/material.dart';

class HomeAppbar extends StatelessWidget {
  const HomeAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      backgroundColor: Colors.black,
      leading: Icon(Icons.menu,color: Colors.white,),
      title: Text("MWS",style: TextStyle(color: Colors.white),),
      actions: [InkWell(child: Icon(Icons.search,color: Colors.white,))],
    );
  }
}
