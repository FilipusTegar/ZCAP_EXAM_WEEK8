using mainServices as service from '../../srv/services';
annotate service.Vendor with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'Supplier',
                Value : Supplier,
            },
            {
                $Type : 'UI.DataField',
                Label : 'SupplierDescription',
                Value : SupplierDescription,
            },
            {
                $Type : 'UI.DataField',
                Label : 'CountryRegion',
                Value : CountryRegion,
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'Supplier',
            Value : Supplier,
        },
        {
            $Type : 'UI.DataField',
            Label : 'SupplierDescription',
            Value : SupplierDescription,
        },
        {
            $Type : 'UI.DataField',
            Label : 'CountryRegion',
            Value : CountryRegion,
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'mainServices.createSupplier',
            Label : '{i18n>CreateSupplier}',
        },
    ],
    UI.SelectionFields : [
        CountryRegion,
    ],
    UI.SelectionPresentationVariant #table : {
        $Type : 'UI.SelectionPresentationVariantType',
        PresentationVariant : {
            $Type : 'UI.PresentationVariantType',
            Visualizations : [
                '@UI.LineItem',
            ],
        },
        SelectionVariant : {
            $Type : 'UI.SelectionVariantType',
            SelectOptions : [
                {
                    $Type : 'UI.SelectOptionType',
                    PropertyName : CountryRegion,
                    Ranges : [
                        {
                            Sign : #I,
                            Option : #EQ,
                            Low : 'ID',
                        },
                    ],
                },
            ],
        },
    },
);

annotate service.Vendor with {
    CountryRegion @Common.Label : 'CountryRegion'
};

