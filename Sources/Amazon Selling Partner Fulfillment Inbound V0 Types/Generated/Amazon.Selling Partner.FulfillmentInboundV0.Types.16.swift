public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInboundV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InboundShipmentItem: Hashable, Sendable, JSON.Coded {
        @Named("SellerSKU")
        public var sellerSku: String
        @Named("QuantityShipped")
        public var quantityShipped: Int32
        @Named("ShipmentId")
        public var shipmentId: String?
        @Named("FulfillmentNetworkSKU")
        public var fulfillmentNetworkSku: String?
        @Named("QuantityReceived")
        public var quantityReceived: Int32?
        @Named("QuantityInCase")
        public var quantityInCase: Int32?
        @Named("ReleaseDate")
        public var releaseDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("PrepDetailsList")
        public var prepDetailsList: [Amazon.`Selling Partner`.FulfillmentInboundV0.PrepDetails]?

        public init(
            sellerSku: String,
            quantityShipped: Int32,
            shipmentId: String? = nil,
            fulfillmentNetworkSku: String? = nil,
            quantityReceived: Int32? = nil,
            quantityInCase: Int32? = nil,
            releaseDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            prepDetailsList: [Amazon.`Selling Partner`.FulfillmentInboundV0.PrepDetails]? = nil
        ) {
            self.sellerSku = sellerSku
            self.quantityShipped = quantityShipped
            self.shipmentId = shipmentId
            self.fulfillmentNetworkSku = fulfillmentNetworkSku
            self.quantityReceived = quantityReceived
            self.quantityInCase = quantityInCase
            self.releaseDate = releaseDate
            self.prepDetailsList = prepDetailsList
        }
    }
}
