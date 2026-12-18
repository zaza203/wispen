part of '../../../main.dart';

extension _DashboardFirstrundashboard on _WispenHomeState {
  Widget firstRunDashboard() => Column(
    children: [
      appHeader(title: 'wispen', subtitle: 'Take control of your money'),
      Expanded(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: box(),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: Color(0xFFEAF3EC),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.account_balance_wallet_outlined,
                      color: forest,
                      size: 27,
                    ),
                  ),
                  SizedBox(height: 15),
                  Text(
                    'Your money story starts here',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: ink,
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: 7),
                  Text(
                    'Create an account you use for money, then add your first income or expense. Your dashboard will fill with your own financial records.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: muted, fontSize: 12, height: 1.5),
                  ),
                  SizedBox(height: 18),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: showAccounts,
                      icon: Icon(Icons.add_rounded),
                      label: Text('Create your first account'),
                      style: FilledButton.styleFrom(backgroundColor: forest),
                    ),
                  ),
                  SizedBox(height: 5),
                  TextButton(
                    onPressed: () => setState(() => tab = 1),
                    child: Text('Explore the app'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ],
  );
}
