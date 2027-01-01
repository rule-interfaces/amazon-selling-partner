public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FulfillmentPreviewShipment: Hashable, Sendable, JSON.Coded {
        @Named("fulfillmentPreviewItems")
        public var fulfillmentPreviewItems: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.FulfillmentPreviewItem]
        @Named("earliestShipDate")
        public var earliestShipDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("latestShipDate")
        public var latestShipDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("earliestArrivalDate")
        public var earliestArrivalDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("latestArrivalDate")
        public var latestArrivalDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("shippingNotes")
        public var shippingNotes: [String]?

        public init(
            fulfillmentPreviewItems: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.FulfillmentPreviewItem],
            earliestShipDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            latestShipDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            earliestArrivalDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            latestArrivalDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            shippingNotes: [String]? = nil
        ) {
            self.fulfillmentPreviewItems = fulfillmentPreviewItems
            self.earliestShipDate = earliestShipDate
            self.latestShipDate = latestShipDate
            self.earliestArrivalDate = earliestArrivalDate
            self.latestArrivalDate = latestArrivalDate
            self.shippingNotes = shippingNotes
        }
    }
}
