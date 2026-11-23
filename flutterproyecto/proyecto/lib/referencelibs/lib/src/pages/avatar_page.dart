import 'package:flutter/material.dart';

class AvatarPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Avatar Page'),
        actions: [
          Container(
            padding: EdgeInsets.all(6.5),
            child: CircleAvatar(
              backgroundImage: NetworkImage(
                  'https://play-lh.googleusercontent.com/SnGtiGt0U1AlPyu61aVeScPb2E5gJL-i1lsjV4Y6APn_F_uq54r4kTFRgHmXuXR_j_6N1U-fmVhTZ9Okh894uw=s0-br30'),
              radius: 25,
            ),
          ),
          Container(
            margin: EdgeInsets.only(right: 10),
            child: CircleAvatar(
              child: Text('AA'),
              backgroundColor: Colors.brown,
            ),
          )
        ],
      ),
      body: Center(
        child: FadeInImage(
          placeholder: AssetImage('assets/jar-loading.gif'),
          image: NetworkImage('https://i.redd.it/econabkh2rlf1.png'),
          fadeInDuration: Duration(milliseconds: 2),
        ),
      ),
    );
  }
}
