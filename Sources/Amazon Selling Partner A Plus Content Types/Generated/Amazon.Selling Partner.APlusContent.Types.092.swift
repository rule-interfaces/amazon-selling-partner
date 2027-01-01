import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AsinImages: Hashable, Sendable, JSON.Coded {
        @Named("asinImage")
        public var asinImage: Amazon.`Selling Partner`.APlusContent.AsinImage

        public init(asinImage: Amazon.`Selling Partner`.APlusContent.AsinImage) {
            self.asinImage = asinImage
        }
    }
}
