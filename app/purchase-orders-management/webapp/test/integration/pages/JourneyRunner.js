sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"purchaseordersmanagement/test/integration/pages/PurchaseOrdersObjectPage"
], function (JourneyRunner, PurchaseOrdersObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('purchaseordersmanagement') + '/test/flpSandbox.html#purchaseordersmanagement-tile',
        pages: {
			onThePurchaseOrdersObjectPage: PurchaseOrdersObjectPage
        },
        async: true
    });

    return runner;
});

