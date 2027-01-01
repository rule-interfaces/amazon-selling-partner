import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageColumns: Hashable, Sendable, JSON.Coded {
        @Named("imageColumn")
        public var imageColumn: Amazon.`Selling Partner`.APlusContent.ImageColumn

        public init(imageColumn: Amazon.`Selling Partner`.APlusContent.ImageColumn) {
            self.imageColumn = imageColumn
        }
    }
}
