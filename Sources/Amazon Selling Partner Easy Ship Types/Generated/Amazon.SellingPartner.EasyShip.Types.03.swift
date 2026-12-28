import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.EasyShip {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListHandoverSlotsResponse: Hashable, Sendable, JSON.Coded {
        @Named("amazonOrderId")
        public var amazonOrderId: String
        @Named("timeSlots")
        public var timeSlots: [Amazon.SellingPartner.EasyShip.TimeSlot]

        public init(amazonOrderId: String, timeSlots: [Amazon.SellingPartner.EasyShip.TimeSlot]) {
            self.amazonOrderId = amazonOrderId
            self.timeSlots = timeSlots
        }
    }
}
