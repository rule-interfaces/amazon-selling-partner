public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PackageTrackingDetails: Hashable, Sendable, JSON.Coded {
        @Named("packageNumber")
        public var packageNumber: Int32
        @Named("trackingNumber")
        public var trackingNumber: String?
        @Named("customerTrackingLink")
        public var customerTrackingLink: String?
        @Named("carrierCode")
        public var carrierCode: String?
        @Named("carrierPhoneNumber")
        public var carrierPhoneNumber: String?
        @Named("carrierURL")
        public var carrierUrl: String?
        @Named("shipDate")
        public var shipDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("estimatedArrivalDate")
        public var estimatedArrivalDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("shipToAddress")
        public var shipToAddress: Amazon.`Selling Partner`.FulfillmentOutboundV2020.TrackingAddress?
        @Named("currentStatus")
        public var currentStatus: Amazon.`Selling Partner`.FulfillmentOutboundV2020.PackageTrackingDetails.CurrentStatus?
        @Named("currentStatusDescription")
        public var currentStatusDescription: String?
        @Named("deliveryWindow")
        public var deliveryWindow: Amazon.`Selling Partner`.FulfillmentOutboundV2020.DateRange?
        @Named("signedForBy")
        public var signedForBy: String?
        @Named("additionalLocationInfo")
        public var additionalLocationInfo: Amazon.`Selling Partner`.FulfillmentOutboundV2020.PackageTrackingDetails.AdditionalLocationInfo?
        @Named("trackingEvents")
        public var trackingEvents: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.TrackingEvent]?

        public init(
            packageNumber: Int32,
            trackingNumber: String? = nil,
            customerTrackingLink: String? = nil,
            carrierCode: String? = nil,
            carrierPhoneNumber: String? = nil,
            carrierUrl: String? = nil,
            shipDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            estimatedArrivalDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            shipToAddress: Amazon.`Selling Partner`.FulfillmentOutboundV2020.TrackingAddress? = nil,
            currentStatus: Amazon.`Selling Partner`.FulfillmentOutboundV2020.PackageTrackingDetails.CurrentStatus? = nil,
            currentStatusDescription: String? = nil,
            deliveryWindow: Amazon.`Selling Partner`.FulfillmentOutboundV2020.DateRange? = nil,
            signedForBy: String? = nil,
            additionalLocationInfo: Amazon.`Selling Partner`.FulfillmentOutboundV2020.PackageTrackingDetails.AdditionalLocationInfo? = nil,
            trackingEvents: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.TrackingEvent]? = nil
        ) {
            self.packageNumber = packageNumber
            self.trackingNumber = trackingNumber
            self.customerTrackingLink = customerTrackingLink
            self.carrierCode = carrierCode
            self.carrierPhoneNumber = carrierPhoneNumber
            self.carrierUrl = carrierUrl
            self.shipDate = shipDate
            self.estimatedArrivalDate = estimatedArrivalDate
            self.shipToAddress = shipToAddress
            self.currentStatus = currentStatus
            self.currentStatusDescription = currentStatusDescription
            self.deliveryWindow = deliveryWindow
            self.signedForBy = signedForBy
            self.additionalLocationInfo = additionalLocationInfo
            self.trackingEvents = trackingEvents
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.PackageTrackingDetails.CurrentStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IN_TRANSIT": .inTransit
            case "DELIVERED": .delivered
            case "RETURNING": .returning
            case "RETURNED": .returned
            case "UNDELIVERABLE": .undeliverable
            case "DELAYED": .delayed
            case "AVAILABLE_FOR_PICKUP": .availableForPickup
            case "CUSTOMER_ACTION": .customerAction
            case "UNKNOWN": .unknown
            case "OUT_FOR_DELIVERY": .outForDelivery
            case "DELIVERY_ATTEMPTED": .deliveryAttempted
            case "PICKUP_SUCCESSFUL": .pickupSuccessful
            case "PICKUP_CANCELLED": .pickupCancelled
            case "PICKUP_ATTEMPTED": .pickupAttempted
            case "PICKUP_SCHEDULED": .pickupScheduled
            case "RETURN_REQUEST_ACCEPTED": .returnRequestAccepted
            case "REFUND_ISSUED": .refundIssued
            case "RETURN_RECEIVED_IN_FC": .returnReceivedInFc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inTransit: "IN_TRANSIT"
        case .delivered: "DELIVERED"
        case .returning: "RETURNING"
        case .returned: "RETURNED"
        case .undeliverable: "UNDELIVERABLE"
        case .delayed: "DELAYED"
        case .availableForPickup: "AVAILABLE_FOR_PICKUP"
        case .customerAction: "CUSTOMER_ACTION"
        case .unknown: "UNKNOWN"
        case .outForDelivery: "OUT_FOR_DELIVERY"
        case .deliveryAttempted: "DELIVERY_ATTEMPTED"
        case .pickupSuccessful: "PICKUP_SUCCESSFUL"
        case .pickupCancelled: "PICKUP_CANCELLED"
        case .pickupAttempted: "PICKUP_ATTEMPTED"
        case .pickupScheduled: "PICKUP_SCHEDULED"
        case .returnRequestAccepted: "RETURN_REQUEST_ACCEPTED"
        case .refundIssued: "REFUND_ISSUED"
        case .returnReceivedInFc: "RETURN_RECEIVED_IN_FC"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.PackageTrackingDetails.AdditionalLocationInfo {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AS_INSTRUCTED": .asInstructed
            case "CARPORT": .carport
            case "CUSTOMER_PICKUP": .customerPickup
            case "DECK": .deck
            case "DOOR_PERSON": .doorPerson
            case "FRONT_DESK": .frontDesk
            case "FRONT_DOOR": .frontDoor
            case "GARAGE": .garage
            case "GUARD": .`guard`
            case "MAIL_ROOM": .mailRoom
            case "MAIL_SLOT": .mailSlot
            case "MAILBOX": .mailbox
            case "MC_BOY": .mcBoy
            case "MC_GIRL": .mcGirl
            case "MC_MAN": .mcMan
            case "MC_WOMAN": .mcWoman
            case "NEIGHBOR": .neighbor
            case "OFFICE": .office
            case "OUTBUILDING": .outbuilding
            case "PATIO": .patio
            case "PORCH": .porch
            case "REAR_DOOR": .rearDoor
            case "RECEPTIONIST": .receptionist
            case "RECEIVER": .receiver
            case "SECURE_LOCATION": .secureLocation
            case "SIDE_DOOR": .sideDoor
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asInstructed: "AS_INSTRUCTED"
        case .carport: "CARPORT"
        case .customerPickup: "CUSTOMER_PICKUP"
        case .deck: "DECK"
        case .doorPerson: "DOOR_PERSON"
        case .frontDesk: "FRONT_DESK"
        case .frontDoor: "FRONT_DOOR"
        case .garage: "GARAGE"
        case .`guard`: "GUARD"
        case .mailRoom: "MAIL_ROOM"
        case .mailSlot: "MAIL_SLOT"
        case .mailbox: "MAILBOX"
        case .mcBoy: "MC_BOY"
        case .mcGirl: "MC_GIRL"
        case .mcMan: "MC_MAN"
        case .mcWoman: "MC_WOMAN"
        case .neighbor: "NEIGHBOR"
        case .office: "OFFICE"
        case .outbuilding: "OUTBUILDING"
        case .patio: "PATIO"
        case .porch: "PORCH"
        case .rearDoor: "REAR_DOOR"
        case .receptionist: "RECEPTIONIST"
        case .receiver: "RECEIVER"
        case .secureLocation: "SECURE_LOCATION"
        case .sideDoor: "SIDE_DOOR"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.PackageTrackingDetails {
    public enum CurrentStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inTransit
        case delivered
        case returning
        case returned
        case undeliverable
        case delayed
        case availableForPickup
        case customerAction
        case unknown
        case outForDelivery
        case deliveryAttempted
        case pickupSuccessful
        case pickupCancelled
        case pickupAttempted
        case pickupScheduled
        case returnRequestAccepted
        case refundIssued
        case returnReceivedInFc
        case other(String)
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.PackageTrackingDetails {
    public enum AdditionalLocationInfo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asInstructed
        case carport
        case customerPickup
        case deck
        case doorPerson
        case frontDesk
        case frontDoor
        case garage
        case `guard`
        case mailRoom
        case mailSlot
        case mailbox
        case mcBoy
        case mcGirl
        case mcMan
        case mcWoman
        case neighbor
        case office
        case outbuilding
        case patio
        case porch
        case rearDoor
        case receptionist
        case receiver
        case secureLocation
        case sideDoor
        case other(String)
    }
}
