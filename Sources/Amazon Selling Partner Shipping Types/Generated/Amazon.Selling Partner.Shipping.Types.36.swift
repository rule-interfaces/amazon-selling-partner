import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Label: Hashable, Sendable, JSON.Coded {
        @Named("labelStream")
        public var labelStream: String?
        @Named("labelSpecification")
        public var labelSpecification: Amazon.`Selling Partner`.Shipping.LabelSpecification?

        public init(labelStream: String? = nil, labelSpecification: Amazon.`Selling Partner`.Shipping.LabelSpecification? = nil) {
            self.labelStream = labelStream
            self.labelSpecification = labelSpecification
        }
    }
}
