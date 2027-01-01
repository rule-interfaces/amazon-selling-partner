public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AvailabilityRecord: Hashable, Sendable, JSON.Coded {
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("endTime")
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var recurrence: Amazon.`Selling Partner`.Services.Recurrence?
        public var capacity: Int64?

        public init(
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            recurrence: Amazon.`Selling Partner`.Services.Recurrence? = nil,
            capacity: Int64? = nil
        ) {
            self.startTime = startTime
            self.endTime = endTime
            self.recurrence = recurrence
            self.capacity = capacity
        }
    }
}
