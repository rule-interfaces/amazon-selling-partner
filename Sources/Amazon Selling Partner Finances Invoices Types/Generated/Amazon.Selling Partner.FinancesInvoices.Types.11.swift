import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesInvoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemIdentifier: Hashable, Sendable, JSON.Coded {
        @Named("itemIdentifierName")
        public var itemIdentifierName: Amazon.`Selling Partner`.FinancesInvoices.ItemIdentifier.ItemIdentifierName
        @Named("itemIdentifierValue")
        public var itemIdentifierValue: String

        public init(itemIdentifierName: Amazon.`Selling Partner`.FinancesInvoices.ItemIdentifier.ItemIdentifierName, itemIdentifierValue: String) {
            self.itemIdentifierName = itemIdentifierName
            self.itemIdentifierValue = itemIdentifierValue
        }
    }
}

extension Amazon.`Selling Partner`.FinancesInvoices.ItemIdentifier.ItemIdentifierName {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ASIN": .asin
            case "EXTERNAL_ID": .externalId
            case "SKU": .sku
            case "UPC": .upc
            case "EAN": .ean
            case "ISBN": .isbn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asin: "ASIN"
        case .externalId: "EXTERNAL_ID"
        case .sku: "SKU"
        case .upc: "UPC"
        case .ean: "EAN"
        case .isbn: "ISBN"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FinancesInvoices.ItemIdentifier {
    public enum ItemIdentifierName: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asin
        case externalId
        case sku
        case upc
        case ean
        case isbn
        case other(String)
    }
}
