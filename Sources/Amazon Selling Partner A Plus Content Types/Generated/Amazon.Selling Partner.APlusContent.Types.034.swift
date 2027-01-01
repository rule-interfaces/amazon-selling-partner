public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardProductDescriptionModule: Hashable, Sendable, JSON.Coded {
        public var body: Amazon.`Selling Partner`.APlusContent.ParagraphComponent

        public init(body: Amazon.`Selling Partner`.APlusContent.ParagraphComponent) {
            self.body = body
        }
    }
}
