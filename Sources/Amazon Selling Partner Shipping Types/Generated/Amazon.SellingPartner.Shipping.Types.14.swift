import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrieveShippingLabelResult: Hashable, Sendable, JSON.Coded {
        @Named("labelStream")
        public var labelStream: String
        @Named("labelSpecification")
        public var labelSpecification: Amazon.SellingPartner.Shipping.LabelSpecification

        public init(labelStream: String, labelSpecification: Amazon.SellingPartner.Shipping.LabelSpecification) {
            self.labelStream = labelStream
            self.labelSpecification = labelSpecification
        }
    }
}
