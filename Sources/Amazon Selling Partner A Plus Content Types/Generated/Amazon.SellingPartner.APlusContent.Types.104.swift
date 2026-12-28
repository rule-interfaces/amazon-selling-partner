import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageHotSpot: Hashable, Sendable, JSON.Coded {
        @Named("mobileImage")
        public var mobileImage: Amazon.SellingPartner.APlusContent.ImageComponent
        public var title: Amazon.SellingPartner.APlusContent.TextComponent
        @Named("xCoordinate")
        public var xCoordinate: Amazon.SellingPartner.APlusContent.TextComponent
        @Named("yCoordinate")
        public var yCoordinate: Amazon.SellingPartner.APlusContent.TextComponent
        public var description: Amazon.SellingPartner.APlusContent.TextComponent?

        public init(
            mobileImage: Amazon.SellingPartner.APlusContent.ImageComponent,
            title: Amazon.SellingPartner.APlusContent.TextComponent,
            xCoordinate: Amazon.SellingPartner.APlusContent.TextComponent,
            yCoordinate: Amazon.SellingPartner.APlusContent.TextComponent,
            description: Amazon.SellingPartner.APlusContent.TextComponent? = nil
        ) {
            self.mobileImage = mobileImage
            self.title = title
            self.xCoordinate = xCoordinate
            self.yCoordinate = yCoordinate
            self.description = description
        }
    }
}
