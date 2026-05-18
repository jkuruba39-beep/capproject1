namespace jagu.db;

using { jagu.db.master } from './datamodel';

context CDSViews {

    // ==================================================
    // PO WORKLIST
    // ==================================================

    define view POWORKList as select from master.purchaseorder {

        key PO_ID as PurchaseOrderId,

        PARTNER_GUID.BP_ID as PartnerId,

        PARTNER_GUID.COMPANY_NAME as CompanyName,

        GROSS_AMOUNT as POGrossAmount,

        CURRENCY_CODE as POCurrencyCode,

        LIFECYCLE_STATUS as POStatus,

        key Items.PO_ITEM_POS as ItemPosition,

        Items.PRODUCT_GUID.PRODUCT_ID as ProductId,

        Items.PRODUCT_GUID.DESCRIPTION as ProductName,

        PARTNER_GUID.ADDRESS_GUID.CITY as City,

        PARTNER_GUID.ADDRESS_GUID.COUNTRY as Country,

        Items.GROSS_AMOUNT as GrossAmount,

        Items.NET_AMOUNT as NetAmount,

        Items.TAX_AMOUNT as TaxAmount,

        Items.CURRENCY_CODE as CurrencyCode

    };



    // ==================================================
    // PRODUCT VALUE HELP
    // ==================================================

    define view ProductValueHelp as select from master.product {

        key PRODUCT_ID as ProductId,

        DESCRIPTION as Description

    };



    // ==================================================
    // ITEM VIEW
    // ==================================================

    define view ItemView as select from master.poitem {

        key NODE_KEY,

        PARENT_KEY as ParentKey,

        PRODUCT_GUID.NODE_KEY as ProductGuid,

        PRODUCT_GUID.PRODUCT_ID as ProductId,

        CURRENCY_CODE as CurrencyCode,

        GROSS_AMOUNT as GrossAmount,

        NET_AMOUNT as NetAmount,

        TAX_AMOUNT as TaxAmount

    };



    // ==================================================
    // PRODUCT VIEW SUB
    // ==================================================

    define view ProductViewSub as select from master.product as p {

        key p.NODE_KEY as ProductGuid,

        p.PRODUCT_ID as ProductId,

        p.DESCRIPTION as Description,

        p.CATEGORY as Category,

        p.PRICE as Price,

        (
            select sum(a.GROSS_AMOUNT)
            from master.poitem as a
            where a.PRODUCT_GUID.NODE_KEY = p.NODE_KEY
        ) as POSum : Decimal(15,2)

    };



    // ==================================================
    // PRODUCT VIEW
    // ==================================================

    define view ProductView as

        select from master.product as p

        mixin {

            po_orders : Association to many ItemView
                on po_orders.ProductGuid = $projection.ProductGuid;

        }

        into {

            key p.NODE_KEY as ProductGuid,

            p.PRODUCT_ID as ProductId,

            p.DESCRIPTION as Description,

            p.CATEGORY as Category,

            p.PRICE as Price,

            p.TYPE_CODE as TypeCode,

            p.SUPPLIER_GUID.ADDRESS_GUID.CITY as City,

            p.SUPPLIER_GUID.COMPANY_NAME as CompanyName,

            p.SUPPLIER_GUID.ADDRESS_GUID.COUNTRY as Country,

            po_orders

        };



    // ==================================================
    // AGGREGATION VIEW
    // ==================================================

    define view CProductValuView as
    select from ProductView {

        key ProductId,

        key Category,

        key Country,

        key po_orders.CurrencyCode as CurrencyCode,

        sum(po_orders.GrossAmount) as POGrossAmount

    }

    group by

        ProductId,

        Category,

        Country,

        po_orders.CurrencyCode;
}