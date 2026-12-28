import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliveryInformation: Hashable, Sendable, JSON.Coded {
        @Named("deliveryDocumentList")
        public var deliveryDocumentList: [Amazon.SellingPartner.FulfillmentOutboundV2020.DeliveryDocument]?
        @Named("dropOffLocation")
        public var dropOffLocation: Amazon.SellingPartner.FulfillmentOutboundV2020.DropOffLocation?

        public init(
            deliveryDocumentList: [Amazon.SellingPartner.FulfillmentOutboundV2020.DeliveryDocument]? = nil,
            dropOffLocation: Amazon.SellingPartner.FulfillmentOutboundV2020.DropOffLocation? = nil
        ) {
            self.deliveryDocumentList = deliveryDocumentList
            self.dropOffLocation = dropOffLocation
        }
    }
}
