Profile: ETPatient
Parent: Patient
Id: ETPatient
Title: "Ethiopian Patient"
Description: "A profile for Ethiopian patients"

* name 0..1
  * given 0..1
  * family 0..1

* name.family.extension contains
  http://hl7.org/fhir/StructureDefinition/humanname-fathers-family named fathersName 0..1
  and
  GrandfatherName named grandfathersName 0..1

* birthDate 0..1
* birthDate.extension contains DoBEstimated named dobEstimated 0..1

* identifier ^slicing.discriminator.type = #pattern
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier ^slicing.ordered = false
* identifier ^slicing.description = "Identifiers for Ethiopian patients"

* identifier contains nationalIdentifier 0..1

* identifier[nationalIdentifier].system = "http://id.gov.et/nationalIdentifier"

* gender 0..1
* gender from ETGenderVS (required)

* maritalStatus 0..1
* maritalStatus from ETMaritalStatusVS (required)

* extension contains EducationLevel named educationLevel 0..1

* extension contains Occupation named occupation 0..1

* telecom 0..*
* telecom.system from ContactPointSystemVS (required)

* extension contains CommunicationConsent named communicationConsent 0..1

* address 0..1
* address.extension contains ETHAddress named etAddress 0..1




