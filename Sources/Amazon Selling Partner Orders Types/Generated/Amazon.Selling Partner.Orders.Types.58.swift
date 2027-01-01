import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemTaxCollection: Hashable, Sendable, JSON.Coded {
        public var model: String?
        @Named("responsibleParty")
        public var responsibleParty: String?

        public init(model: String? = nil, responsibleParty: String? = nil) {
            self.model = model
            self.responsibleParty = responsibleParty
        }
    }
}
