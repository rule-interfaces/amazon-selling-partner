#if GS1
    import GS1_General_Specifications_Standard

    extension GS1.GeneralSpecificationsStandard.GTIN {
        init?(_ text: String, as kind: String) {
            guard ["EAN", "GTIN", "ISBN", "JAN", "UPC"].contains(kind) else { return nil }
            do throws(GS1.GeneralSpecificationsStandard.Error) {
                self = try Self(text)
            } catch {
                return nil
            }
        }
    }
#endif
