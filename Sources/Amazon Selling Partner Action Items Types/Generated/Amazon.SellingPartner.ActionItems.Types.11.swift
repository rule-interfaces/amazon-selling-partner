public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Amazon.SellingPartner.ActionItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resolution: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var definition: Amazon.SellingPartner.ActionItems.ResolutionDefinitionRef
        public var description: Amazon.SellingPartner.ActionItems.LocalizedText?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("actionPlans")
        public var actionPlans: [Amazon.SellingPartner.ActionItems.ActionPlanReference]?

        public init(
            type: String,
            definition: Amazon.SellingPartner.ActionItems.ResolutionDefinitionRef,
            description: Amazon.SellingPartner.ActionItems.LocalizedText? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            actionPlans: [Amazon.SellingPartner.ActionItems.ActionPlanReference]? = nil
        ) {
            self.type = type
            self.definition = definition
            self.description = description
            self.url = url
            self.actionPlans = actionPlans
        }
    }
}
