public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Amazon.`Selling Partner`.ActionItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionPlanReference: Hashable, Sendable, JSON.Coded {
        @Named("actionPlanTemplateId")
        public var actionPlanTemplateId: String
        @Named("actionPlanId")
        public var actionPlanId: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var description: Amazon.`Selling Partner`.ActionItems.LocalizedText?

        public init(
            actionPlanTemplateId: String,
            actionPlanId: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            description: Amazon.`Selling Partner`.ActionItems.LocalizedText? = nil
        ) {
            self.actionPlanTemplateId = actionPlanTemplateId
            self.actionPlanId = actionPlanId
            self.url = url
            self.description = description
        }
    }
}
