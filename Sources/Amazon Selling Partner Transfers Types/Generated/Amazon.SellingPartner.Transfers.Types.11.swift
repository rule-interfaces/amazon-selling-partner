import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelatedIdentifier: Hashable, Sendable, JSON.Coded {
        @Named("relatedIdentifierName")
        public var relatedIdentifierName: String
        @Named("relatedIdentifierValue")
        public var relatedIdentifierValue: String

        public init(relatedIdentifierName: String, relatedIdentifierValue: String) {
            self.relatedIdentifierName = relatedIdentifierName
            self.relatedIdentifierValue = relatedIdentifierValue
        }
    }
}
