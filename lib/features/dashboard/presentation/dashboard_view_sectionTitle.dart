part of '../../../main.dart';

extension _DashboardSectiontitle on _WispenHomeState {
  Widget sectionTitle(String title, String action, VoidCallback onTap) => Row(
    children: [
      Expanded(
        child: Text(
          title,
          style: TextStyle(
            color: ink,
            fontSize: 15,
            fontWeight: FontWeight.w800,
            letterSpacing: -.3,
          ),
        ),
      ),
      TextButton(
        onPressed: onTap,
        style: TextButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 7),
          minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
        child: Text(
          '$action  →',
          style: TextStyle(
            color: leaf,
            fontWeight: FontWeight.w700,
            fontSize: 11,
          ),
        ),
      ),
    ],
  );
}
