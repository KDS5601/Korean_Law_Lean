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
