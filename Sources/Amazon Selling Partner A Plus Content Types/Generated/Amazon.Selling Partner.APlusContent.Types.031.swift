import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardImageSidebarModule: Hashable, Sendable, JSON.Coded {
        public var headline: Amazon.`Selling Partner`.APlusContent.TextComponent?
        @Named("imageCaptionBlock")
        public var imageCaptionBlock: Amazon.`Selling Partner`.APlusContent.StandardImageCaptionBlock?
        @Named("descriptionTextBlock")
        public var descriptionTextBlock: Amazon.`Selling Partner`.APlusContent.StandardTextBlock?
        @Named("descriptionListBlock")
        public var descriptionListBlock: Amazon.`Selling Partner`.APlusContent.StandardTextListBlock?
        @Named("sidebarImageTextBlock")
        public var sidebarImageTextBlock: Amazon.`Selling Partner`.APlusContent.StandardImageTextBlock?
        @Named("sidebarListBlock")
        public var sidebarListBlock: Amazon.`Selling Partner`.APlusContent.StandardTextListBlock?

        public init(
            headline: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil,
            imageCaptionBlock: Amazon.`Selling Partner`.APlusContent.StandardImageCaptionBlock? = nil,
            descriptionTextBlock: Amazon.`Selling Partner`.APlusContent.StandardTextBlock? = nil,
            descriptionListBlock: Amazon.`Selling Partner`.APlusContent.StandardTextListBlock? = nil,
            sidebarImageTextBlock: Amazon.`Selling Partner`.APlusContent.StandardImageTextBlock? = nil,
            sidebarListBlock: Amazon.`Selling Partner`.APlusContent.StandardTextListBlock? = nil
        ) {
            self.headline = headline
            self.imageCaptionBlock = imageCaptionBlock
            self.descriptionTextBlock = descriptionTextBlock
            self.descriptionListBlock = descriptionListBlock
            self.sidebarImageTextBlock = sidebarImageTextBlock
            self.sidebarListBlock = sidebarListBlock
        }
    }
}
