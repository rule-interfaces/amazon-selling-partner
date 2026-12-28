public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.SellingPartner.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransportLabel: Hashable, Sendable, JSON.Coded {
        @Named("labelCreateDateTime")
        public var labelCreateDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("shipmentInformation")
        public var shipmentInformation: Amazon.SellingPartner.VendorShipments.ShipmentInformation?
        @Named("labelData")
        public var labelData: [Amazon.SellingPartner.VendorShipments.LabelData]?

        @inline(never)
        public init(
            labelCreateDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            shipmentInformation: Amazon.SellingPartner.VendorShipments.ShipmentInformation? = nil,
            labelData: [Amazon.SellingPartner.VendorShipments.LabelData]? = nil
        ) {
            self.labelCreateDateTime = labelCreateDateTime
            self.shipmentInformation = shipmentInformation
            self.labelData = labelData
        }
    }
}
