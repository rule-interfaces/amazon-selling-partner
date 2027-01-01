public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelectedDeliveryWindow: Hashable, Sendable, JSON.Coded {
        @Named("availabilityType")
        public var availabilityType: String
        @Named("deliveryWindowOptionId")
        public var deliveryWindowOptionId: String
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("editableUntil")
        public var editableUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            availabilityType: String,
            deliveryWindowOptionId: String,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            editableUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.availabilityType = availabilityType
            self.deliveryWindowOptionId = deliveryWindowOptionId
            self.endDate = endDate
            self.startDate = startDate
            self.editableUntil = editableUntil
        }
    }
}
