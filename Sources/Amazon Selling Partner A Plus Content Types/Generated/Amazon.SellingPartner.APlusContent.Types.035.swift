import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardSingleImageHighlightsModule: Hashable, Sendable, JSON.Coded {
        public var image: Amazon.SellingPartner.APlusContent.ImageComponent?
        public var headline: Amazon.SellingPartner.APlusContent.TextComponent?
        @Named("textBlock1")
        public var textBlock1: Amazon.SellingPartner.APlusContent.StandardTextBlock?
        @Named("textBlock2")
        public var textBlock2: Amazon.SellingPartner.APlusContent.StandardTextBlock?
        @Named("textBlock3")
        public var textBlock3: Amazon.SellingPartner.APlusContent.StandardTextBlock?
        @Named("bulletedListBlock")
        public var bulletedListBlock: Amazon.SellingPartner.APlusContent.StandardHeaderTextListBlock?

        public init(
            image: Amazon.SellingPartner.APlusContent.ImageComponent? = nil,
            headline: Amazon.SellingPartner.APlusContent.TextComponent? = nil,
            textBlock1: Amazon.SellingPartner.APlusContent.StandardTextBlock? = nil,
            textBlock2: Amazon.SellingPartner.APlusContent.StandardTextBlock? = nil,
            textBlock3: Amazon.SellingPartner.APlusContent.StandardTextBlock? = nil,
            bulletedListBlock: Amazon.SellingPartner.APlusContent.StandardHeaderTextListBlock? = nil
        ) {
            self.image = image
            self.headline = headline
            self.textBlock1 = textBlock1
            self.textBlock2 = textBlock2
            self.textBlock3 = textBlock3
            self.bulletedListBlock = bulletedListBlock
        }
    }
}
