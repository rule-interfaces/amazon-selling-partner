import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardSingleImageSpecsDetailModule: Hashable, Sendable, JSON.Coded {
        public var headline: Amazon.`Selling Partner`.APlusContent.TextComponent?
        public var image: Amazon.`Selling Partner`.APlusContent.ImageComponent?
        @Named("descriptionHeadline")
        public var descriptionHeadline: Amazon.`Selling Partner`.APlusContent.TextComponent?
        @Named("descriptionBlock1")
        public var descriptionBlock1: Amazon.`Selling Partner`.APlusContent.StandardTextBlock?
        @Named("descriptionBlock2")
        public var descriptionBlock2: Amazon.`Selling Partner`.APlusContent.StandardTextBlock?
        @Named("specificationHeadline")
        public var specificationHeadline: Amazon.`Selling Partner`.APlusContent.TextComponent?
        @Named("specificationListBlock")
        public var specificationListBlock: Amazon.`Selling Partner`.APlusContent.StandardHeaderTextListBlock?
        @Named("specificationTextBlock")
        public var specificationTextBlock: Amazon.`Selling Partner`.APlusContent.StandardTextBlock?

        public init(
            headline: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil,
            image: Amazon.`Selling Partner`.APlusContent.ImageComponent? = nil,
            descriptionHeadline: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil,
            descriptionBlock1: Amazon.`Selling Partner`.APlusContent.StandardTextBlock? = nil,
            descriptionBlock2: Amazon.`Selling Partner`.APlusContent.StandardTextBlock? = nil,
            specificationHeadline: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil,
            specificationListBlock: Amazon.`Selling Partner`.APlusContent.StandardHeaderTextListBlock? = nil,
            specificationTextBlock: Amazon.`Selling Partner`.APlusContent.StandardTextBlock? = nil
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
