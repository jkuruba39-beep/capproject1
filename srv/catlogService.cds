using { jagu.db.master as db } from '../db/datamodel';

service catalogService @(path:'/catalogService') {

    // ---------------- EMPLOYEE ----------------
    entity EmployeeSet as projection on db.employee;

    // ---------------- ADDRESS ----------------
    entity AddressSet as projection on db.address;

    // ---------------- BUSINESS PARTNER ----------------
    entity BusinessPartnerSet as projection on db.businesspartner;

    // ---------------- PRODUCT ----------------
    entity ProductSet as projection on db.product;

    // ---------------- PURCHASE ORDER ----------------
    entity PurchaseOrderSet as projection on db.purchaseorder {
        *,
        Items : redirected to PoItemSet
    };

    // ---------------- PURCHASE ORDER ITEM ----------------
        entity PoItemSet @( title :'{i18n>poItems}') as projection on db.poitem {
        *,
        PRODUCT_GUID: redirected to ProductSet
    };

}