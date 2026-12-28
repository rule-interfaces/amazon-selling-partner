import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardSingleImageSpecsDetailModule: Hashable, Sendable, JSON.Coded {
        public var headline: Amazon.SellingPartner.APlusContent.TextComponent?
        public var image: Amazon.SellingPartner.APlusContent.ImageComponent?
        @Named("descriptionHeadline")
        public var descriptionHeadline: Amazon.SellingPartner.APlusContent.TextComponent?
        @Named("descriptionBlock1")
        public var descriptionBlock1: Amazon.SellingPartner.APlusContent.StandardTextBlock?
        @Named("descriptionBlock2")
        public var descriptionBlock2: Amazon.SellingPartner.APlusContent.StandardTextBlock?
        @Named("specificationHeadline")
        public var specificationHeadline: Amazon.SellingPartner.APlusContent.TextComponent?
        @Named("specificationListBlock")
        public var specificationListBlock: Amazon.SellingPartner.APlusContent.StandardHeaderTextListBlock?
        @Named("specificationTextBlock")
        public var specificationTextBlock: Amazon.SellingPartner.APlusContent.StandardTextBlock?

        public init(
            headline: Amazon.SellingPartner.APlusContent.TextComponent? = nil,
            image: Amazon.SellingPartner.APlusContent.ImageComponent? = nil,
            descriptionHeadline: Amazon.SellingPartner.APlusContent.TextComponent? = nil,
            descriptionBlock1: Amazon.SellingPartner.APlusContent.StandardTextBlock? = nil,
            descriptionBlock2: Amazon.SellingPartner.APlusContent.StandardTextBlock? = nil,
            specificationHeadline: Amazon.SellingPartner.APlusContent.TextComponent? = nil,
            specificationListBlock: Amazon.SellingPartner.APlusContent.StandardHeaderTextListBlock? = nil,
            specificationTextBlock: Amazon.SellingPartner.APlusContent.StandardTextBlock? = nil
        ) {
            self.headline = headline
            self.image = image
            self.descriptionHeadline = descriptionHeadline
            self.descriptionBlock1 = descriptionBlock1
            self.descriptionBlock2 = descriptionBlock2
            self.specificationHeadline = specificationHeadline
            self.specificationListBlock = specificationListBlock
            self.specificationTextBlock = specificationTextBlock
        }
    }
}
