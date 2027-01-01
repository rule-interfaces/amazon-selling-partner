public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.ActionPlans {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlanStep: Hashable, Sendable, JSON.Coded {
        @Named("stepId")
        public var stepId: String
        public var mode: Amazon.`Selling Partner`.ActionPlans.PlanStep.Mode
        public var definition: Amazon.`Selling Partner`.ActionPlans.StepDefinitionRef
        public var description: Amazon.`Selling Partner`.ActionPlans.LocalizedText?
        public var dependencies: [String]?
        public var status: [Amazon.`Selling Partner`.ActionPlans.PlanStep.Status]?
        @Named("lastUpdatedDate")
        public var lastUpdatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("completedDate")
        public var completedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var inputs: [String: Amazon.`Selling Partner`.ActionPlans.InputValue]?
        public var outputs: [String: Amazon.`Selling Partner`.ActionPlans.InputValue]?
        @Named("startedDate")
        public var startedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            stepId: String,
            mode: Amazon.`Selling Partner`.ActionPlans.PlanStep.Mode,
            definition: Amazon.`Selling Partner`.ActionPlans.StepDefinitionRef,
            description: Amazon.`Selling Partner`.ActionPlans.LocalizedText? = nil,
            dependencies: [String]? = nil,
            status: [Amazon.`Selling Partner`.ActionPlans.PlanStep.Status]? = nil,
            lastUpdatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            completedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            inputs: [String: Amazon.`Selling Partner`.ActionPlans.InputValue]? = nil,
            outputs: [String: Amazon.`Selling Partner`.ActionPlans.InputValue]? = nil,
            startedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.stepId = stepId
            self.mode = mode
            self.definition = definition
            self.description = description
            self.dependencies = dependencies
            self.status = status
            self.lastUpdatedDate = lastUpdatedDate
            self.completedDate = completedDate
            self.inputs = inputs
            self.outputs = outputs
            self.startedDate = startedDate
        }
    }
}

extension Amazon.`Selling Partner`.ActionPlans.PlanStep.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTOMATED": .automated
            case "MANUAL": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .automated: "AUTOMATED"
        case .manual: "MANUAL"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ActionPlans.PlanStep.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NOT_STARTED": .notStarted
            case "PENDING_DEPENDENCY": .pendingDependency
            case "PENDING_SELLING_PARTNER": .pendingSellingPartner
            case "PROCESSING": .processing
            case "COMPLETED": .completed
            case "SKIPPED": .skipped
            case "SUCCEEDED": .succeeded
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notStarted: "NOT_STARTED"
        case .pendingDependency: "PENDING_DEPENDENCY"
        case .pendingSellingPartner: "PENDING_SELLING_PARTNER"
        case .processing: "PROCESSING"
        case .completed: "COMPLETED"
        case .skipped: "SKIPPED"
        case .succeeded: "SUCCEEDED"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ActionPlans.PlanStep {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automated
        case manual
        case other(String)
    }
}

extension Amazon.`Selling Partner`.ActionPlans.PlanStep {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notStarted
        case pendingDependency
        case pendingSellingPartner
        case processing
        case completed
        case skipped
        case succeeded
        case failed
        case other(String)
    }
}
