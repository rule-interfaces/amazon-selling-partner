public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayoutStatusEntry: Hashable, Sendable, JSON.Coded {
        public var status: Amazon.`Selling Partner`.Transfers.PayoutStatusEntry.Status
        @Named("lastUpdatedDate")
        public var lastUpdatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("failureReason")
        public var failureReason: String?

        public init(status: Amazon.`Selling Partner`.Transfers.PayoutStatusEntry.Status, lastUpdatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, failureReason: String? = nil) {
            self.status = status
            self.lastUpdatedDate = lastUpdatedDate
            self.failureReason = failureReason
        }
    }
}

extension Amazon.`Selling Partner`.Transfers.PayoutStatusEntry.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STARTED": .started
            case "IN_TRANSIT": .inTransit
            case "PAID": .paid
            case "FAILED": .failed
            case "CANCELLED": .cancelled
            case "NO_PAYOUT": .noPayout
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .started: "STARTED"
        case .inTransit: "IN_TRANSIT"
        case .paid: "PAID"
        case .failed: "FAILED"
        case .cancelled: "CANCELLED"
        case .noPayout: "NO_PAYOUT"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Transfers.PayoutStatusEntry {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case started
        case inTransit
        case paid
        case failed
        case cancelled
        case noPayout
        case other(String)
    }
}
