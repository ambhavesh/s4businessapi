const cds = require("@sap/cds");

module.exports = (async srv => {
    let { A_SalesQuotation } = srv.entities;
    
    srv.on("READ", A_SalesQuotation, async (req) => {
        let db = await cds.connect.to('API_SALES_QUOTATION_SRV');
        // try {
        //     // Fetch data from the external OData service
        //     const data = await db.run(req.query);

        //     // Add Criticality based on NetAmount
        //     data.forEach(row => {
        //         const amount = parseFloat(row.NetAmount);
        //         if (amount >= 100000) {
        //             row.Criticality = 2;
        //         } else if (amount < 100000) {
        //             row.Criticality = 5;
        //         }
        //     });

        //     return data;
        // } catch (error) {
        //     console.error('Error reading A_SalesQuotation:', error);
        //     return [];
        // }
        
        return db.run(req.query);
    });

});