part of '../../../main.dart';

extension _SettingsLoadstoreproducts on _WispenHomeState {
  Future<void> _loadStoreProducts() async {
    _purchaseSubscription ??= InAppPurchase.instance.purchaseStream.listen((
      purchases,
    ) async {
      for (final purchase in purchases) {
        if (purchase.status == PurchaseStatus.pending) {
          if (mounted) {
            setState(() => _purchaseMessage = 'Purchase pending in the store.');
          }
        } else if (purchase.status == PurchaseStatus.error ||
            purchase.status == PurchaseStatus.canceled) {
          if (mounted) {
            setState(
              () => _purchaseMessage =
                  purchase.error?.message ?? 'Purchase cancelled.',
            );
          }
        } else if (purchase.status == PurchaseStatus.purchased ||
            purchase.status == PurchaseStatus.restored) {
          if (mounted) {
            setState(
              () => _purchaseMessage =
                  'Store transaction received. Premium stays locked until receipt verification is configured.',
            );
          }
        }
        if (purchase.pendingCompletePurchase) {
          await InAppPurchase.instance.completePurchase(purchase);
        }
      }
    });
    final ids = [
      _WispenHomeState._monthlyProductId,
      _WispenHomeState._annualProductId,
      _WispenHomeState._lifetimeProductId,
    ].where((id) => id.trim().isNotEmpty).toSet();
    final available = await InAppPurchase.instance.isAvailable();
    if (!mounted) return;
    setState(() {
      _storeAvailable = available;
      _storeProducts = [];
      _purchaseMessage = !available
          ? 'The app store is unavailable on this device.'
          : ids.isEmpty
          ? 'Store product IDs are not configured for this build.'
          : 'Loading products…';
    });
    if (!available || ids.isEmpty) return;
    final response = await InAppPurchase.instance.queryProductDetails(ids);
    if (!mounted) return;
    setState(() {
      _storeProducts = response.productDetails;
      _purchaseMessage =
          response.error?.message ??
          (response.notFoundIDs.isEmpty
              ? 'Products loaded from the store.'
              : 'Some configured products were not found in the store.');
    });
  }
}
