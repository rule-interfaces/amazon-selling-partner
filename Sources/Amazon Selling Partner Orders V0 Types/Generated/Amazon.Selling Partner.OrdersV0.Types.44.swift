import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxCollection: Hashable, Sendable, JSON.Coded {
        @Named("Model")
        public var model: String?
        @Named("ResponsibleParty")
        public var responsibleParty: String?

        public init(model: String? = nil, responsibleParty: String? = nil) {
            self.model = model
            self.responsibleParty = responsibleParty
        }
    }
}
