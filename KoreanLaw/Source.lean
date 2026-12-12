import KoreanLaw.Source.Constitution
import KoreanLaw.Source.Civil
import KoreanLaw.Source.Criminal
import KoreanLaw.Source.Commercial
import KoreanLaw.Source.CivilProcedure
import KoreanLaw.Source.CriminalProcedure
import KoreanLaw.Source.Administrative
import KoreanLaw.Source.October27
import KoreanLaw.Source.Itaewon
import KoreanLaw.Source.Report112
import KoreanLaw.Source.Rescue119
import KoreanLaw.Source.Emergency119
import KoreanLaw.Source.FlightDecember29
import KoreanLaw.Source.Veterans1959
import KoreanLaw.Source.Dismissal1980
import KoreanLaw.Source.SoloEnterprise
import KoreanLaw.Source.PyeongChang2018
import KoreanLaw.Source.AdministrativeProcedure
import KoreanLaw.Source.AdministrativeAppeals
import KoreanLaw.Source.AdministrativeLitigation
import KoreanLaw.Source.AdministrativeInvestigation
import KoreanLaw.Source.PublicOrder
import KoreanLaw.Source.CivilExecution
import KoreanLaw.Source.NonContentious
import KoreanLaw.Source.CourtOrganization
import KoreanLaw.Source.NationalTaxes
import KoreanLaw.Source.LocalTaxes
import KoreanLaw.Source.Nationality
import KoreanLaw.Source.ConstitutionalCourt
import KoreanLaw.Source.NationalAssembly
import KoreanLaw.Source.GovernmentOrganization
import KoreanLaw.Source.LocalAutonomy
import KoreanLaw.Source.NationalOfficials
import KoreanLaw.Source.LocalOfficials
import KoreanLaw.Source.Petition
import KoreanLaw.Source.InformationDisclosure
import KoreanLaw.Source.PersonalInformation
import KoreanLaw.Source.Promulgation
import KoreanLaw.Source.GenderEquality
import KoreanLaw.Source.AdministrativeRegulation
import KoreanLaw.Source.CivilPetitions
import KoreanLaw.Source.ElectronicGovernment
import KoreanLaw.Source.PublicRecords
import KoreanLaw.Source.PublicData
import KoreanLaw.Source.GovernmentEvaluation
import KoreanLaw.Source.Statistics
import KoreanLaw.Source.StateCompensation
import KoreanLaw.Source.LegalAid
import KoreanLaw.Source.CivilConciliation
import KoreanLaw.Source.Arbitration
import KoreanLaw.Source.FamilyLitigation
import KoreanLaw.Source.PrivateInternational
import KoreanLaw.Source.FamilyRegistration
import KoreanLaw.Source.RealEstateRegistration
import KoreanLaw.Source.CommercialRegistration
import KoreanLaw.Source.CourtDeposit
import KoreanLaw.Source.ResidentRegistration
import KoreanLaw.Source.NationalFinance
import KoreanLaw.Source.LocalFinance
import KoreanLaw.Source.NationalAccounting
import KoreanLaw.Source.LocalAccounting
import KoreanLaw.Source.NationalContracts
import KoreanLaw.Source.LocalContracts
import KoreanLaw.Source.LaborStandards
import KoreanLaw.Source.EmploymentPolicy
import KoreanLaw.Source.LaborRelations
import KoreanLaw.Source.MinimumWage
import KoreanLaw.Source.SocialSecurity
import KoreanLaw.Source.SocialWelfare
import KoreanLaw.Source.Healthcare
import KoreanLaw.Source.HealthInsurance
import KoreanLaw.Source.Education
import KoreanLaw.Source.HealthyFamily
import KoreanLaw.Source.HigherEducation
import KoreanLaw.Source.LifelongEducation
import KoreanLaw.Source.Culture
import KoreanLaw.Source.KoreanLanguage
import KoreanLaw.Source.Consumers
import KoreanLaw.Source.SmallEnterprises
import KoreanLaw.Source.Cooperatives
import KoreanLaw.Source.ScienceTechnology
import KoreanLaw.Source.IntelligentInformatization
import KoreanLaw.Source.ElectronicDocuments
import KoreanLaw.Source.NationalTerritory
import KoreanLaw.Source.WaterManagement
import KoreanLaw.Source.InternationalDevelopment
import KoreanLaw.Source.Architecture

namespace KoreanLaw

