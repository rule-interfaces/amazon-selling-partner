import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Promotions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandSegmentDetails: Hashable, Sendable, JSON.Coded {
        @Named("brandId")
        public var brandId: String

        public init(brandId: String) {
            self.brandId = brandId
        }
    }
}
