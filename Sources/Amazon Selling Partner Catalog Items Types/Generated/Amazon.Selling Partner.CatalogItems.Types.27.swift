import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CatalogItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemContributorRole: Hashable, Sendable, JSON.Coded {
        public var value: String
        @Named("displayName")
        public var displayName: String?

        public init(value: String, displayName: String? = nil) {
            self.value = value
            self.displayName = displayName
        }
    }
}
