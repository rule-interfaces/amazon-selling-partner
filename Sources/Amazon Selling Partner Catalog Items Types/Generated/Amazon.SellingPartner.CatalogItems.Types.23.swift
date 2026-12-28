public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.CatalogItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemContributor: Hashable, Sendable, JSON.Coded {
        public var role: Amazon.SellingPartner.CatalogItems.ItemContributorRole
        public var value: String

        public init(role: Amazon.SellingPartner.CatalogItems.ItemContributorRole, value: String) {
            self.role = role
            self.value = value
        }
    }
}
