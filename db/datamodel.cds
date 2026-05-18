namespace jagu.db; // Defines unique namespace for this data model (used to avoid naming conflicts)

using { cuid } from '@sap/cds/common'; // Imports cuid → auto-generates UUID primary key (ID)
using { jagu.common as common } from './common'; // Imports custom reusable types (Gender, Email, etc.)

context master { // Logical grouping of master data entities

    entity businesspartner { // Represents business partner (customer/vendor)
        key NODE_KEY      : String(32); // Primary key (manually defined instead of cuid)
        BP_ROLE           : String(2);  // Role of BP (e.g., Customer, Vendor)
        EMAIL_ADDRESS     : String(64); // Email (no validation applied yet)
        PHONE_NUMBER      : String(14); // Phone number
        FAX_NUMBER        : String(64); // Fax number
        WEB_ADDRESS       : String(64); // Website URL
        ADDRESS_GUID      : Association  to address; // Stores reference to address (currently NOT an association)
        BP_ID             : String(16); // Business Partner ID (external/business key)
        COMPANY_NAME      : String(80); // Company name
    }

     annotate master.businesspartner with {

    NODE_KEY @Common.Label: '{i18n>bp_key}';
    BP_ROLE @Common.Label: '{i18n>bp_role}';
    COMPANY_NAME @Common.Label:'{i18n>company_name}';

};

    entity address { // Stores address/location details
        key NODE_KEY   : String(32); // Primary key
        CITY           : String(64); // City name
        POSTAL_CODE    : String(14); // Postal/ZIP code
        STREET         : String(64); // Street name
        BUILDING       : String(64); // Building info
        COUNTRY        : String(2);  // Country code (ISO-like)
        VAL_START_DATE : Date; // Validity start date (time-dependent data)
        VAL_END_DATE   : Date; // Validity end date
        LATITUDE       : Decimal(9,6); // Geo latitude (precision up to 6 decimals)
        LONGITUDE      : Decimal(9,6); // Geo longitude
    }
   entity product {
    key NODE_KEY        : UUID;
    PRODUCT_ID          : String(10);
    TYPE_CODE           : String(2);
    CATEGORY            : String(32);
    DESCRIPTION         : String(225);
    SUPPLIER_GUID       : Association to master.businesspartner;
    TAX_TARIF_CODE      : Integer;
    MEASURE_UNIT        : String(2);
    WEIGHT_MEASURE      : Decimal(5,2);
    WEIGHT_UNIT         : String(2);
    CURRENCY_CODE       : String(4);
    PRICE               : Decimal(15,2);
    WIDTH               : Decimal(5,2);
    DEPTH               : Decimal(5,2);
    HEIGHT              : Decimal(5,2);
    DIM_UNIT            : String(2);

}

    entity purchaseorder : common.Amount {
        key NODE_KEY      : UUID; // Primary key (UUID)
        PO_ID             : String(20); // Purchase Order number (business ID)
        PARTNER_GUID      : Association to businesspartner; 
        LIFECYCLE_STATUS  : String(1); // Status (e.g., created, approved)
        OVERALL_STATUS    : String(1); // Overall processing status
        Items : Association to many poitem // One PO → Many Items (association with manual ON condition)
            on Items.PARENT_KEY = NODE_KEY;   // Links PO.NODE_KEY to poitem.PARENT_KEY
    }

    // ---------------- PURCHASE ORDER ITEM ----------------

    entity poitem : common.Amount { // PO line item (inherits amount fields)
        key NODE_KEY   : UUID; // Unique item ID
        PARENT_KEY     : UUID; // Stores reference to parent PO (manual foreign key)
        PO_ITEM_POS    : Integer; // Item position number (10, 20, etc.)
        PRODUCT_GUID : Association to product;          // Association to product (each item refers to one product// CAP will generate foreign key column automatically
        
    }
     entity employee : cuid { // Employee entity with auto-generated UUID key (ID)
        nameFirst   : String(40); // First name
        nameMiddle  : String(40); // Middle name
        nameLast    : String(40); // Last name
        sex         : common.Gender; // Uses enum type (controlled values like M/F/N)
        language    : String(1);     // Language code (can be improved to ISO standard)
        phoneNumber : common.PhoneNumber; // Uses validated type (format enforced)
        email       : common.Email;       // Uses validated email type
        loginName   : String(12); // System login name
        accountNumber : String(16); // Bank account number
        bankIdNumber  : String(12); // Bank ID (like IFSC)
        bankName      : String(12); // Bank name
     }

    

    

}
  