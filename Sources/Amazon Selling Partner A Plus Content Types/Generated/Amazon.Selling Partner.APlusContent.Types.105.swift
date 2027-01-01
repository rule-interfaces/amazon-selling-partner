import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageTextHotSpot: Hashable, Sendable, JSON.Coded {
        @Named("mobileImage")
        public var mobileImage: Amazon.`Selling Partner`.APlusContent.ImageComponent
        public var title: Amazon.`Selling Partner`.APlusContent.TextComponent
        @Named("xCoordinate")
        public var xCoordinate: Amazon.`Selling Partner`.APlusContent.TextComponent
        @Named("yCoordinate")
        public var yCoordinate: Amazon.`Selling Partner`.APlusContent.TextComponent

        public init(
            mobileImage: Amazon.`Selling Partner`.APlusContent.ImageComponent,
            title: Amazon.`Selling Partner`.APlusContent.TextComponent,
            xCoordinate: Amazon.`Selling Partner`.APlusContent.TextComponent,
            yCoordinate: Amazon.`Selling Partner`.APlusContent.TextComponent
        ) {
            self.mobileImage = mobileImage
            self.title = title
            self.xCoordinate = xCoordinate
            self.yCoordinate = yCoordinate
        }
    }
}
