// using {cuid} from '@sap/cds/common';

namespace db.schemas;

entity Order {
        @mandatory
    key OrderNumber            : String(10);

        @mandatory
        DocumentType           : String(4);

        @mandatory
        CompanyCode            : Integer;

        @mandatory
        Supplier               : Association to one Vendor;

        @mandatory
        PurchasingOrganization : String(4);

        @mandatory
        PurchasingGroup        : String(3);

        @mandatory
        CreatedDate            : Date;

        @mandatory
        CreatedBy              : String;

        OrderItem              : Composition of many OrderItem
                                     on OrderItem.OrderNumber = $self;

        @mandatory  @readonly
        Sent                   : Boolean default false;
}

entity OrderItem {
    key OrderNumber         : Association to one Order;
    key OrderItemNumber     : Integer;
        MaterialNumber      : String(40);
        MaterialDescription : Association to many Material
                                  on MaterialDescription.MaterialNumber = MaterialNumber;
        Quantity            : Decimal;
        Unit                : String(2);
        NetPrice            : Decimal;
        Plant               : String(4);
}

entity Material {
        @readonly
    key MaterialNumber      : String(40);

        @readonly
    key Language            : String(2);
        MaterialDescription : String;
}

entity Vendor {
        @readonly
    key Supplier            : String(10);
        SupplierDescription : String;

        @readonly
        CountryRegion       : String(3);
}
