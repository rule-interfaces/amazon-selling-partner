public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardProductDescriptionModule: Hashable, Sendable, JSON.Coded {
        public var body: Amazon.SellingPartner.APlusContent.ParagraphComponent

        public init(body: Amazon.SellingPartner.APlusContent.ParagraphComponent) {
            self.body = body
        }
    }
}
