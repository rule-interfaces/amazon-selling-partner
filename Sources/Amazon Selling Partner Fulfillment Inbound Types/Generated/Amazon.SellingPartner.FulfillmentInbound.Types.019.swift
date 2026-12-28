public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentUpdatePreview: Hashable, Sendable, JSON.Coded {
        @Named("contentUpdatePreviewId")
        public var contentUpdatePreviewId: String
        public var expiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("requestedUpdates")
        public var requestedUpdates: Amazon.SellingPartner.FulfillmentInbound.RequestedUpdates
        @Named("transportationOption")
        public var transportationOption: Amazon.SellingPartner.FulfillmentInbound.TransportationOption

        public init(
            contentUpdatePreviewId: String,
            expiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            requestedUpdates: Amazon.SellingPartner.FulfillmentInbound.RequestedUpdates,
            transportationOption: Amazon.SellingPartner.FulfillmentInbound.TransportationOption
        ) {
            self.contentUpdatePreviewId = contentUpdatePreviewId
            self.expiration = expiration
            self.requestedUpdates = requestedUpdates
            self.transportationOption = transportationOption
        }
    }
}
