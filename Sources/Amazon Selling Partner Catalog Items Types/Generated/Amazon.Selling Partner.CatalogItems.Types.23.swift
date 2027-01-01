public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CatalogItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemContributor: Hashable, Sendable, JSON.Coded {
        public var role: Amazon.`Selling Partner`.CatalogItems.ItemContributorRole
        public var value: String

        public init(role: Amazon.`Selling Partner`.CatalogItems.ItemContributorRole, value: String) {
            self.role = role
            self.value = value
        }
    }
}
