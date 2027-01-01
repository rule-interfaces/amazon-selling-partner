import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FinanceRemittance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelatedItemIdentifier: Hashable, Sendable, JSON.Coded {
        @Named("relatedIdentifierName")
        public var relatedIdentifierName: String
        @Named("relatedIdentifierValue")
        public var relatedIdentifierValue: [String]

        public init(relatedIdentifierName: String, relatedIdentifierValue: [String]) {
            self.relatedIdentifierName = relatedIdentifierName
            self.relatedIdentifierValue = relatedIdentifierValue
        }
    }
}
