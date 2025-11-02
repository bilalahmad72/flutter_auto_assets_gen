import 'package:flutter/material.dart';
import 'package:flutter_auto_assets/gen/assets.gen.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AssetsUsageScreen extends StatefulWidget {
  const AssetsUsageScreen({super.key});

  @override
  State<AssetsUsageScreen> createState() => _AssetsUsageScreenState();
}

class _AssetsUsageScreenState extends State<AssetsUsageScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange,

      ///
      appBar: AppBar(centerTitle: true, title: Text("Auto Assets")),

      /// body
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          spacing: 30,
          children: [
            /// Svg Icons can be called in this way that are in assets/icons
            Row(
              spacing: 40,
              children: [
                SvgPicture.asset(Assets.icons.close),
                SvgPicture.asset(Assets.icons.addCard),
                SvgPicture.asset(Assets.icons.arrowDown),
                SvgPicture.asset(Assets.icons.card),
              ],
            ),

            /// png and jpg assets can be call in this way that are in assets/images
            Image.asset(Assets.images.figma.path),
            Image.asset(Assets.images.mailChamp.path),
            Image.asset(Assets.images.person.path),

            /// assets/ can be call in this way
            Image.asset(Assets.logo.path),
            Image.asset(Assets.logo1.path),
          ],
        ),
      ),
    );
  }
}