import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandStoryFourAsinModule: Hashable, Sendable, JSON.Coded {
        public var title: Amazon.SellingPartner.APlusContent.TextComponent
        @Named("asinImages")
        public var asinImages: [Amazon.SellingPartner.APlusContent.AsinImages]
        @Named("brandStoreId")
        public var brandStoreId: Amazon.SellingPartner.APlusContent.TextComponent?

        public init(
            title: Amazon.SellingPartner.APlusContent.TextComponent,
            asinImages: [Amazon.SellingPartner.APlusContent.AsinImages],
            brandStoreId: Amazon.SellingPartner.APlusContent.TextComponent? = nil
        ) {
            self.title = title
            self.asinImages = asinImages
            self.brandStoreId = brandStoreId
        }
    }
}
