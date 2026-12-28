import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardTechSpecsModule: Hashable, Sendable, JSON.Coded {
        @Named("specificationList")
        public var specificationList: [Amazon.SellingPartner.APlusContent.StandardTextPairBlock]
        public var headline: Amazon.SellingPartner.APlusContent.TextComponent?
        @Named("tableCount")
        public var tableCount: Int64?

        public init(specificationList: [Amazon.SellingPartner.APlusContent.StandardTextPairBlock], headline: Amazon.SellingPartner.APlusContent.TextComponent? = nil, tableCount: Int64? = nil) {
            self.specificationList = specificationList
            self.headline = headline
            self.tableCount = tableCount
        }
    }
}
