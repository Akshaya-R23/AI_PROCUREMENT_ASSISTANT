sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"purchaseorders/test/integration/pages/PurchaseOrdersList",
	"purchaseorders/test/integration/pages/PurchaseOrdersObjectPage"
], function (JourneyRunner, PurchaseOrdersList, PurchaseOrdersObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('purchaseorders') + '/test/flpSandbox.html#purchaseorders-tile',
        pages: {
			onThePurchaseOrdersList: PurchaseOrdersList,
			onThePurchaseOrdersObjectPage: PurchaseOrdersObjectPage
        },
        async: true
    });

    return runner;
});

