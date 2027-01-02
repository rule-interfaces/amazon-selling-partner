import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentTrackingMilestoneChangedTrackingMilestoneStatus: Hashable, Sendable, JSON.Coded {
        public var code: Amazon.`Selling Partner`.NotificationContents.ShipmentTrackingMilestoneChangedTrackingMilestoneStatus.Code
        public var description: String
        @Named("subCode")
        public var subCode: Amazon.`Selling Partner`.NotificationContents.ShipmentTrackingMilestoneChangedTrackingMilestoneStatus.SubCode?

        public init(
            code: Amazon.`Selling Partner`.NotificationContents.ShipmentTrackingMilestoneChangedTrackingMilestoneStatus.Code,
            description: String,
            subCode: Amazon.`Selling Partner`.NotificationContents.ShipmentTrackingMilestoneChangedTrackingMilestoneStatus.SubCode? = nil
        ) {
            self.code = code
            self.description = description
            self.subCode = subCode
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.ShipmentTrackingMilestoneChangedTrackingMilestoneStatus.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BOOKING_RECEIVED": .bookingReceived
            case "BOOKING_ACCEPTED": .bookingAccepted
            case "ARRIVED_IN_DESTINATION_COUNTRY": .arrivedInDestinationCountry
            case "CARRIER_RECEIVED_SHIPMENT": .carrierReceivedShipment
            case "CARRIER_HOLD": .carrierHold
            case "CUSTOMER_CONTACTED": .customerContacted
            case "CUSTOMER_MOVED": .customerMoved
            case "RECIPIENT_REFUSED_DELIVERY": .recipientRefusedDelivery
            case "ORDER_PREPARING": .orderPreparing
            case "CARRIER_ASSIGNED": .carrierAssigned
            case "CUSTOMS_DELAY": .customsDelay
            case "CONTAINERIZED": .containerized
            case "DAMAGED": .damaged
            case "DELAYED": .delayed
            case "DELIVERY_APPOINTMENT_CONFIRMED": .deliveryAppointmentConfirmed
            case "DELIVERY_ATTEMPTED": .deliveryAttempted
            case "INCORRECT_ADDRESS": .incorrectAddress
            case "IN_TRANSIT_TO_PICKUP": .inTransitToPickup
            case "LOST": .lost
            case "MANIFESTED_NOT_RECEIVED": .manifestedNotReceived
            case "MISSING_MANIFEST": .missingManifest
            case "MISSORTED": .missorted
            case "OUT_FOR_DELIVERY": .outForDelivery
            case "RECEIVED_FROM_CARRIER": .receivedFromCarrier
            case "RETURNED": .returned
            case "SHIPPED": .shipped
            case "UNDELIVERABLE": .undeliverable
            case "UNDELIVERABLE_DESTROY_IN_FIELD": .undeliverableDestroyInField
            case "BOOKING_CONFIRMED": .bookingConfirmed
            case "BOOKING_CANCELLED": .bookingCancelled
            case "PICKED_UP": .pickedUp
            case "ARRIVED": .arrived
            case "DOCUMENTS_RECEIVED_EMBARK_PORT": .documentsReceivedEmbarkPort
            case "DRAY_STOP_OFF": .drayStopOff
            case "ARRIVED_AT_TERMINAL": .arrivedAtTerminal
            case "CUSTOMS_IMPORT_SECURITY_FILED": .customsImportSecurityFiled
            case "CUSTOMS_IMPORT_SECURITY_FILING_ACCEPTED": .customsImportSecurityFilingAccepted
            case "CUSTOMS_DECLARATION_EMBARK_PORT": .customsDeclarationEmbarkPort
            case "CUSTOMS_PROCESSING": .customsProcessing
            case "CUSTOMS_HOLD": .customsHold
            case "CUSTOMS_CLEARED": .customsCleared
            case "LOADED": .loaded
            case "DEPARTED": .departed
            case "RECEIVED_AT_ORIGIN": .receivedAtOrigin
            case "UNLOADED": .unloaded
            case "DOCUMENTS_RECEIVED_DISCHARGE_PORT": .documentsReceivedDischargePort
            case "CUSTOMS_DECLARATION_DISCHARGE_PORT": .customsDeclarationDischargePort
            case "CUSTOMS_HOLD_DISCHARGE_PORT": .customsHoldDischargePort
            case "CUSTOMS_PAYMENT_REQUIRED": .customsPaymentRequired
            case "READY_FOR_CUSTOMER_PICKUP": .readyForCustomerPickup
            case "DEPARTED_TERMINAL": .departedTerminal
            case "LOADED_TRAIN": .loadedTrain
            case "UNLOADED_TRAIN": .unloadedTrain
            case "ARRIVED_AT_DESTINATION_YARD": .arrivedAtDestinationYard
            case "TRAILER_UNLOADING": .trailerUnloading
            case "DELIVERED": .delivered
            case "EMPTY_RETURN": .emptyReturn
            case "ORDER_CANCELLED": .orderCancelled
            case "ARRIVED_AT_RAIL_TERMINAL": .arrivedAtRailTerminal
            case "CARRIER_TRANSFER": .carrierTransfer
            case "CUSTOMER_PICKUP_COMPLETED": .customerPickupCompleted
            case "CUSTOMS_EXCEPTION": .customsException
            case "DELIVERY_ADDRESS_UPDATED": .deliveryAddressUpdated
            case "DELIVERY_CHANGE_REQUESTED": .deliveryChangeRequested
            case "DELIVERY_ESTIMATE_UPDATED": .deliveryEstimateUpdated
            case "DEPARTED_RAIL_TERMINAL": .departedRailTerminal
            case "PICKUP_FAILED": .pickupFailed
            case "READY_FOR_DELIVERY": .readyForDelivery
            case "RETURN_DROPPED_OFF": .returnDroppedOff
            case "RETURN_IN_TRANSIT": .returnInTransit
            case "RETURN_PICKED_UP": .returnPickedUp
            case "RETURN_RECEIVED": .returnReceived
            case "SORTED": .sorted
            case "TRAILER_UNLOADED": .trailerUnloaded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bookingReceived: "BOOKING_RECEIVED"
        case .bookingAccepted: "BOOKING_ACCEPTED"
        case .arrivedInDestinationCountry: "ARRIVED_IN_DESTINATION_COUNTRY"
        case .carrierReceivedShipment: "CARRIER_RECEIVED_SHIPMENT"
        case .carrierHold: "CARRIER_HOLD"
        case .customerContacted: "CUSTOMER_CONTACTED"
        case .customerMoved: "CUSTOMER_MOVED"
        case .recipientRefusedDelivery: "RECIPIENT_REFUSED_DELIVERY"
        case .orderPreparing: "ORDER_PREPARING"
        case .carrierAssigned: "CARRIER_ASSIGNED"
        case .customsDelay: "CUSTOMS_DELAY"
        case .containerized: "CONTAINERIZED"
        case .damaged: "DAMAGED"
        case .delayed: "DELAYED"
        case .deliveryAppointmentConfirmed: "DELIVERY_APPOINTMENT_CONFIRMED"
        case .deliveryAttempted: "DELIVERY_ATTEMPTED"
        case .incorrectAddress: "INCORRECT_ADDRESS"
        case .inTransitToPickup: "IN_TRANSIT_TO_PICKUP"
        case .lost: "LOST"
        case .manifestedNotReceived: "MANIFESTED_NOT_RECEIVED"
        case .missingManifest: "MISSING_MANIFEST"
        case .missorted: "MISSORTED"
        case .outForDelivery: "OUT_FOR_DELIVERY"
        case .receivedFromCarrier: "RECEIVED_FROM_CARRIER"
        case .returned: "RETURNED"
        case .shipped: "SHIPPED"
        case .undeliverable: "UNDELIVERABLE"
        case .undeliverableDestroyInField: "UNDELIVERABLE_DESTROY_IN_FIELD"
        case .bookingConfirmed: "BOOKING_CONFIRMED"
        case .bookingCancelled: "BOOKING_CANCELLED"
        case .pickedUp: "PICKED_UP"
        case .arrived: "ARRIVED"
        case .documentsReceivedEmbarkPort: "DOCUMENTS_RECEIVED_EMBARK_PORT"
        case .drayStopOff: "DRAY_STOP_OFF"
        case .arrivedAtTerminal: "ARRIVED_AT_TERMINAL"
        case .customsImportSecurityFiled: "CUSTOMS_IMPORT_SECURITY_FILED"
        case .customsImportSecurityFilingAccepted: "CUSTOMS_IMPORT_SECURITY_FILING_ACCEPTED"
        case .customsDeclarationEmbarkPort: "CUSTOMS_DECLARATION_EMBARK_PORT"
        case .customsProcessing: "CUSTOMS_PROCESSING"
        case .customsHold: "CUSTOMS_HOLD"
        case .customsCleared: "CUSTOMS_CLEARED"
        case .loaded: "LOADED"
        case .departed: "DEPARTED"
        case .receivedAtOrigin: "RECEIVED_AT_ORIGIN"
        case .unloaded: "UNLOADED"
        case .documentsReceivedDischargePort: "DOCUMENTS_RECEIVED_DISCHARGE_PORT"
        case .customsDeclarationDischargePort: "CUSTOMS_DECLARATION_DISCHARGE_PORT"
        case .customsHoldDischargePort: "CUSTOMS_HOLD_DISCHARGE_PORT"
        case .customsPaymentRequired: "CUSTOMS_PAYMENT_REQUIRED"
        case .readyForCustomerPickup: "READY_FOR_CUSTOMER_PICKUP"
        case .departedTerminal: "DEPARTED_TERMINAL"
        case .loadedTrain: "LOADED_TRAIN"
        case .unloadedTrain: "UNLOADED_TRAIN"
        case .arrivedAtDestinationYard: "ARRIVED_AT_DESTINATION_YARD"
        case .trailerUnloading: "TRAILER_UNLOADING"
        case .delivered: "DELIVERED"
        case .emptyReturn: "EMPTY_RETURN"
        case .orderCancelled: "ORDER_CANCELLED"
        case .arrivedAtRailTerminal: "ARRIVED_AT_RAIL_TERMINAL"
        case .carrierTransfer: "CARRIER_TRANSFER"
        case .customerPickupCompleted: "CUSTOMER_PICKUP_COMPLETED"
        case .customsException: "CUSTOMS_EXCEPTION"
        case .deliveryAddressUpdated: "DELIVERY_ADDRESS_UPDATED"
        case .deliveryChangeRequested: "DELIVERY_CHANGE_REQUESTED"
        case .deliveryEstimateUpdated: "DELIVERY_ESTIMATE_UPDATED"
        case .departedRailTerminal: "DEPARTED_RAIL_TERMINAL"
        case .pickupFailed: "PICKUP_FAILED"
        case .readyForDelivery: "READY_FOR_DELIVERY"
        case .returnDroppedOff: "RETURN_DROPPED_OFF"
        case .returnInTransit: "RETURN_IN_TRANSIT"
        case .returnPickedUp: "RETURN_PICKED_UP"
        case .returnReceived: "RETURN_RECEIVED"
        case .sorted: "SORTED"
        case .trailerUnloaded: "TRAILER_UNLOADED"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.ShipmentTrackingMilestoneChangedTrackingMilestoneStatus.SubCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCIDENT": .accident
            case "ADDRESS_CHANGE": .addressChange
            case "ADDRESS_ISSUE": .addressIssue
            case "ADDRESS_NON_SERVICED": .addressNonServiced
            case "ADULT_SIGNATURE_REQUIRED": .adultSignatureRequired
            case "AIRPLANE_LATE": .airplaneLate
            case "AIR_HUB": .airHub
            case "ANIMAL_HAZARD": .animalHazard
            case "APARTMENT": .apartment
            case "APPOINTMENT": .appointment
            case "APPOINTMENT_REQUIRED": .appointmentRequired
            case "ARMED_FORCES_POST_OFFICE": .armedForcesPostOffice
            case "BAG": .bag
            case "BAG_ID_MISMATCH": .bagIdMismatch
            case "BATCH": .batch
            case "BEHIND_WHEELIE_BIN": .behindWheelieBin
            case "BUILDING_LOCKER": .buildingLocker
            case "BUSINESS_CLOSED": .businessClosed
            case "BUSINESS_CLOSED_HOLIDAY": .businessClosedHoliday
            case "BUYBACK": .buyback
            case "CARRIER_HUB": .carrierHub
            case "CARRIER_HUB_DELAY": .carrierHubDelay
            case "CARRIER_NO_ACCESS": .carrierNoAccess
            case "CARRIER_NO_CAPACITY": .carrierNoCapacity
            case "CARRIER_REFUSAL": .carrierRefusal
            case "CITY_TOWN_STATE": .cityTownState
            case "CN_BUYER_PAYER_RECIPIENT_MISMATCH": .cnBuyerPayerRecipientMismatch
            case "CN_CUSTOMS_ALIPAY_WECHAT_NAME_FAILED": .cnCustomsAlipayWechatNameFailed
            case "CN_CUSTOMS_CAN_GATEWAY_ID_VERIFICATION": .cnCustomsCanGatewayIdVerification
            case "CN_CUSTOMS_CLEARANCE_DATA_ISSUE": .cnCustomsClearanceDataIssue
            case "CN_CUSTOMS_CONVERT_TO_PERSONAL_REVIEW": .cnCustomsConvertToPersonalReview
            case "CN_CUSTOMS_DATA_TRANSMISSION_DELAY": .cnCustomsDataTransmissionDelay
            case "CN_CUSTOMS_PACKAGE_INFO_MISMATCH": .cnCustomsPackageInfoMismatch
            case "CN_CUSTOMS_PERSONAL_REVIEW_DELAY": .cnCustomsPersonalReviewDelay
            case "CN_CUSTOMS_PERSONAL_REVIEW_QUOTA_EXCEEDED": .cnCustomsPersonalReviewQuotaExceeded
            case "CN_CUSTOMS_PROHIBITED_WORDING": .cnCustomsProhibitedWording
            case "CN_CUSTOMS_SYSTEM_UPGRADE": .cnCustomsSystemUpgrade
            case "CONSERVATORY": .conservatory
            case "CONTAINER_FREIGHT_STATION": .containerFreightStation
            case "CONTENT_SPILL_OUT": .contentSpillOut
            case "COUNTER": .counter
            case "COVERAGE_AREA_ISSUE": .coverageAreaIssue
            case "CUSTOMER": .customer
            case "CUSTOMER_CANCELLED": .customerCancelled
            case "CUSTOMER_MOVED": .customerMoved
            case "CUSTOMER_PICK_UP_FAILURE": .customerPickUpFailure
            case "CUSTOMER_REFUSAL": .customerRefusal
            case "CUSTOMER_REQUEST": .customerRequest
            case "CUSTOMS": .customs
            case "CUSTOMS_FEES": .customsFees
            case "CUSTOMS_HUB": .customsHub
            case "CUSTOMS_ISSUE": .customsIssue
            case "DAMAGE": .damage
            case "DATE_CHANGE": .dateChange
            case "DELAY": .delay
            case "DELIVERY_AGENT_ASSIGNED": .deliveryAgentAssigned
            case "DELIVERY_ATTEMPTED": .deliveryAttempted
            case "DELIVERY_DATE_MISMATCH": .deliveryDateMismatch
            case "DELIVERY_DEPOT": .deliveryDepot
            case "DELIVERY_DEPOT_DELAY": .deliveryDepotDelay
            case "DELIVERY_NOT_ATTEMPTED": .deliveryNotAttempted
            case "DESTINATION": .destination
            case "DIRECTIONS_REQUIRED": .directionsRequired
            case "DRIVER_EMERGENCY": .driverEmergency
            case "DRIVER_HELD": .driverHeld
            case "DRIVER_LATE": .driverLate
            case "DRONE": .drone
            case "DRONE_REPLAN": .droneReplan
            case "DUPLICATE": .duplicate
            case "DUTIES_TAX_PENDING": .dutiesTaxPending
            case "EMERGENCY": .emergency
            case "EXCEEDS_20000_RMB_CLEARANCE_QUOTA": .exceeds20000RmbClearanceQuota
            case "EXCEEDS_PERSONAL_QUANTITIES_QUOTA": .exceedsPersonalQuantitiesQuota
            case "EXPORT_CARRIER": .exportCarrier
            case "FACILITY_BREAKDOWN": .facilityBreakdown
            case "FACILITY_CLOSURE": .facilityClosure
            case "FAILED_ADULT_VERIFICATION": .failedAdultVerification
            case "FAILED_MAX_ATTEMPTS": .failedMaxAttempts
            case "FINAL_ATTEMPT_FAILED": .finalAttemptFailed
            case "FORCE_MAJEURE": .forceMajeure
            case "FRAUDULENT_ACTIVITY": .fraudulentActivity
            case "FREIGHT_FORWARDER": .freightForwarder
            case "FRONT_PORCH": .frontPorch
            case "FRONT_PORCH_OR_FRONT_DOOR": .frontPorchOrFrontDoor
            case "FULFILLMENT_FACILITY": .fulfillmentFacility
            case "FULFILLMENT_ISSUE": .fulfillmentIssue
            case "FULFILLMENT_PROVIDER_MISSORT": .fulfillmentProviderMissort
            case "FULFILLMENT_PROVIDER_RETURN_REQUEST": .fulfillmentProviderReturnRequest
            case "GARAGE": .garage
            case "GARDEN": .garden
            case "GOVERNMENT_AGENCY_INSPECTION_REQUIRED": .governmentAgencyInspectionRequired
            case "GREENHOUSE": .greenhouse
            case "HANDED_OVER_FOR_FINAL_DELIVERY": .handedOverForFinalDelivery
            case "HAZMAT": .hazmat
            case "HEAVY_BULKY_CARRIER": .heavyBulkyCarrier
            case "HELD_FOR_PAYMENT": .heldForPayment
            case "HELD_IN_TRAILER": .heldInTrailer
            case "HOLD_FOR_PICK_UP": .holdForPickUp
            case "HS_CODE_ISSUES": .hsCodeIssues
            case "IMPORT_BLOCKED": .importBlocked
            case "IMPORT_DOCUMENTATION_REQUIRED": .importDocumentationRequired
            case "IMPORT_ELIGIBILITY_ISSUE": .importEligibilityIssue
            case "INCORRECT_ITEM": .incorrectItem
            case "INCOTERMS_ISSUE": .incotermsIssue
            case "INSIDE_BOX": .insideBox
            case "INSIDE_HOME": .insideHome
            case "INSIDE_VEHICLE": .insideVehicle
            case "INSUFFICIENT_PAPERWORK": .insufficientPaperwork
            case "INTERNATIONAL_TRANSIT_DELAY": .internationalTransitDelay
            case "INVALID_ADDRESS": .invalidAddress
            case "INVALID_CITY_TOWN_STATE_ADDRESS": .invalidCityTownStateAddress
            case "INVALID_POSTAL_CODE": .invalidPostalCode
            case "INVALID_RECIPIENT_NAME": .invalidRecipientName
            case "INVALID_STREET_ADDRESS": .invalidStreetAddress
            case "LABEL_ISSUE": .labelIssue
            case "LARGE_ITEM": .largeItem
            case "LATE_DELIVERY": .lateDelivery
            case "LEAVE_TO_NEIGHBOR": .leaveToNeighbor
            case "LETTERBOX": .letterbox
            case "LOCKER": .locker
            case "LOOSE": .loose
            case "MAIL_BOX_FULL": .mailBoxFull
            case "MAIL_ROOM": .mailRoom
            case "MANUAL_CLEARANCE": .manualClearance
            case "MANUAL_SCAN_UPLOAD": .manualScanUpload
            case "MISSING_APARTMENT_ADDRESS": .missingApartmentAddress
            case "MISSING_COMMERCIAL_DOCS": .missingCommercialDocs
            case "MISSING_OR_INCOMPLETE_NAME": .missingOrIncompleteName
            case "MISSING_RECIPIENT_PERSONAL_DATA": .missingRecipientPersonalData
            case "MISSORT": .missort
            case "NAME_AUTHENTICATION_FAILED": .nameAuthenticationFailed
            case "NEARBY_STORE": .nearbyStore
            case "NEIGHBOR": .neighbor
            case "NEIGHBOR_SIGNED": .neighborSigned
            case "NON_PERSONAL_BELONGINGS": .nonPersonalBelongings
            case "NON_POSTAL_CARRIER": .nonPostalCarrier
            case "NOT_ORDERED": .notOrdered
            case "NOT_WANTED": .notWanted
            case "NO_ACCESS": .noAccess
            case "NO_CONTACT_INFORMATION": .noContactInformation
            case "NO_RESPONSE": .noResponse
            case "NO_SECURITY_ACCESS": .noSecurityAccess
            case "OFF_AMAZON_CUSTOMER": .offAmazonCustomer
            case "ON_HOLD": .onHold
            case "ORIGIN": .origin
            case "OUTBUILDING": .outbuilding
            case "OVER_FORECAST": .overForecast
            case "PACKAGE_OPEN": .packageOpen
            case "PACKAGE_OVERSIZED": .packageOversized
            case "PARCEL_HUB": .parcelHub
            case "PARTIAL": .partial
            case "PAYMENT_REFUSED": .paymentRefused
            case "PENDING_INSPECTION": .pendingInspection
            case "PGA_HOLD": .pgaHold
            case "PICKUP_FAILURE": .pickupFailure
            case "PICKUP_POINT": .pickupPoint
            case "PICKUP_POINT_CLOSED": .pickupPointClosed
            case "PKG_DIMENSION_EXCEEDS": .pkgDimensionExceeds
            case "POI_DELIVERY_ADDRESS_MISMATCH": .poiDeliveryAddressMismatch
            case "POI_INVALID": .poiInvalid
            case "POI_RECIPIENT_NAME_MISMATCH": .poiRecipientNameMismatch
            case "PORCH": .porch
            case "POSTAL_CARRIER": .postalCarrier
            case "POSTAL_CODE": .postalCode
            case "POST_OFFICE": .postOffice
            case "POWER_OF_ATTORNEY_REQUIRED": .powerOfAttorneyRequired
            case "PO_BOX": .poBox
            case "PO_BOX_QUERY": .poBoxQuery
            case "PREDICTED": .predicted
            case "PROCESSING_DELAY": .processingDelay
            case "PROCESSING_HUB": .processingHub
            case "PRODUCT_DAMAGED": .productDamaged
            case "PRODUCT_DEFECTIVE": .productDefective
            case "PRODUCT_MISSING": .productMissing
            case "PRODUCT_NOT_FUNCTIONAL": .productNotFunctional
            case "PRODUCT_PRICE_EXCEEDS_2000_RMB": .productPriceExceeds2000Rmb
            case "PROHIBITED_ITEM": .prohibitedItem
            case "READY_FOR_PICKUP": .readyForPickup
            case "REAR_PORCH": .rearPorch
            case "REAR_PORCH_OR_REAR_DOOR": .rearPorchOrRearDoor
            case "RECEPTION": .reception
            case "RECIPIENT_CANCELLED": .recipientCancelled
            case "RECIPIENT_HOLIDAY": .recipientHoliday
            case "RECIPIENT_ID_IMAGE_QUALITY": .recipientIdImageQuality
            case "RECIPIENT_ID_INVALID": .recipientIdInvalid
            case "RECIPIENT_ID_MISSING": .recipientIdMissing
            case "RECIPIENT_ID_NOT_RECEIVED": .recipientIdNotReceived
            case "RECIPIENT_ID_RECEIVED": .recipientIdReceived
            case "RECIPIENT_PIN_NOT_AVAILABLE": .recipientPinNotAvailable
            case "RECIPIENT_UNIQUE_CODE_MISSING": .recipientUniqueCodeMissing
            case "RECIPIENT_UNKNOWN_ENTITY": .recipientUnknownEntity
            case "REDIRECTED_SHIPMENT": .redirectedShipment
            case "REDIRECT_FAILED": .redirectFailed
            case "REMOTE_AREA": .remoteArea
            case "REROUTED_TO_LOCKER": .reroutedToLocker
            case "REROUTED_TO_STORE": .reroutedToStore
            case "RETURN_TO_SELLER": .returnToSeller
            case "REVERTED": .reverted
            case "ROAD_ISSUE": .roadIssue
            case "SAFE_PLACE": .safePlace
            case "SCHEDULE_ADJUSTMENT": .scheduleAdjustment
            case "SECURITY_ACCESS": .securityAccess
            case "SECURITY_CHECKS_REQUIRED": .securityChecksRequired
            case "SECURITY_DESK": .securityDesk
            case "SELLER_ISSUE": .sellerIssue
            case "SELLER_MOVED": .sellerMoved
            case "SELLER_REJECTION": .sellerRejection
            case "SELLER_REQUEST": .sellerRequest
            case "SHED": .shed
            case "SHIPMENT_DAMAGED": .shipmentDamaged
            case "SHIPMENT_FEES": .shipmentFees
            case "SHIPMENT_HIJACKED": .shipmentHijacked
            case "SHIPMENT_MISSING": .shipmentMissing
            case "SHIPMENT_NOT_RECEIVED": .shipmentNotReceived
            case "SHIPMENT_OVERDUE_14_DAYS": .shipmentOverdue14Days
            case "SHIPPER_RELATED": .shipperRelated
            case "SHIPPER_REQUEST": .shipperRequest
            case "SIDE_PORCH": .sidePorch
            case "SIGNATURE_REQUIRED": .signatureRequired
            case "SIGNATURE_WAIVED": .signatureWaived
            case "SIGNED": .signed
            case "STORE": .store
            case "STREET": .street
            case "TERRACE": .terrace
            case "THEFT": .theft
            case "THIRD_PARTY_CARRIER_DELAY": .thirdPartyCarrierDelay
            case "TRAILER_LATE": .trailerLate
            case "TRAIN_LATE": .trainLate
            case "TRANSPORTATION_CAPACITY_SHORTAGE": .transportationCapacityShortage
            case "TRUCK": .truck
            case "UNIT_LOAD_DEVICE": .unitLoadDevice
            case "UNKNOWN_ENTITY": .unknownEntity
            case "UNREADABLE_BARCODE": .unreadableBarcode
            case "UNSUCCESSFUL_CUSTOMER_CONTACT": .unsuccessfulCustomerContact
            case "UNVERIFIED_ADDRESS": .unverifiedAddress
            case "VAN": .van
            case "VAN_REPLAN": .vanReplan
            case "VEHICLE_BREAKDOWN": .vehicleBreakdown
            case "WEATHER": .weather
            case "WRONG_DELIVERY_ROUTE": .wrongDeliveryRoute
            case "WRONG_PHONE_NUMBER": .wrongPhoneNumber
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accident: "ACCIDENT"
        case .addressChange: "ADDRESS_CHANGE"
        case .addressIssue: "ADDRESS_ISSUE"
        case .addressNonServiced: "ADDRESS_NON_SERVICED"
        case .adultSignatureRequired: "ADULT_SIGNATURE_REQUIRED"
        case .airplaneLate: "AIRPLANE_LATE"
        case .airHub: "AIR_HUB"
        case .animalHazard: "ANIMAL_HAZARD"
        case .apartment: "APARTMENT"
        case .appointment: "APPOINTMENT"
        case .appointmentRequired: "APPOINTMENT_REQUIRED"
        case .armedForcesPostOffice: "ARMED_FORCES_POST_OFFICE"
        case .bag: "BAG"
        case .bagIdMismatch: "BAG_ID_MISMATCH"
        case .batch: "BATCH"
        case .behindWheelieBin: "BEHIND_WHEELIE_BIN"
        case .buildingLocker: "BUILDING_LOCKER"
        case .businessClosed: "BUSINESS_CLOSED"
        case .businessClosedHoliday: "BUSINESS_CLOSED_HOLIDAY"
        case .buyback: "BUYBACK"
        case .carrierHub: "CARRIER_HUB"
        case .carrierHubDelay: "CARRIER_HUB_DELAY"
        case .carrierNoAccess: "CARRIER_NO_ACCESS"
        case .carrierNoCapacity: "CARRIER_NO_CAPACITY"
        case .carrierRefusal: "CARRIER_REFUSAL"
        case .cityTownState: "CITY_TOWN_STATE"
        case .cnBuyerPayerRecipientMismatch: "CN_BUYER_PAYER_RECIPIENT_MISMATCH"
        case .cnCustomsAlipayWechatNameFailed: "CN_CUSTOMS_ALIPAY_WECHAT_NAME_FAILED"
        case .cnCustomsCanGatewayIdVerification: "CN_CUSTOMS_CAN_GATEWAY_ID_VERIFICATION"
        case .cnCustomsClearanceDataIssue: "CN_CUSTOMS_CLEARANCE_DATA_ISSUE"
        case .cnCustomsConvertToPersonalReview: "CN_CUSTOMS_CONVERT_TO_PERSONAL_REVIEW"
        case .cnCustomsDataTransmissionDelay: "CN_CUSTOMS_DATA_TRANSMISSION_DELAY"
        case .cnCustomsPackageInfoMismatch: "CN_CUSTOMS_PACKAGE_INFO_MISMATCH"
        case .cnCustomsPersonalReviewDelay: "CN_CUSTOMS_PERSONAL_REVIEW_DELAY"
        case .cnCustomsPersonalReviewQuotaExceeded: "CN_CUSTOMS_PERSONAL_REVIEW_QUOTA_EXCEEDED"
        case .cnCustomsProhibitedWording: "CN_CUSTOMS_PROHIBITED_WORDING"
        case .cnCustomsSystemUpgrade: "CN_CUSTOMS_SYSTEM_UPGRADE"
        case .conservatory: "CONSERVATORY"
        case .containerFreightStation: "CONTAINER_FREIGHT_STATION"
        case .contentSpillOut: "CONTENT_SPILL_OUT"
        case .counter: "COUNTER"
        case .coverageAreaIssue: "COVERAGE_AREA_ISSUE"
        case .customer: "CUSTOMER"
        case .customerCancelled: "CUSTOMER_CANCELLED"
        case .customerMoved: "CUSTOMER_MOVED"
        case .customerPickUpFailure: "CUSTOMER_PICK_UP_FAILURE"
        case .customerRefusal: "CUSTOMER_REFUSAL"
        case .customerRequest: "CUSTOMER_REQUEST"
        case .customs: "CUSTOMS"
        case .customsFees: "CUSTOMS_FEES"
        case .customsHub: "CUSTOMS_HUB"
        case .customsIssue: "CUSTOMS_ISSUE"
        case .damage: "DAMAGE"
        case .dateChange: "DATE_CHANGE"
        case .delay: "DELAY"
        case .deliveryAgentAssigned: "DELIVERY_AGENT_ASSIGNED"
        case .deliveryAttempted: "DELIVERY_ATTEMPTED"
        case .deliveryDateMismatch: "DELIVERY_DATE_MISMATCH"
        case .deliveryDepot: "DELIVERY_DEPOT"
        case .deliveryDepotDelay: "DELIVERY_DEPOT_DELAY"
        case .deliveryNotAttempted: "DELIVERY_NOT_ATTEMPTED"
        case .destination: "DESTINATION"
        case .directionsRequired: "DIRECTIONS_REQUIRED"
        case .driverEmergency: "DRIVER_EMERGENCY"
        case .driverHeld: "DRIVER_HELD"
        case .driverLate: "DRIVER_LATE"
        case .drone: "DRONE"
        case .droneReplan: "DRONE_REPLAN"
        case .duplicate: "DUPLICATE"
        case .dutiesTaxPending: "DUTIES_TAX_PENDING"
        case .emergency: "EMERGENCY"
        case .exceeds20000RmbClearanceQuota: "EXCEEDS_20000_RMB_CLEARANCE_QUOTA"
        case .exceedsPersonalQuantitiesQuota: "EXCEEDS_PERSONAL_QUANTITIES_QUOTA"
        case .exportCarrier: "EXPORT_CARRIER"
        case .facilityBreakdown: "FACILITY_BREAKDOWN"
        case .facilityClosure: "FACILITY_CLOSURE"
        case .failedAdultVerification: "FAILED_ADULT_VERIFICATION"
        case .failedMaxAttempts: "FAILED_MAX_ATTEMPTS"
        case .finalAttemptFailed: "FINAL_ATTEMPT_FAILED"
        case .forceMajeure: "FORCE_MAJEURE"
        case .fraudulentActivity: "FRAUDULENT_ACTIVITY"
        case .freightForwarder: "FREIGHT_FORWARDER"
        case .frontPorch: "FRONT_PORCH"
        case .frontPorchOrFrontDoor: "FRONT_PORCH_OR_FRONT_DOOR"
        case .fulfillmentFacility: "FULFILLMENT_FACILITY"
        case .fulfillmentIssue: "FULFILLMENT_ISSUE"
        case .fulfillmentProviderMissort: "FULFILLMENT_PROVIDER_MISSORT"
        case .fulfillmentProviderReturnRequest: "FULFILLMENT_PROVIDER_RETURN_REQUEST"
        case .garage: "GARAGE"
        case .garden: "GARDEN"
        case .governmentAgencyInspectionRequired: "GOVERNMENT_AGENCY_INSPECTION_REQUIRED"
        case .greenhouse: "GREENHOUSE"
        case .handedOverForFinalDelivery: "HANDED_OVER_FOR_FINAL_DELIVERY"
        case .hazmat: "HAZMAT"
        case .heavyBulkyCarrier: "HEAVY_BULKY_CARRIER"
        case .heldForPayment: "HELD_FOR_PAYMENT"
        case .heldInTrailer: "HELD_IN_TRAILER"
        case .holdForPickUp: "HOLD_FOR_PICK_UP"
        case .hsCodeIssues: "HS_CODE_ISSUES"
        case .importBlocked: "IMPORT_BLOCKED"
        case .importDocumentationRequired: "IMPORT_DOCUMENTATION_REQUIRED"
        case .importEligibilityIssue: "IMPORT_ELIGIBILITY_ISSUE"
        case .incorrectItem: "INCORRECT_ITEM"
        case .incotermsIssue: "INCOTERMS_ISSUE"
        case .insideBox: "INSIDE_BOX"
        case .insideHome: "INSIDE_HOME"
        case .insideVehicle: "INSIDE_VEHICLE"
        case .insufficientPaperwork: "INSUFFICIENT_PAPERWORK"
        case .internationalTransitDelay: "INTERNATIONAL_TRANSIT_DELAY"
        case .invalidAddress: "INVALID_ADDRESS"
        case .invalidCityTownStateAddress: "INVALID_CITY_TOWN_STATE_ADDRESS"
        case .invalidPostalCode: "INVALID_POSTAL_CODE"
        case .invalidRecipientName: "INVALID_RECIPIENT_NAME"
        case .invalidStreetAddress: "INVALID_STREET_ADDRESS"
        case .labelIssue: "LABEL_ISSUE"
        case .largeItem: "LARGE_ITEM"
        case .lateDelivery: "LATE_DELIVERY"
        case .leaveToNeighbor: "LEAVE_TO_NEIGHBOR"
        case .letterbox: "LETTERBOX"
        case .locker: "LOCKER"
        case .loose: "LOOSE"
        case .mailBoxFull: "MAIL_BOX_FULL"
        case .mailRoom: "MAIL_ROOM"
        case .manualClearance: "MANUAL_CLEARANCE"
        case .manualScanUpload: "MANUAL_SCAN_UPLOAD"
        case .missingApartmentAddress: "MISSING_APARTMENT_ADDRESS"
        case .missingCommercialDocs: "MISSING_COMMERCIAL_DOCS"
        case .missingOrIncompleteName: "MISSING_OR_INCOMPLETE_NAME"
        case .missingRecipientPersonalData: "MISSING_RECIPIENT_PERSONAL_DATA"
        case .missort: "MISSORT"
        case .nameAuthenticationFailed: "NAME_AUTHENTICATION_FAILED"
        case .nearbyStore: "NEARBY_STORE"
        case .neighbor: "NEIGHBOR"
        case .neighborSigned: "NEIGHBOR_SIGNED"
        case .nonPersonalBelongings: "NON_PERSONAL_BELONGINGS"
        case .nonPostalCarrier: "NON_POSTAL_CARRIER"
        case .notOrdered: "NOT_ORDERED"
        case .notWanted: "NOT_WANTED"
        case .noAccess: "NO_ACCESS"
        case .noContactInformation: "NO_CONTACT_INFORMATION"
        case .noResponse: "NO_RESPONSE"
        case .noSecurityAccess: "NO_SECURITY_ACCESS"
        case .offAmazonCustomer: "OFF_AMAZON_CUSTOMER"
        case .onHold: "ON_HOLD"
        case .origin: "ORIGIN"
        case .outbuilding: "OUTBUILDING"
        case .overForecast: "OVER_FORECAST"
        case .packageOpen: "PACKAGE_OPEN"
        case .packageOversized: "PACKAGE_OVERSIZED"
        case .parcelHub: "PARCEL_HUB"
        case .partial: "PARTIAL"
        case .paymentRefused: "PAYMENT_REFUSED"
        case .pendingInspection: "PENDING_INSPECTION"
        case .pgaHold: "PGA_HOLD"
        case .pickupFailure: "PICKUP_FAILURE"
        case .pickupPoint: "PICKUP_POINT"
        case .pickupPointClosed: "PICKUP_POINT_CLOSED"
        case .pkgDimensionExceeds: "PKG_DIMENSION_EXCEEDS"
        case .poiDeliveryAddressMismatch: "POI_DELIVERY_ADDRESS_MISMATCH"
        case .poiInvalid: "POI_INVALID"
        case .poiRecipientNameMismatch: "POI_RECIPIENT_NAME_MISMATCH"
        case .porch: "PORCH"
        case .postalCarrier: "POSTAL_CARRIER"
        case .postalCode: "POSTAL_CODE"
        case .postOffice: "POST_OFFICE"
        case .powerOfAttorneyRequired: "POWER_OF_ATTORNEY_REQUIRED"
        case .poBox: "PO_BOX"
        case .poBoxQuery: "PO_BOX_QUERY"
        case .predicted: "PREDICTED"
        case .processingDelay: "PROCESSING_DELAY"
        case .processingHub: "PROCESSING_HUB"
        case .productDamaged: "PRODUCT_DAMAGED"
        case .productDefective: "PRODUCT_DEFECTIVE"
        case .productMissing: "PRODUCT_MISSING"
        case .productNotFunctional: "PRODUCT_NOT_FUNCTIONAL"
        case .productPriceExceeds2000Rmb: "PRODUCT_PRICE_EXCEEDS_2000_RMB"
        case .prohibitedItem: "PROHIBITED_ITEM"
        case .readyForPickup: "READY_FOR_PICKUP"
        case .rearPorch: "REAR_PORCH"
        case .rearPorchOrRearDoor: "REAR_PORCH_OR_REAR_DOOR"
        case .reception: "RECEPTION"
        case .recipientCancelled: "RECIPIENT_CANCELLED"
        case .recipientHoliday: "RECIPIENT_HOLIDAY"
        case .recipientIdImageQuality: "RECIPIENT_ID_IMAGE_QUALITY"
        case .recipientIdInvalid: "RECIPIENT_ID_INVALID"
        case .recipientIdMissing: "RECIPIENT_ID_MISSING"
        case .recipientIdNotReceived: "RECIPIENT_ID_NOT_RECEIVED"
        case .recipientIdReceived: "RECIPIENT_ID_RECEIVED"
        case .recipientPinNotAvailable: "RECIPIENT_PIN_NOT_AVAILABLE"
        case .recipientUniqueCodeMissing: "RECIPIENT_UNIQUE_CODE_MISSING"
        case .recipientUnknownEntity: "RECIPIENT_UNKNOWN_ENTITY"
        case .redirectedShipment: "REDIRECTED_SHIPMENT"
        case .redirectFailed: "REDIRECT_FAILED"
        case .remoteArea: "REMOTE_AREA"
        case .reroutedToLocker: "REROUTED_TO_LOCKER"
        case .reroutedToStore: "REROUTED_TO_STORE"
        case .returnToSeller: "RETURN_TO_SELLER"
        case .reverted: "REVERTED"
        case .roadIssue: "ROAD_ISSUE"
        case .safePlace: "SAFE_PLACE"
        case .scheduleAdjustment: "SCHEDULE_ADJUSTMENT"
        case .securityAccess: "SECURITY_ACCESS"
        case .securityChecksRequired: "SECURITY_CHECKS_REQUIRED"
        case .securityDesk: "SECURITY_DESK"
        case .sellerIssue: "SELLER_ISSUE"
        case .sellerMoved: "SELLER_MOVED"
        case .sellerRejection: "SELLER_REJECTION"
        case .sellerRequest: "SELLER_REQUEST"
        case .shed: "SHED"
        case .shipmentDamaged: "SHIPMENT_DAMAGED"
        case .shipmentFees: "SHIPMENT_FEES"
        case .shipmentHijacked: "SHIPMENT_HIJACKED"
        case .shipmentMissing: "SHIPMENT_MISSING"
        case .shipmentNotReceived: "SHIPMENT_NOT_RECEIVED"
        case .shipmentOverdue14Days: "SHIPMENT_OVERDUE_14_DAYS"
        case .shipperRelated: "SHIPPER_RELATED"
        case .shipperRequest: "SHIPPER_REQUEST"
        case .sidePorch: "SIDE_PORCH"
        case .signatureRequired: "SIGNATURE_REQUIRED"
        case .signatureWaived: "SIGNATURE_WAIVED"
        case .signed: "SIGNED"
        case .store: "STORE"
        case .street: "STREET"
        case .terrace: "TERRACE"
        case .theft: "THEFT"
        case .thirdPartyCarrierDelay: "THIRD_PARTY_CARRIER_DELAY"
        case .trailerLate: "TRAILER_LATE"
        case .trainLate: "TRAIN_LATE"
        case .transportationCapacityShortage: "TRANSPORTATION_CAPACITY_SHORTAGE"
        case .truck: "TRUCK"
        case .unitLoadDevice: "UNIT_LOAD_DEVICE"
        case .unknownEntity: "UNKNOWN_ENTITY"
        case .unreadableBarcode: "UNREADABLE_BARCODE"
        case .unsuccessfulCustomerContact: "UNSUCCESSFUL_CUSTOMER_CONTACT"
        case .unverifiedAddress: "UNVERIFIED_ADDRESS"
        case .van: "VAN"
        case .vanReplan: "VAN_REPLAN"
        case .vehicleBreakdown: "VEHICLE_BREAKDOWN"
        case .weather: "WEATHER"
        case .wrongDeliveryRoute: "WRONG_DELIVERY_ROUTE"
        case .wrongPhoneNumber: "WRONG_PHONE_NUMBER"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.ShipmentTrackingMilestoneChangedTrackingMilestoneStatus {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bookingReceived
        case bookingAccepted
        case arrivedInDestinationCountry
        case carrierReceivedShipment
        case carrierHold
        case customerContacted
        case customerMoved
        case recipientRefusedDelivery
        case orderPreparing
        case carrierAssigned
        case customsDelay
        case containerized
        case damaged
        case delayed
        case deliveryAppointmentConfirmed
        case deliveryAttempted
        case incorrectAddress
        case inTransitToPickup
        case lost
        case manifestedNotReceived
        case missingManifest
        case missorted
        case outForDelivery
        case receivedFromCarrier
        case returned
        case shipped
        case undeliverable
        case undeliverableDestroyInField
        case bookingConfirmed
        case bookingCancelled
        case pickedUp
        case arrived
        case documentsReceivedEmbarkPort
        case drayStopOff
        case arrivedAtTerminal
        case customsImportSecurityFiled
        case customsImportSecurityFilingAccepted
        case customsDeclarationEmbarkPort
        case customsProcessing
        case customsHold
        case customsCleared
        case loaded
        case departed
        case receivedAtOrigin
        case unloaded
        case documentsReceivedDischargePort
        case customsDeclarationDischargePort
        case customsHoldDischargePort
        case customsPaymentRequired
        case readyForCustomerPickup
        case departedTerminal
        case loadedTrain
        case unloadedTrain
        case arrivedAtDestinationYard
        case trailerUnloading
        case delivered
        case emptyReturn
        case orderCancelled
        case arrivedAtRailTerminal
        case carrierTransfer
        case customerPickupCompleted
        case customsException
        case deliveryAddressUpdated
        case deliveryChangeRequested
        case deliveryEstimateUpdated
        case departedRailTerminal
        case pickupFailed
        case readyForDelivery
        case returnDroppedOff
        case returnInTransit
        case returnPickedUp
        case returnReceived
        case sorted
        case trailerUnloaded
        case other(String)
    }
}

extension Amazon.`Selling Partner`.NotificationContents.ShipmentTrackingMilestoneChangedTrackingMilestoneStatus {
    public enum SubCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accident
        case addressChange
        case addressIssue
        case addressNonServiced
        case adultSignatureRequired
        case airplaneLate
        case airHub
        case animalHazard
        case apartment
        case appointment
        case appointmentRequired
        case armedForcesPostOffice
        case bag
        case bagIdMismatch
        case batch
        case behindWheelieBin
        case buildingLocker
        case businessClosed
        case businessClosedHoliday
        case buyback
        case carrierHub
        case carrierHubDelay
        case carrierNoAccess
        case carrierNoCapacity
        case carrierRefusal
        case cityTownState
        case cnBuyerPayerRecipientMismatch
        case cnCustomsAlipayWechatNameFailed
        case cnCustomsCanGatewayIdVerification
        case cnCustomsClearanceDataIssue
        case cnCustomsConvertToPersonalReview
        case cnCustomsDataTransmissionDelay
        case cnCustomsPackageInfoMismatch
        case cnCustomsPersonalReviewDelay
        case cnCustomsPersonalReviewQuotaExceeded
        case cnCustomsProhibitedWording
        case cnCustomsSystemUpgrade
        case conservatory
        case containerFreightStation
        case contentSpillOut
        case counter
        case coverageAreaIssue
        case customer
        case customerCancelled
        case customerMoved
        case customerPickUpFailure
        case customerRefusal
        case customerRequest
        case customs
        case customsFees
        case customsHub
        case customsIssue
        case damage
        case dateChange
        case delay
        case deliveryAgentAssigned
        case deliveryAttempted
        case deliveryDateMismatch
        case deliveryDepot
        case deliveryDepotDelay
        case deliveryNotAttempted
        case destination
        case directionsRequired
        case driverEmergency
        case driverHeld
        case driverLate
        case drone
        case droneReplan
        case duplicate
        case dutiesTaxPending
        case emergency
        case exceeds20000RmbClearanceQuota
        case exceedsPersonalQuantitiesQuota
        case exportCarrier
        case facilityBreakdown
        case facilityClosure
        case failedAdultVerification
        case failedMaxAttempts
        case finalAttemptFailed
        case forceMajeure
        case fraudulentActivity
        case freightForwarder
        case frontPorch
        case frontPorchOrFrontDoor
        case fulfillmentFacility
        case fulfillmentIssue
        case fulfillmentProviderMissort
        case fulfillmentProviderReturnRequest
        case garage
        case garden
        case governmentAgencyInspectionRequired
        case greenhouse
        case handedOverForFinalDelivery
        case hazmat
        case heavyBulkyCarrier
        case heldForPayment
        case heldInTrailer
        case holdForPickUp
        case hsCodeIssues
        case importBlocked
        case importDocumentationRequired
        case importEligibilityIssue
        case incorrectItem
        case incotermsIssue
        case insideBox
        case insideHome
        case insideVehicle
        case insufficientPaperwork
        case internationalTransitDelay
        case invalidAddress
        case invalidCityTownStateAddress
        case invalidPostalCode
        case invalidRecipientName
        case invalidStreetAddress
        case labelIssue
        case largeItem
        case lateDelivery
        case leaveToNeighbor
        case letterbox
        case locker
        case loose
        case mailBoxFull
        case mailRoom
        case manualClearance
        case manualScanUpload
        case missingApartmentAddress
        case missingCommercialDocs
        case missingOrIncompleteName
        case missingRecipientPersonalData
        case missort
        case nameAuthenticationFailed
        case nearbyStore
        case neighbor
        case neighborSigned
        case nonPersonalBelongings
        case nonPostalCarrier
        case notOrdered
        case notWanted
        case noAccess
        case noContactInformation
        case noResponse
        case noSecurityAccess
        case offAmazonCustomer
        case onHold
        case origin
        case outbuilding
        case overForecast
        case packageOpen
        case packageOversized
        case parcelHub
        case partial
        case paymentRefused
        case pendingInspection
        case pgaHold
        case pickupFailure
        case pickupPoint
        case pickupPointClosed
        case pkgDimensionExceeds
        case poiDeliveryAddressMismatch
        case poiInvalid
        case poiRecipientNameMismatch
        case porch
        case postalCarrier
        case postalCode
        case postOffice
        case powerOfAttorneyRequired
        case poBox
        case poBoxQuery
        case predicted
        case processingDelay
        case processingHub
        case productDamaged
        case productDefective
        case productMissing
        case productNotFunctional
        case productPriceExceeds2000Rmb
        case prohibitedItem
        case readyForPickup
        case rearPorch
        case rearPorchOrRearDoor
        case reception
        case recipientCancelled
        case recipientHoliday
        case recipientIdImageQuality
        case recipientIdInvalid
        case recipientIdMissing
        case recipientIdNotReceived
        case recipientIdReceived
        case recipientPinNotAvailable
        case recipientUniqueCodeMissing
        case recipientUnknownEntity
        case redirectedShipment
        case redirectFailed
        case remoteArea
        case reroutedToLocker
        case reroutedToStore
        case returnToSeller
        case reverted
        case roadIssue
        case safePlace
        case scheduleAdjustment
        case securityAccess
        case securityChecksRequired
        case securityDesk
        case sellerIssue
        case sellerMoved
        case sellerRejection
        case sellerRequest
        case shed
        case shipmentDamaged
        case shipmentFees
        case shipmentHijacked
        case shipmentMissing
        case shipmentNotReceived
        case shipmentOverdue14Days
        case shipperRelated
        case shipperRequest
        case sidePorch
        case signatureRequired
        case signatureWaived
        case signed
        case store
        case street
        case terrace
        case theft
        case thirdPartyCarrierDelay
        case trailerLate
        case trainLate
        case transportationCapacityShortage
        case truck
        case unitLoadDevice
        case unknownEntity
        case unreadableBarcode
        case unsuccessfulCustomerContact
        case unverifiedAddress
        case van
        case vanReplan
        case vehicleBreakdown
        case weather
        case wrongDeliveryRoute
        case wrongPhoneNumber
        case other(String)
    }
}
