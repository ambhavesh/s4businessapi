sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"displaysalesquotation/test/integration/pages/SalesQuotationSetList",
	"displaysalesquotation/test/integration/pages/SalesQuotationSetObjectPage"
], function (JourneyRunner, SalesQuotationSetList, SalesQuotationSetObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('displaysalesquotation') + '/test/flp.html#app-preview',
        pages: {
			onTheSalesQuotationSetList: SalesQuotationSetList,
			onTheSalesQuotationSetObjectPage: SalesQuotationSetObjectPage
        },
        async: true
    });

    return runner;
});

