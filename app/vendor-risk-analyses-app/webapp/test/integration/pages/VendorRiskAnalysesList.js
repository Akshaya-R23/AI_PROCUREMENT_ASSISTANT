sap.ui.define(['sap/fe/test/ListReport'], function(ListReport) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ListReport(
        {
            appId: 'vendorriskanalysesapp',
            componentId: 'VendorRiskAnalysesList',
            contextPath: '/VendorRiskAnalyses'
        },
        CustomPageDefinitions
    );
});