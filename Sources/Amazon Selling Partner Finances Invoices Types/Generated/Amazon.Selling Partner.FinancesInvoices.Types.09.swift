import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesInvoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelatedIdentifier: Hashable, Sendable, JSON.Coded {
        @Named("relatedIdentifierName")
        public var relatedIdentifierName: Amazon.`Selling Partner`.FinancesInvoices.RelatedIdentifier.RelatedIdentifierName
        @Named("relatedIdentifierValue")
        public var relatedIdentifierValue: [String]

        public init(relatedIdentifierName: Amazon.`Selling Partner`.FinancesInvoices.RelatedIdentifier.RelatedIdentifierName, relatedIdentifierValue: [String]) {
            self.relatedIdentifierName = relatedIdentifierName
            self.relatedIdentifierValue = relatedIdentifierValue
        }
    }
}

extension Amazon.`Selling Partner`.FinancesInvoices.RelatedIdentifier.RelatedIdentifierName {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PAYEE_CODE": .payeeCode
            case "PURCHASE_ORDER_IDS": .purchaseOrderIds
            case "SHORTAGE_INVOICE_IDS": .shortageInvoiceIds
            case "ASN_IDS": .asnIds
            case "RETURN_IDS": .returnIds
            case "AGREEMENT_IDS": .agreementIds
            case "PRODUCT_LINE": .productLine
            case "VENDOR_CODE": .vendorCode
            case "UNIQUE_PAYMENT_IDS": .uniquePaymentIds
            case "WAREHOUSE_ID": .warehouseId
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .payeeCode: "PAYEE_CODE"
        case .purchaseOrderIds: "PURCHASE_ORDER_IDS"
        case .shortageInvoiceIds: "SHORTAGE_INVOICE_IDS"
        case .asnIds: "ASN_IDS"
        case .returnIds: "RETURN_IDS"
        case .agreementIds: "AGREEMENT_IDS"
        case .productLine: "PRODUCT_LINE"
        case .vendorCode: "VENDOR_CODE"
        case .uniquePaymentIds: "UNIQUE_PAYMENT_IDS"
        case .warehouseId: "WAREHOUSE_ID"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FinancesInvoices.RelatedIdentifier {
    public enum RelatedIdentifierName: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case payeeCode
        case purchaseOrderIds
        case shortageInvoiceIds
        case asnIds
        case returnIds
        case agreementIds
        case productLine
        case vendorCode
        case uniquePaymentIds
        case warehouseId
        case other(String)
    }
}
