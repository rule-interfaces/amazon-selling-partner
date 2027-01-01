import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CatalogItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemBrowseClassification: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String
        @Named("classificationId")
        public var classificationId: String
        public var parent: Amazon.`Selling Partner`.CatalogItems.Indirect<Amazon.`Selling Partner`.CatalogItems.ItemBrowseClassification>?

        public init(displayName: String, classificationId: String, parent: Amazon.`Selling Partner`.CatalogItems.Indirect<Amazon.`Selling Partner`.CatalogItems.ItemBrowseClassification>? = nil) {
            self.displayName = displayName
            self.classificationId = classificationId
            self.parent = parent
        }
    }
}
