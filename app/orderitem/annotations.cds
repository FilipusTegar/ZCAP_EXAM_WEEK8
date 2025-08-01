using mainServices as service from '../../srv/services';
annotate service.OrderItem with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'OrderNumber_OrderNumber',
                Value : OrderNumber_OrderNumber,
            },
            {
                $Type : 'UI.DataField',
                Label : 'OrderItemNumber',
                Value : OrderItemNumber,
            },
            {
                $Type : 'UI.DataField',
                Label : 'MaterialNumber',
                Value : MaterialNumber,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Quantity',
                Value : Quantity,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Unit',
                Value : Unit,
            },
            {
                $Type : 'UI.DataField',
                Label : 'NetPrice',
                Value : NetPrice,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Plant',
                Value : Plant,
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
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Material Description',
            ID : 'MaterialDescription',
            Target : 'MaterialDescription/@UI.LineItem#MaterialDescription',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'OrderItemNumber',
            Value : OrderItemNumber,
        },
        {
            $Type : 'UI.DataField',
            Label : 'OrderNumber_OrderNumber',
            Value : OrderNumber_OrderNumber,
        },
        {
            $Type : 'UI.DataField',
            Label : 'MaterialNumber',
            Value : MaterialNumber,
        },
    ],
    UI.DeleteHidden : true,
    UI.UpdateHidden : true,
);

annotate service.OrderItem with {
    OrderNumber @Common.ValueList : {
        $Type : 'Common.ValueListType',
        CollectionPath : 'Order',
        Parameters : [
            {
                $Type : 'Common.ValueListParameterInOut',
                LocalDataProperty : OrderNumber_OrderNumber,
                ValueListProperty : 'OrderNumber',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'DocumentType',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'CompanyCode',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'Supplier_Supplier',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'PurchasingOrganization',
            },
        ],
    }
};

annotate service.Material with @(
    UI.LineItem #MaterialDescription : [
        {
            $Type : 'UI.DataField',
            Value : MaterialNumber,
            Label : 'MaterialNumber',
        },
        {
            $Type : 'UI.DataField',
            Value : MaterialDescription,
            Label : 'MaterialDescription',
        },
    ]
);

