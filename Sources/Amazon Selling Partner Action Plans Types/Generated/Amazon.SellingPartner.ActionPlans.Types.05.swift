public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.SellingPartner.ActionPlans {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionPlan: Hashable, Sendable, JSON.Coded {
        @Named("actionPlanId")
        public var actionPlanId: String
        public var status: [Amazon.SellingPartner.ActionPlans.ActionPlan.Status]
        public var type: Amazon.SellingPartner.ActionPlans.ActionPlanType?
        public var references: Amazon.SellingPartner.ActionPlans.PlanReferences?
        public var inputs: [String: Amazon.SellingPartner.ActionPlans.InputValue]?
        @Named("createdDate")
        public var createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastUpdatedDate")
        public var lastUpdatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("acceptedDate")
        public var acceptedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("completedDate")
        public var completedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var steps: [Amazon.SellingPartner.ActionPlans.PlanStep]?
        @Named("startedDate")
        public var startedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("displayName")
        public var displayName: Amazon.SellingPartner.ActionPlans.LocalizedText?
        @Named("actionItems")
        public var actionItems: [Amazon.SellingPartner.ActionPlans.ActionItem]?

        public init(
            actionPlanId: String,
            status: [Amazon.SellingPartner.ActionPlans.ActionPlan.Status],
            type: Amazon.SellingPartner.ActionPlans.ActionPlanType? = nil,
            references: Amazon.SellingPartner.ActionPlans.PlanReferences? = nil,
            inputs: [String: Amazon.SellingPartner.ActionPlans.InputValue]? = nil,
            createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastUpdatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            acceptedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            completedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            steps: [Amazon.SellingPartner.ActionPlans.PlanStep]? = nil,
            startedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            displayName: Amazon.SellingPartner.ActionPlans.LocalizedText? = nil,
            actionItems: [Amazon.SellingPartner.ActionPlans.ActionItem]? = nil
        ) {
            self.actionPlanId = actionPlanId
            self.status = status
            self.type = type
            self.references = references
            self.inputs = inputs
            self.createdDate = createdDate
            self.lastUpdatedDate = lastUpdatedDate
            self.acceptedDate = acceptedDate
            self.completedDate = completedDate
            self.steps = steps
            self.startedDate = startedDate
            self.displayName = displayName
            self.actionItems = actionItems
        }
    }
}

extension Amazon.SellingPartner.ActionPlans.ActionPlan.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DRAFT": .draft
            case "PENDING_SELLING_PARTNER": .pendingSellingPartner
            case "PROCESSING": .processing
            case "DONE": .done
            case "CANCELLED": .cancelled
            case "PARTIAL": .partial
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "DRAFT"
        case .pendingSellingPartner: "PENDING_SELLING_PARTNER"
        case .processing: "PROCESSING"
        case .done: "DONE"
        case .cancelled: "CANCELLED"
        case .partial: "PARTIAL"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.ActionPlans.ActionPlan {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case pendingSellingPartner
        case processing
        case done
        case cancelled
        case partial
        case other(String)
    }
}
