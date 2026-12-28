import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InnerContainersDetails: Hashable, Sendable, JSON.Coded {
        @Named("containerCount")
        public var containerCount: Int64?
        @Named("containerSequenceNumbers")
        public var containerSequenceNumbers: [Amazon.SellingPartner.VendorShipments.ContainerSequenceNumbers]?

        public init(containerCount: Int64? = nil, containerSequenceNumbers: [Amazon.SellingPartner.VendorShipments.ContainerSequenceNumbers]? = nil) {
            self.containerCount = containerCount
            self.containerSequenceNumbers = containerSequenceNumbers
        }
    }
}
