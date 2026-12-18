part of '../../../main.dart';

extension _DashboardAppheader on _WispenHomeState {
  Widget appHeader({required String title, String? subtitle}) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 12, 20, 10),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              'assets/branding/wispen_wordmark_transparent.png',
              width: 132,
              height: 38,
              fit: BoxFit.contain,
              alignment: Alignment.centerLeft,
            ),
            if (subtitle != null)
              Text(subtitle, style: TextStyle(fontSize: 12, color: muted)),
          ],
        ),
        const Spacer(),
        Container(
          width: 37,
          height: 37,
          decoration: BoxDecoration(
            color: surfaceColor,
            borderRadius: BorderRadius.circular(13),
            border: Border.all(color: borderColor),
          ),
          child: IconButton(
            padding: EdgeInsets.zero,
            onPressed: () => setState(() => tab = 5),
            icon: Icon(Icons.person_outline_rounded, size: 20, color: ink),
          ),
        ),
      ],
    ),
  );
}
