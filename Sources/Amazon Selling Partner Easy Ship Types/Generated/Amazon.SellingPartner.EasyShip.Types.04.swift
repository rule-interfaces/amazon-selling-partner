import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.EasyShip {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Package: Hashable, Sendable, JSON.Coded {
        @Named("scheduledPackageId")
        public var scheduledPackageId: Amazon.SellingPartner.EasyShip.ScheduledPackageId
        @Named("packageDimensions")
        public var packageDimensions: Amazon.SellingPartner.EasyShip.Dimensions
        @Named("packageWeight")
        public var packageWeight: Amazon.SellingPartner.EasyShip.Weight
        @Named("packageTimeSlot")
        public var packageTimeSlot: Amazon.SellingPartner.EasyShip.TimeSlot
        @Named("packageItems")
        public var packageItems: [Amazon.SellingPartner.EasyShip.Item]?
        @Named("packageIdentifier")
        public var packageIdentifier: String?
        public var invoice: Amazon.SellingPartner.EasyShip.InvoiceData?
        @Named("packageStatus")
        public var packageStatus: Amazon.SellingPartner.EasyShip.Package.PackageStatus?
        @Named("trackingDetails")
        public var trackingDetails: Amazon.SellingPartner.EasyShip.TrackingDetails?

        public init(
            scheduledPackageId: Amazon.SellingPartner.EasyShip.ScheduledPackageId,
            packageDimensions: Amazon.SellingPartner.EasyShip.Dimensions,
            packageWeight: Amazon.SellingPartner.EasyShip.Weight,
            packageTimeSlot: Amazon.SellingPartner.EasyShip.TimeSlot,
            packageItems: [Amazon.SellingPartner.EasyShip.Item]? = nil,
            packageIdentifier: String? = nil,
            invoice: Amazon.SellingPartner.EasyShip.InvoiceData? = nil,
            packageStatus: Amazon.SellingPartner.EasyShip.Package.PackageStatus? = nil,
            trackingDetails: Amazon.SellingPartner.EasyShip.TrackingDetails? = nil
        ) {
            self.scheduledPackageId = scheduledPackageId
            self.packageDimensions = packageDimensions
            self.packageWeight = packageWeight
            self.packageTimeSlot = packageTimeSlot
            self.packageItems = packageItems
            self.packageIdentifier = packageIdentifier
            self.invoice = invoice
            self.packageStatus = packageStatus
            self.trackingDetails = trackingDetails
        }
    }
}

extension Amazon.SellingPartner.EasyShip.Package.PackageStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ReadyForPickup": .readyForPickup
            case "PickedUp": .pickedUp
            case "AtOriginFC": .atOriginFc
            case "AtDestinationFC": .atDestinationFc
            case "Delivered": .delivered
            case "Rejected": .rejected
            case "Undeliverable": .undeliverable
            case "ReturnedToSeller": .returnedToSeller
            case "LostInTransit": .lostInTransit
            case "LabelCanceled": .labelCanceled
            case "DamagedInTransit": .damagedInTransit
            case "OutForDelivery": .outForDelivery
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .readyForPickup: "ReadyForPickup"
        case .pickedUp: "PickedUp"
        case .atOriginFc: "AtOriginFC"
        case .atDestinationFc: "AtDestinationFC"
        case .delivered: "Delivered"
        case .rejected: "Rejected"
        case .undeliverable: "Undeliverable"
        case .returnedToSeller: "ReturnedToSeller"
        case .lostInTransit: "LostInTransit"
        case .labelCanceled: "LabelCanceled"
        case .damagedInTransit: "DamagedInTransit"
        case .outForDelivery: "OutForDelivery"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.EasyShip.Package {
    public enum PackageStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case readyForPickup
        case pickedUp
        case atOriginFc
        case atDestinationFc
        case delivered
        case rejected
        case undeliverable
        case returnedToSeller
        case lostInTransit
        case labelCanceled
        case damagedInTransit
        case outForDelivery
        case other(String)
    }
}
