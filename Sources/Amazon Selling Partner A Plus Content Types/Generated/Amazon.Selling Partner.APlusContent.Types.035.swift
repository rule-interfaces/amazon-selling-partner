import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardSingleImageHighlightsModule: Hashable, Sendable, JSON.Coded {
        public var image: Amazon.`Selling Partner`.APlusContent.ImageComponent?
        public var headline: Amazon.`Selling Partner`.APlusContent.TextComponent?
        @Named("textBlock1")
        public var textBlock1: Amazon.`Selling Partner`.APlusContent.StandardTextBlock?
        @Named("textBlock2")
        public var textBlock2: Amazon.`Selling Partner`.APlusContent.StandardTextBlock?
        @Named("textBlock3")
        public var textBlock3: Amazon.`Selling Partner`.APlusContent.StandardTextBlock?
        @Named("bulletedListBlock")
        public var bulletedListBlock: Amazon.`Selling Partner`.APlusContent.StandardHeaderTextListBlock?

        public init(
            image: Amazon.`Selling Partner`.APlusContent.ImageComponent? = nil,
            headline: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil,
            textBlock1: Amazon.`Selling Partner`.APlusContent.StandardTextBlock? = nil,
            textBlock2: Amazon.`Selling Partner`.APlusContent.StandardTextBlock? = nil,
            textBlock3: Amazon.`Selling Partner`.APlusContent.StandardTextBlock? = nil,
            bulletedListBlock: Amazon.`Selling Partner`.APlusContent.StandardHeaderTextListBlock? = nil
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
