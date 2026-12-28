import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ProductTypeDefinitions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductTypeList: Hashable, Sendable, JSON.Coded {
        @Named("productTypes")
        public var productTypes: [Amazon.SellingPartner.ProductTypeDefinitions.ProductType]
        @Named("productTypeVersion")
        public var productTypeVersion: String

        public init(productTypes: [Amazon.SellingPartner.ProductTypeDefinitions.ProductType], productTypeVersion: String) {
            self.productTypes = productTypes
            self.productTypeVersion = productTypeVersion
        }
    }
}
