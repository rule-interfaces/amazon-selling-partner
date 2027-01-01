import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CatalogItemsV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemIdentifier: Hashable, Sendable, JSON.Coded {
        @Named("identifierType")
        public var identifierType: String
        public var identifier: String

        public init(identifierType: String, identifier: String) {
            self.identifierType = identifierType
            self.identifier = identifier
        }
    }
}
