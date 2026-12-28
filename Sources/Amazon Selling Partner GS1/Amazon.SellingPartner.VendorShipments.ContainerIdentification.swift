#if GS1
    public import Amazon_Selling_Partner
    public import Amazon_Selling_Partner_Vendor_Shipments
    public import GS1_General_Specifications_Standard

    extension Amazon.SellingPartner.VendorShipments.ContainerIdentification {
        public var gtin: GS1.GeneralSpecificationsStandard.GTIN? {
            .init(containerIdentificationNumber, as: containerIdentificationType.description)
        }

        public var sscc: GS1.GeneralSpecificationsStandard.SSCC? {
            guard containerIdentificationType == .sscc else { return nil }
            let digits = containerIdentificationNumber
            do throws(GS1.GeneralSpecificationsStandard.Error) {
                return try .init(digits.utf8.count == 20 && digits.hasPrefix("00") ? digits.dropFirst(2) : digits[...])
            } catch {
                return nil
            }
        }
    }
#endif
