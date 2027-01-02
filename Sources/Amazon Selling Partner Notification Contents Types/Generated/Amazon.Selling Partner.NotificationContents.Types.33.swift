import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FulfillmentOrderStatusTracking: Hashable, Sendable, JSON.Coded {
        public var carrier: Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatusTracking.Carrier?
        public var amazon: Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatusTracking.AmazonValue?
        @Rest
        public var additional: [String: JSON]

        public init(
            carrier: Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatusTracking.Carrier? = nil,
            amazon: Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatusTracking.AmazonValue? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.carrier = carrier
            self.amazon = amazon
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatusTracking {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Carrier: Hashable, Sendable, JSON.Coded {
        @Named("carrierCode")
        public var carrierCode: String
        @Named("trackingNumber")
        public var trackingNumber: String?
        @Rest
        public var additional: [String: JSON]

        public init(carrierCode: String, trackingNumber: String? = nil, additional: [String: JSON] = [:]) {
            self.carrierCode = carrierCode
            self.trackingNumber = trackingNumber
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.FulfillmentOrderStatusTracking {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AmazonValue: Hashable, Sendable, JSON.Coded {
        @Named("trackingNumber")
        public var trackingNumber: String?
        @Rest
        public var additional: [String: JSON]

        public init(trackingNumber: String? = nil, additional: [String: JSON] = [:]) {
            self.trackingNumber = trackingNumber
            self.additional = additional
        }
    }
}
