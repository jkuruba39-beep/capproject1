namespace jagu.common; // Defines a reusable namespace for common types and aspects

using { sap, Currency, temporal, managed } from '@sap/cds/common';
// Imports standard SAP CAP common features:
// sap       → SAP-specific annotations
// Currency  → predefined currency type
// temporal  → supports time-based validity (validFrom/validTo)
// managed   → auto fields like createdAt, createdBy, etc.


// ---------------- ENUM TYPE ----------------

type Gender : String(1) enum {
// Defines a custom type "Gender" with fixed allowed values (enum)
// Stored as 1-character string in DB

    male         = 'M'; // Male
    female       = 'F'; // Female
    nonBinary    = 'N'; // Non-binary
    noDisclosure = 'D'; // Prefer not to disclose
    selfDescribe = 'S'; // Custom/self-described
};


// ---------------- VALIDATED TYPES ----------------

type PhoneNumber : String(30)
    @assert.format: '^[0-9]{10}$';
// Custom type for phone numbers
// Regex ensures exactly 10 digits (no letters/symbols allowed)
// CAP will validate input automatically


type Email : String(255)
    @assert.format: '^[\\w.-]+@[\\w.-]+\\.[a-zA-Z]{2,}$';
// Custom email type with regex validation
// Ensures proper email format like example@mail.com
// Double backslash needed in CDS for escaping


// ---------------- AMOUNT TYPE ----------------

type AmountT : Decimal(15,2) @(
    Semantics.amount.currencyCode: 'CURRENCY_CODE',
    sap.unit: 'CURRENCY_CODE'
);
// Defines a reusable decimal type for monetary values
// Precision: 15 digits total, 2 decimal places
// Annotations:
// - Semantics.amount.currencyCode → links amount to currency field
// - sap.unit → tells UI (like Fiori) that this field has currency unit


// ---------------- ASPECT (REUSABLE STRUCTURE) ----------------

aspect Amount {
// Aspect = reusable group of fields (like inheritance/mixin)
// Can be applied to entities using: entity X : common.Amount

    CURRENCY_CODE : String(4); // Currency key (e.g., USD, INR)

    GROSS_AMOUNT  : AmountT; // Total amount before deductions
    NET_AMOUNT    : AmountT; // Final amount after deductions
    TAX_AMOUNT    : AmountT; // Tax component
}