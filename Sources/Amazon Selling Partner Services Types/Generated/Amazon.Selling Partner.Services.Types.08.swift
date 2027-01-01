public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppointmentTimeInput: Hashable, Sendable, JSON.Coded {
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("durationInMinutes")
        public var durationInMinutes: Int64?

        public init(startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, durationInMinutes: Int64? = nil) {
            self.startTime = startTime
            self.durationInMinutes = durationInMinutes
        }
    }
}
