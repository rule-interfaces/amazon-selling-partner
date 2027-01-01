public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CollectFreightPickupDetails: Hashable, Sendable, JSON.Coded {
        @Named("requestedPickUp")
        public var requestedPickUp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("scheduledPickUp")
        public var scheduledPickUp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("carrierAssignmentDate")
        public var carrierAssignmentDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            requestedPickUp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            scheduledPickUp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            carrierAssignmentDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.requestedPickUp = requestedPickUp
            self.scheduledPickUp = scheduledPickUp
            self.carrierAssignmentDate = carrierAssignmentDate
        }
    }
}
