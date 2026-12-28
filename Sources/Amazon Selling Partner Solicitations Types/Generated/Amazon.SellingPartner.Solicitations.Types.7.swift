public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Solicitations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SolicitationsAction: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}
