import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageColumns: Hashable, Sendable, JSON.Coded {
        @Named("imageColumn")
        public var imageColumn: Amazon.SellingPartner.APlusContent.ImageColumn

        public init(imageColumn: Amazon.SellingPartner.APlusContent.ImageColumn) {
            self.imageColumn = imageColumn
        }
    }
}
