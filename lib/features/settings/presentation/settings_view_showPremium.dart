part of '../../../main.dart';

extension _SettingsShowpremium on _WispenHomeState {
  Future<void> showPremium() async {
    await _loadStoreProducts();
    if (!mounted) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (screenContext) => Scaffold(
          backgroundColor: paper,
          appBar: AppBar(title: Text('Wispen Plus')),
          body: ListView(
            padding: const EdgeInsets.all(18),
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: forest,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.workspace_premium_outlined,
                      color: surfaceColor,
                      size: 28,
                    ),
                    SizedBox(height: 12),
                    Text(
                      'Wispen Plus',
                      style: TextStyle(
                        color: surfaceColor,
                        fontSize: 23,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      'Premium features are only enabled after store purchase verification.',
                      style: TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: box(),
                child: Text(_purchaseMessage, style: TextStyle(color: muted)),
              ),
              SizedBox(height: 8),
              if (_storeProducts.isEmpty)
                Padding(
                  padding: EdgeInsets.all(12),
                  child: Text(
                    'No products are available in this build.',
                    style: TextStyle(color: muted),
                  ),
                ),
              for (final product in _storeProducts)
                Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  decoration: box(),
                  child: ListTile(
                    title: Text(product.title),
                    subtitle: Text(
                      '${product.description}\n${product.price}',
                      maxLines: 3,
                    ),
                    isThreeLine: true,
                    trailing: Icon(Icons.lock_outline),
                    onTap: null,
                  ),
                ),
              SizedBox(height: 10),
              OutlinedButton.icon(
                onPressed: _storeAvailable
                    ? () => InAppPurchase.instance.restorePurchases()
                    : null,
                icon: Icon(Icons.restore),
                label: Text('Restore purchases'),
              ),
              SizedBox(height: 10),
              Text(
                'Billing activation requires real product IDs plus platform receipt verification and store entitlements. Wispen does not unlock Plus from an unverified store callback.',
                style: TextStyle(fontSize: 11, color: muted),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
