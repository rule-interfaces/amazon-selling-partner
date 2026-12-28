import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AsinImages: Hashable, Sendable, JSON.Coded {
        @Named("asinImage")
        public var asinImage: Amazon.SellingPartner.APlusContent.AsinImage

        public init(asinImage: Amazon.SellingPartner.APlusContent.AsinImage) {
            self.asinImage = asinImage
        }
    }
}
