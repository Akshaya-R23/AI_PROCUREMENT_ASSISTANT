sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"vendorsmanagement/test/integration/pages/VendorsList",
	"vendorsmanagement/test/integration/pages/VendorsObjectPage"
], function (JourneyRunner, VendorsList, VendorsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('vendorsmanagement') + '/test/flpSandbox.html#vendorsmanagement-tile',
        pages: {
			onTheVendorsList: VendorsList,
			onTheVendorsObjectPage: VendorsObjectPage
        },
        async: true
    });

    return runner;
});

