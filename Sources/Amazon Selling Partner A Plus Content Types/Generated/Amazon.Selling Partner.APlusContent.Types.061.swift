import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandStoryFourAsinModule: Hashable, Sendable, JSON.Coded {
        public var title: Amazon.`Selling Partner`.APlusContent.TextComponent
        @Named("asinImages")
        public var asinImages: [Amazon.`Selling Partner`.APlusContent.AsinImages]
        @Named("brandStoreId")
        public var brandStoreId: Amazon.`Selling Partner`.APlusContent.TextComponent?

        public init(
            title: Amazon.`Selling Partner`.APlusContent.TextComponent,
            asinImages: [Amazon.`Selling Partner`.APlusContent.AsinImages],
            brandStoreId: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil
        ) {
            self.title = title
            self.asinImages = asinImages
            self.brandStoreId = brandStoreId
        }
    }
}
