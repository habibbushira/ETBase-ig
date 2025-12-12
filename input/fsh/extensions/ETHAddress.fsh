Extension: ETHAddress
Id: eth-address
Title: "Ethiopian Address Extension"
Description: "Extension to represent Ethiopian administrative address hierarchy."

* ^context[0].type = #element
* ^context[0].expression = "Patient.address"
* ^url = "http://mfr.moh.gov.et/StructureDefinition/eth-address"

// Region
* extension contains region 0..1
* extension[region].valueCodeableConcept 1..1
* extension[region].valueCodeableConcept from ETRegionVS (required)

// Zone / Subcity
* extension contains zone 0..1
* extension[zone].valueCodeableConcept 1..1
* extension[zone].valueCodeableConcept from ETZoneVS (required)

// Woreda
* extension contains woreda 0..1
* extension[woreda].valueCodeableConcept 1..1
* extension[woreda].valueCodeableConcept from ETWoredaVS (required)

// Kebele (string)
* extension contains kebele 0..1
* extension[kebele].valueString 1..1

// Ketena (Village) (string)
* extension contains ketena 0..1
* extension[ketena].valueString 1..1

// House Number
* extension contains houseNumber 0..1
* extension[houseNumber].valueString 1..1