def edition : Code → Edition
  | .constitution => Source.Constitution.edition
  | .civil => Source.Civil.edition
  | .criminal => Source.Criminal.edition
  | .commercial => Source.Commercial.edition
  | .civilProcedure => Source.CivilProcedure.edition
  | .criminalProcedure => Source.CriminalProcedure.edition
  | .administrative => Source.Administrative.edition
  | .october27 => Source.October27.edition
  | .itaewon => Source.Itaewon.edition
  | .report112 => Source.Report112.edition
  | .rescue119 => Source.Rescue119.edition
  | .emergency119 => Source.Emergency119.edition
  | .flightDecember29 => Source.FlightDecember29.edition
  | .veterans1959 => Source.Veterans1959.edition
  | .dismissal1980 => Source.Dismissal1980.edition
  | .soloEnterprise => Source.SoloEnterprise.edition
  | .pyeongChang2018 => Source.PyeongChang2018.edition
  | .administrativeProcedure => Source.AdministrativeProcedure.edition
  | .administrativeAppeals => Source.AdministrativeAppeals.edition
  | .administrativeLitigation => Source.AdministrativeLitigation.edition
  | .administrativeInvestigation => Source.AdministrativeInvestigation.edition
  | .publicOrder => Source.PublicOrder.edition
  | .civilExecution => Source.CivilExecution.edition
  | .nonContentious => Source.NonContentious.edition
  | .courtOrganization => Source.CourtOrganization.edition
  | .nationalTaxes => Source.NationalTaxes.edition
  | .localTaxes => Source.LocalTaxes.edition
  | .nationality => Source.Nationality.edition
  | .constitutionalCourt => Source.ConstitutionalCourt.edition
  | .nationalAssembly => Source.NationalAssembly.edition
  | .governmentOrganization => Source.GovernmentOrganization.edition
  | .localAutonomy => Source.LocalAutonomy.edition
  | .nationalOfficials => Source.NationalOfficials.edition
  | .localOfficials => Source.LocalOfficials.edition
  | .petition => Source.Petition.edition
  | .informationDisclosure => Source.InformationDisclosure.edition
  | .personalInformation => Source.PersonalInformation.edition
  | .promulgation => Source.Promulgation.edition
  | .genderEquality => Source.GenderEquality.edition
  | .administrativeRegulation => Source.AdministrativeRegulation.edition
  | .civilPetitions => Source.CivilPetitions.edition
  | .electronicGovernment => Source.ElectronicGovernment.edition
  | .publicRecords => Source.PublicRecords.edition
  | .publicData => Source.PublicData.edition
  | .governmentEvaluation => Source.GovernmentEvaluation.edition
  | .statistics => Source.Statistics.edition
  | .stateCompensation => Source.StateCompensation.edition
  | .legalAid => Source.LegalAid.edition
  | .civilConciliation => Source.CivilConciliation.edition
  | .arbitration => Source.Arbitration.edition
  | .familyLitigation => Source.FamilyLitigation.edition
  | .privateInternational => Source.PrivateInternational.edition
  | .familyRegistration => Source.FamilyRegistration.edition
  | .realEstateRegistration => Source.RealEstateRegistration.edition
  | .commercialRegistration => Source.CommercialRegistration.edition
  | .courtDeposit => Source.CourtDeposit.edition
  | .residentRegistration => Source.ResidentRegistration.edition
  | .nationalFinance => Source.NationalFinance.edition
  | .localFinance => Source.LocalFinance.edition
  | .nationalAccounting => Source.NationalAccounting.edition
  | .localAccounting => Source.LocalAccounting.edition
  | .nationalContracts => Source.NationalContracts.edition
  | .localContracts => Source.LocalContracts.edition
  | .laborStandards => Source.LaborStandards.edition
  | .employmentPolicy => Source.EmploymentPolicy.edition
  | .laborRelations => Source.LaborRelations.edition
  | .minimumWage => Source.MinimumWage.edition
  | .socialSecurity => Source.SocialSecurity.edition
  | .socialWelfare => Source.SocialWelfare.edition
  | .healthcare => Source.Healthcare.edition
  | .healthInsurance => Source.HealthInsurance.edition
  | .education => Source.Education.edition
  | .healthyFamily => Source.HealthyFamily.edition
  | .higherEducation => Source.HigherEducation.edition
  | .lifelongEducation => Source.LifelongEducation.edition
  | .culture => Source.Culture.edition
  | .koreanLanguage => Source.KoreanLanguage.edition
  | .consumers => Source.Consumers.edition
  | .smallEnterprises => Source.SmallEnterprises.edition
  | .cooperatives => Source.Cooperatives.edition
  | .scienceTechnology => Source.ScienceTechnology.edition
  | .intelligentInformatization => Source.IntelligentInformatization.edition
  | .electronicDocuments => Source.ElectronicDocuments.edition
  | .nationalTerritory => Source.NationalTerritory.edition
  | .waterManagement => Source.WaterManagement.edition
  | .internationalDevelopment => Source.InternationalDevelopment.edition
  | .architecture => Source.Architecture.edition

def article? (code : Code) (main : Nat) (sub : Nat := 0) : Option Article :=
  (edition code).find? main sub

def Code.ofString? (s : String) : Option Code :=
  if s == "헌법" then some .constitution else Code.all.find? (·.title == s)

def Number.parse? (s : String) : Option Number := do
  let parsePositive := fun (str : String) => do
    let n ← str.toNat?
    guard (n > 0)
    return n
  let raw := if s.startsWith "제" then
      if s.endsWith "조" then ((s.drop 1).dropEnd 1).toString
      else (s.drop 1).toString.replace "조의" "-"
    else s
  match raw.splitOn "-" with
  | [n] => return ⟨← parsePositive n, 0⟩
  | [n, sub] => return ⟨← parsePositive n, ← parsePositive sub⟩
  | _ => none

end KoreanLaw
