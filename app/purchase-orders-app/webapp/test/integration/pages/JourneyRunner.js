sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"purchaseordersapp/test/integration/pages/PurchaseOrdersObjectPage"
], function (JourneyRunner, PurchaseOrdersObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('purchaseordersapp') + '/test/flpSandbox.html#purchaseordersapp-tile',
        pages: {
			onThePurchaseOrdersObjectPage: PurchaseOrdersObjectPage
        },
        async: true
    });

    return runner;
});

