import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Promotions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Selection: Hashable, Sendable, JSON.Coded {
        public var type: Amazon.SellingPartner.Promotions.Selection.TypeValue
        @Named("selectionId")
        public var selectionId: String?
        @Named("revisionId")
        public var revisionId: Int64?
        @Named("selectionDetails")
        public var selectionDetails: Amazon.SellingPartner.Promotions.SelectionDetails?

        public init(
            type: Amazon.SellingPartner.Promotions.Selection.TypeValue,
            selectionId: String? = nil,
            revisionId: Int64? = nil,
            selectionDetails: Amazon.SellingPartner.Promotions.SelectionDetails? = nil
        ) {
            self.type = type
            self.selectionId = selectionId
            self.revisionId = revisionId
            self.selectionDetails = selectionDetails
        }
    }
}

extension Amazon.SellingPartner.Promotions.Selection.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CATALOG": .catalog
            case "ITEMS": .items
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .catalog: "CATALOG"
        case .items: "ITEMS"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.Promotions.Selection {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case catalog
        case items
        case other(String)
    }
}
