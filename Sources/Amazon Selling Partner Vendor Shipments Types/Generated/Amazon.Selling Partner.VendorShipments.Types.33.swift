import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CartonReferenceDetails: Hashable, Sendable, JSON.Coded {
        @Named("cartonReferenceNumbers")
        public var cartonReferenceNumbers: [String]
        @Named("cartonCount")
        public var cartonCount: Int64?

        public init(cartonReferenceNumbers: [String], cartonCount: Int64? = nil) {
            self.cartonReferenceNumbers = cartonReferenceNumbers
            self.cartonCount = cartonCount
        }
    }
}
