namespace zsalesquotationmgmt.srv.service;

using {API_SALES_QUOTATION_SRV as db} from './external/API_SALES_QUOTATION_SRV';


service SALES_QUOTATION_SRV @(path: '/srv') {
    entity A_SalesQuotation as
        projection on db.A_SalesQuotation {
            key SalesQuotation       as SalesQuotation,
                SalesQuotationType   as SalesQuotationType,
                SalesOrganization    as SalesOrg,
                DistributionChannel  as DistributionChannel,
                OrganizationDivision as OrgDivision,
                SalesGroup           as SalesGroup,
                CustomerGroup        as CustomerGroup,
                SoldToParty          as SoldToParty,
                CreationDate         as CreationDate,
                CreatedByUser        as CreatedBy,
                TotalNetAmount       as NetAmount,
                TransactionCurrency  as TransactionCurrency
        };

    annotate A_SalesQuotation with @(Capabilities: {FilterRestrictions: {FilterExpressionRestrictions: [{
        Property          : 'CreationDate',
        AllowedExpressions: 'SingleRange',
    }]}});

    annotate service.SALES_QUOTATION_SRV.A_SalesQuotation with {
        SalesQuotationType @Common.FilterDefaultValue: 'CBMQ' 
    }

}
