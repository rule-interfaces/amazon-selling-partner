import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VendorTrafficTrafficByAsin: Hashable, Sendable, JSON.Coded {
        @Named("startDate")
        public var startDate: String
        @Named("endDate")
        public var endDate: String
        public var asin: String
        @Named("glanceViews")
        public var glanceViews: Int64

        public init(startDate: String, endDate: String, asin: String, glanceViews: Int64) {
            self.startDate = startDate
            self.endDate = endDate
            self.asin = asin
            self.glanceViews = glanceViews
        }
    }
}
