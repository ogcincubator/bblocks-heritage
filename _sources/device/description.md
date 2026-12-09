## Heritage Device

Records the equipment behind a capture: "scanned with an Artec Leo", "filmed with a drone", so
that capture settings can be traced. A profile of [`actor`](../actor): a PROV-O Agent co-typed
`crmdig:D8_Digital_Device`. The class is the one [`monitoring-point`](../monitoring-point) uses for
installed sensors; use `monitoring-point` for a sensor that produces observations and this block
for mobile capture equipment. Link it from an [`event`](../event) with `wasAssociatedWith`.

HDTO v1.1 has no device class (its OGC SensorThings crosswalk cites D8 for sensors only), so the
typing comes from CRMdig. Recording the device is **recommended, not required**.
Handheld instruments with no fixed position (lux or UV meters) can also be described as a
`device` rather than a `monitoring-point`.
