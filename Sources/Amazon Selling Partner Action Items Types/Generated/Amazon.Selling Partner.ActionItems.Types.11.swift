public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Amazon.`Selling Partner`.ActionItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resolution: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var definition: Amazon.`Selling Partner`.ActionItems.ResolutionDefinitionRef
        public var description: Amazon.`Selling Partner`.ActionItems.LocalizedText?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("actionPlans")
        public var actionPlans: [Amazon.`Selling Partner`.ActionItems.ActionPlanReference]?

        public init(
            type: String,
            definition: Amazon.`Selling Partner`.ActionItems.ResolutionDefinitionRef,
            description: Amazon.`Selling Partner`.ActionItems.LocalizedText? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            actionPlans: [Amazon.`Selling Partner`.ActionItems.ActionPlanReference]? = nil
        ) {
            self.type = type
            self.definition = definition
            self.description = description
            self.url = url
            self.actionPlans = actionPlans
        }
    }
}
