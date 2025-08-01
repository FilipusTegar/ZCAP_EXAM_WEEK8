using db.schemas from '../db/schemas';


service mainServices {
    entity Material  as projection on schemas.Material
        actions {
            @(
                cds.odata.bindingparameter.name: '_it',
                Common.SideEffects             : {TargetProperties: ['_it/*']}
            )
            action createMaterial(Material: String(40),
                                  MaterialDescription: String @UI.MultiLineText
            );
        };

    entity Order     as projection on schemas.Order
        actions {
            @(
                cds.odata.bindingparameter.name: '_it',
                Common.SideEffects             : {TargetProperties: ['_it/Sent']}
            )
            action SendtoSAPGUI();
        };


    entity OrderItem as projection on schemas.OrderItem;

    entity Vendor    as projection on schemas.Vendor
        actions {
            @(
                cds.odata.bindingparameter.name: '_it',
                Common.SideEffects             : {TargetProperties: ['_it/*']}
            )
            action createSupplier(Supplier: String(10),
                                  SupplierDescription: String @UI.MultiLineText );
        };
}


annotate mainServices.Order with @odata.draft.enabled;
annotate mainServices.Material with @odata.draft.enabled;
annotate mainServices.Vendor with @odata.draft.enabled;
annotate mainServices.OrderItem with @cds.odata.valuelist;
