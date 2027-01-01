import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LabelData: Hashable, Sendable, JSON.Coded {
        @Named("labelSequenceNumber")
        public var labelSequenceNumber: Int64?
        @Named("labelFormat")
        public var labelFormat: String?
        @Named("carrierCode")
        public var carrierCode: String?
        @Named("trackingId")
        public var trackingId: String?
        public var label: String?

        public init(labelSequenceNumber: Int64? = nil, labelFormat: String? = nil, carrierCode: String? = nil, trackingId: String? = nil, label: String? = nil) {
            self.labelSequenceNumber = labelSequenceNumber
            self.labelFormat = labelFormat
            self.carrierCode = carrierCode
            self.trackingId = trackingId
            self.label = label
        }
    }
}
