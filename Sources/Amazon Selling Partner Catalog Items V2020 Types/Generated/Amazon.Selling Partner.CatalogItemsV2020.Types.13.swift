import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CatalogItemsV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClassificationRefinement: Hashable, Sendable, JSON.Coded {
        @Named("numberOfResults")
        public var numberOfResults: Int64
        @Named("displayName")
        public var displayName: String
        @Named("classificationId")
        public var classificationId: String

        public init(numberOfResults: Int64, displayName: String, classificationId: String) {
            self.numberOfResults = numberOfResults
            self.displayName = displayName
            self.classificationId = classificationId
        }
    }
}
