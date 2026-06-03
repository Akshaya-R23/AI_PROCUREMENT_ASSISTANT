const cds = require('@sap/cds');

module.exports = cds.service.impl(async function () {

    const {
        PurchaseOrders,
        Vendors,
        ProcurementQueries,
        VendorRiskAnalyses,
        CostSavingSuggestions,
        SpendPredictions,
        ProcurementTrendForecasts
    } = this.entities;

    // Chatbot Action
    this.on('askProcurementAssistant', async (req) => {

        const question = (req.data.question || '').toLowerCase();

        if (question.includes('pending')) {

            const pendingPOs = await SELECT.from(PurchaseOrders)
                .where({ status: 'Pending' });

            return `There are ${pendingPOs.length} pending purchase orders.`;
        }

        if (question.includes('vendor')) {

            const vendors = await SELECT.from(Vendors)
                .orderBy('rating desc');

            if (vendors.length > 0) {
                return `Top vendor is ${vendors[0].vendorName} with rating ${vendors[0].rating}.`;
            }
        }

        if (question.includes('risk')) {

            const risks = await SELECT.from(VendorRiskAnalyses)
                .orderBy('riskScore desc');

            if (risks.length > 0) {
                return `Highest vendor risk score is ${risks[0].riskScore}.`;
            }
        }

        if (question.includes('saving')) {

            const savings = await SELECT.from(CostSavingSuggestions);

            return `There are ${savings.length} cost saving suggestions available.`;
        }

        if (question.includes('prediction')) {

            const predictions = await SELECT.from(SpendPredictions);

            return `There are ${predictions.length} spend predictions available.`;
        }

        if (question.includes('trend')) {

            const trends = await SELECT.from(ProcurementTrendForecasts);

            return `There are ${trends.length} procurement trend forecasts available.`;
        }

        return 'Sorry, I could not understand the procurement question.';
    });

    // Auto-fill Response when creating ProcurementQueries
    this.before('CREATE', 'ProcurementQueries', async (req) => {

        const question = (req.data.question || '').toLowerCase();

        if (question.includes('pending')) {

            const pendingPOs = await SELECT.from(PurchaseOrders)
                .where({ status: 'Pending' });

            req.data.response =
                `There are ${pendingPOs.length} pending purchase orders.`;

            return;
        }

        if (question.includes('vendor')) {

            const vendors = await SELECT.from(Vendors)
                .orderBy('rating desc');

            if (vendors.length > 0) {
                req.data.response =
                    `Top vendor is ${vendors[0].vendorName} with rating ${vendors[0].rating}.`;
            }

            return;
        }

        if (question.includes('risk')) {

            const risks = await SELECT.from(VendorRiskAnalyses)
                .orderBy('riskScore desc');

            if (risks.length > 0) {
                req.data.response =
                    `Highest vendor risk score is ${risks[0].riskScore}.`;
            }

            return;
        }

        if (question.includes('saving')) {

            const savings = await SELECT.from(CostSavingSuggestions);

            req.data.response =
                `There are ${savings.length} cost saving suggestions available.`;

            return;
        }

        if (question.includes('prediction')) {

            const predictions = await SELECT.from(SpendPredictions);

            req.data.response =
                `There are ${predictions.length} spend predictions available.`;

            return;
        }

        if (question.includes('trend')) {

            const trends = await SELECT.from(ProcurementTrendForecasts);

            req.data.response =
                `There are ${trends.length} procurement trend forecasts available.`;

            return;
        }

        req.data.response =
            'Sorry, I could not understand the procurement question.';
    });

});