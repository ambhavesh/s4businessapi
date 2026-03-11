using zsalesquotationmgmt.srv.service.SALES_QUOTATION_SRV as service from '../../srv/service';

annotate service.A_SalesQuotation with @(
    UI.FieldGroup #GeneratedGroup: {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Label: 'Sales Quotation',
                Value: SalesQuotation,
            },
            {
                $Type: 'UI.DataField',
                Label: 'Sales Quotation Type',
                Value: SalesQuotationType,
            },
            {
                $Type: 'UI.DataField',
                Label: 'Sales Org',
                Value: SalesOrg,
            },
            {
                $Type: 'UI.DataField',
                Label: 'Distribution Channel',
                Value: DistributionChannel,
            },
            {
                $Type: 'UI.DataField',
                Label: 'Org Division',
                Value: OrgDivision,
            },
            {
                $Type: 'UI.DataField',
                Label: 'Sales Group',
                Value: SalesGroup,
            },
            {
                $Type: 'UI.DataField',
                Label: 'Customer Group',
                Value: CustomerGroup,
            },
            {
                $Type: 'UI.DataField',
                Label: 'Sold To Party',
                Value: SoldToParty,
            },
            {
                $Type: 'UI.DataField',
                Label: 'Created At',
                Value: CreatedAt,
            },
            {
                $Type: 'UI.DataField',
                Label: 'Created By',
                Value: CreatedBy,
            },
            {
                $Type: 'UI.DataField',
                Label: 'Net Amount',
                Value: NetAmount,
            },
            {
                $Type: 'UI.DataField',
                Label: 'Transaction Currency',
                Value: TransactionCurrency,
            },
        ],
    },
    UI.Facets                    : [{
        $Type : 'UI.ReferenceFacet',
        ID    : 'GeneratedFacet1',
        Label : 'General Information',
        Target: '@UI.FieldGroup#GeneratedGroup',
    }, ],
    UI.LineItem                  : [
        {
            $Type                : 'UI.DataField',
            Label                : 'Sales Quotation',
            Value                : SalesQuotation,
            ![@HTML5.CssDefaults]: {width: 'auto'}
        },
        {
            $Type                : 'UI.DataField',
            Label                : 'Sales Quotation Type',
            Value                : SalesQuotationType,
            ![@HTML5.CssDefaults]: {width: 'auto'}
        },
        {
            $Type                : 'UI.DataField',
            Label                : 'Sales Org',
            Value                : SalesOrg,
            ![@HTML5.CssDefaults]: {width: 'auto'}
        },
        {
            $Type                : 'UI.DataField',
            Label                : 'Org Division',
            Value                : OrgDivision,
            ![@HTML5.CssDefaults]: {width: 'auto'}
        },
        {
            $Type                : 'UI.DataField',
            Label                : 'Created At',
            Value                : CreatedAt,
            ![@HTML5.CssDefaults]: {width: 'auto'}
        },
        {
            $Type                : 'UI.DataField',
            Label                : 'Created By',
            Value                : CreatedBy,
            ![@HTML5.CssDefaults]: {width: 'auto'}
        },
        {
            $Type                : 'UI.DataField',
            Label                : 'Transaction Currency',
            Value                : TransactionCurrency,
            ![@HTML5.CssDefaults]: {width: 'auto'}
        },
        {
            $Type                    : 'UI.DataField',
            Label                    : 'Net Amount',
            Value                    : NetAmount,
            Criticality              : Criticality,
            CriticalityRepresentation: #WithoutIcon,
            ![@HTML5.CssDefaults]    : {width: 'auto'}
        },
    ],

    UI.HeaderInfo                : {
        TypeName      : 'Items',
        TypeNamePlural: 'Items',
        Title         : {Value: SalesQuotation}
    },
    UI.SelectionFields           : [
        SalesQuotation,
        SalesQuotationType,
        SalesOrg,
        CreatedBy
    ]
);

annotate service.A_SalesQuotation with {
    SalesQuotation      @title: 'Sales Quotation';
    SalesQuotationType  @title: 'Sales Quotation Type';
    SalesOrg            @title: 'Sales Organization';
    DistributionChannel @title: 'Distribution Channel';
    OrgDivision         @title: 'Organization Division';
    SalesGroup          @title: 'Sales Group';
    CustomerGroup       @title: 'Customer Group';
    SoldToParty         @title: 'Sold To Party';
    CreatedAt           @title: 'Creation Date';
    CreatedBy           @title: 'Created By';
    NetAmount           @title: 'Total Net Amount';
    TransactionCurrency @title: 'Transaction Currency';
};
