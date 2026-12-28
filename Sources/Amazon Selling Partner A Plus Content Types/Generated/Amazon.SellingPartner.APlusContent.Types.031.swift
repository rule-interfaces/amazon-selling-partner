import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardImageSidebarModule: Hashable, Sendable, JSON.Coded {
        public var headline: Amazon.SellingPartner.APlusContent.TextComponent?
        @Named("imageCaptionBlock")
        public var imageCaptionBlock: Amazon.SellingPartner.APlusContent.StandardImageCaptionBlock?
        @Named("descriptionTextBlock")
        public var descriptionTextBlock: Amazon.SellingPartner.APlusContent.StandardTextBlock?
        @Named("descriptionListBlock")
        public var descriptionListBlock: Amazon.SellingPartner.APlusContent.StandardTextListBlock?
        @Named("sidebarImageTextBlock")
        public var sidebarImageTextBlock: Amazon.SellingPartner.APlusContent.StandardImageTextBlock?
        @Named("sidebarListBlock")
        public var sidebarListBlock: Amazon.SellingPartner.APlusContent.StandardTextListBlock?

        public init(
            headline: Amazon.SellingPartner.APlusContent.TextComponent? = nil,
            imageCaptionBlock: Amazon.SellingPartner.APlusContent.StandardImageCaptionBlock? = nil,
            descriptionTextBlock: Amazon.SellingPartner.APlusContent.StandardTextBlock? = nil,
            descriptionListBlock: Amazon.SellingPartner.APlusContent.StandardTextListBlock? = nil,
            sidebarImageTextBlock: Amazon.SellingPartner.APlusContent.StandardImageTextBlock? = nil,
            sidebarListBlock: Amazon.SellingPartner.APlusContent.StandardTextListBlock? = nil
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
