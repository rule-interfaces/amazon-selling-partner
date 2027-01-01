public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduledDeliveryShipment: Hashable, Sendable, JSON.Coded {
        @Named("scheduledDeliveryServiceType")
        public var scheduledDeliveryServiceType: String?
        @Named("earliestNominatedDeliveryDate")
        public var earliestNominatedDeliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("latestNominatedDeliveryDate")
        public var latestNominatedDeliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            scheduledDeliveryServiceType: String? = nil,
            earliestNominatedDeliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            latestNominatedDeliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.scheduledDeliveryServiceType = scheduledDeliveryServiceType
            self.earliestNominatedDeliveryDate = earliestNominatedDeliveryDate
            self.latestNominatedDeliveryDate = latestNominatedDeliveryDate
        }
    }
}
