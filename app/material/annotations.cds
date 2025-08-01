using mainServices as service from '../../srv/services';
annotate service.Material with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'MaterialNumber',
                Value : MaterialNumber,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Language',
                Value : Language,
            },
            {
                $Type : 'UI.DataField',
                Label : 'MaterialDescription',
                Value : MaterialDescription,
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
            Label : 'MaterialNumber',
            Value : MaterialNumber,
        },
        {
            $Type : 'UI.DataField',
            Label : 'MaterialDescription',
            Value : MaterialDescription,
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'mainServices.createMaterial',
            Label : '{i18n>CreateMaterial}',
        },
    ],
    UI.SelectionFields : [
        Language,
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
                    PropertyName : Language,
                    Ranges : [
                        {
                            Sign : #I,
                            Option : #EQ,
                            Low : 'EN',
                        },
                    ],
                },
            ],
        },
    },
);

annotate service.Material with {
    Language @Common.Label : 'Language'
};

