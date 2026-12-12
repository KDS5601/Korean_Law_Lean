import KoreanLaw.Core

/-! 민원 처리에 관한 법률 -/

namespace KoreanLaw.CivilPetitions

/-- 제5조제1항. 민원인이 받을 응답의 요건. -/
abbrev response (prompt fair courteous lawful : Prop) : Prop :=
  prompt ∧ fair ∧ courteous ∧ lawful

/-- 제6조제1항. 특별한 규정이 없을 때 지연의 이유로 삼을 수 없는 사유. -/
abbrev improperDelay (specialProvision timeRemaining unrelatedArrears : Prop) : Prop :=
  ¬ specialProvision ∧ (timeRemaining ∨ unrelatedArrears)

/-- 제6조제2항. 처리 절차 강화의 제한. -/
abbrev stricterProcess (strengthened statutoryRule delegated : Prop) : Prop :=
  strengthened → statutoryRule ∨ delegated

/-- 제7조의2제1항. 민원의 날의 월과 일. -/
def calendarDate7a2p1 : Nat × Nat := (11, 24)

/-- 제9조제1항. 민원 접수 보류·거부의 제한. -/
abbrev acceptance (received specialRule withheld refused : Prop) : Prop :=
  received ∧ ¬ specialRule → ¬ withheld ∧ ¬ refused

/-- 제10조제1항. 추가 서류 요구 금지. -/
abbrev requiredDocuments (requested requiredByRules : Prop) : Prop :=
  requested → requiredByRules

/-- 제10조제3항. 불필요한 서류 요구의 금지 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem10p3
    (item1 : Prop) -- 민원인이 소지한 주민등록증ㆍ여권ㆍ자동차운전면허증 등 행정기관이 발급한 증명서로 그 민원의 처리에 필요한 내용을 확인할 수 있는 경우
    (item2 : Prop) -- 해당 행정기관의 공부(公簿) 또는 행정정보로 그 민원의 처리에 필요한 내용을 확인할 수 있는 경우
    (item3 : Prop) -- 「전자정부법」 제36조제1항에 따른 행정정보의 공동이용을 통하여 그 민원의 처리에 필요한 내용을 확인할 수 있는 경우
    (item4 : Prop) -- 행정기관이 증명서류나 구비서류를 다른 행정기관으로부터 전자문서로 직접 발급받아 그 민원의 처리에 필요한 내용을 확인할 수 있는 경우로서 민원인이 행정기관에 미리 해당 증명서류 또는 구비서류에 대하여 관계법령등에서 정한 수수료 등을 납부한 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조의2제2항. 민원인의 요구에 의한 본인정보 공동이용 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem10a2p2
    (item1 : Prop) -- 「전자정부법」 제39조
    (item2 : Prop) -- 「국세기본법」 제81조의13
    (item3 : Prop) -- 「관세법」 제116조
    (item4 : Prop) -- 「지방세기본법」 제86조
    (item5 : Prop) -- 「가족관계의 등록 등에 관한 법률」 제13조
    (item6 : Prop) -- 「부동산등기법」 제109조의2
    (item7 : Prop) -- 「주민등록법」 제30조
    (item8 : Prop) -- 「공간정보의 구축 및 관리 등에 관한 법률」 제76조
    (item9 : Prop) -- 「자동차관리법」 제69조
    (item10 : Prop) -- 「건축법」 제32조
    (item11 : Prop) -- 「상업등기법」 제21조
    (item12 : Prop) -- 그 밖에 제1호부터 제11호까지의 규정과 유사한 규정으로서 대통령령으로 정하는 법률의 관련 규정
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11
    ∨ item12

/-- 제10조의2제6항. 민원인의 요구에 의한 본인정보 공동이용 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem10a2p6
    (item1 : Prop) -- 「전자정부법」 제10조에 따른 민원인의 본인 확인 방법
    (item2 : Prop) -- 행정기관이 보유하고 있는 지문 등의 생체정보를 이용하는 방법
    (item3 : Prop) -- 「주민등록법」 제35조제2호, 「도로교통법」 제137조제7항, 「여권법」 제23조의2제2항에 따라 신분증명서의 진위를 확인하는 방법
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제1항. 5일 이하의 처리기간을 근무시간으로 환산. -/
def workHours (days : Nat) : Option Nat :=
  if days ≤ 5 then some (8 * days) else none

/-- 제19조제2항. 6일 이상 처리기간의 산입일. -/
abbrev countedDay (holiday saturday : Prop) (periodDays : Nat) : Prop :=
  6 ≤ periodDays ∧ ¬ holiday ∧ ¬ saturday

/-- 제21조. 민원 처리의 예외 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem21
    (item1 : Prop) -- 고도의 정치적 판단을 요하거나 국가기밀 또는 공무상 비밀에 관한 사항
    (item2 : Prop) -- 수사, 재판 및 형집행에 관한 사항 또는 감사원의 감사가 착수된 사항
    (item3 : Prop) -- 행정심판, 행정소송, 헌법재판소의 심판, 감사원의 심사청구, 그 밖에 다른 법률에 따라 불복구제절차가 진행 중인 사항
    (item4 : Prop) -- 법령에 따라 화해ㆍ알선ㆍ조정ㆍ중재 등 당사자 간의 이해 조정을 목적으로 행하는 절차가 진행 중인 사항
    (item5 : Prop) -- 판결ㆍ결정ㆍ재결ㆍ화해ㆍ조정ㆍ중재 등에 따라 확정된 권리관계에 관한 사항
    (item6 : Prop) -- 감사원이 감사위원회의의 결정을 거쳐 행하는 사항
    (item7 : Prop) -- 각급 선거관리위원회의 의결을 거쳐 행하는 사항
    (item8 : Prop) -- 사인 간의 권리관계 또는 개인의 사생활에 관한 사항
    (item9 : Prop) -- 행정기관의 소속 직원에 대한 인사행정상의 행위에 관한 사항
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제23조제1항. 반복 민원의 종결 요건. -/
abbrev repeatClosure (sameContent statutoryPetition goodCause laterRequest : Prop) (submissions notifications : Nat) : Prop :=
  sameContent ∧ ¬ statutoryPetition ∧ ¬ goodCause ∧ 3 ≤ submissions ∧
    2 ≤ notifications ∧ laterRequest

/-- 제27조제2항. 처리결과의 통지 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem27p2
    (item1 : Prop) -- 민원인의 동의가 있는 경우
    (item2 : Prop) -- 민원인이 전자민원창구나 통합전자민원창구를 통하여 전자문서로 민원을 신청하는 경우
    : Prop :=
  item1 ∨ item2

/-- 제35조제1항. 법정민원 거부처분에 대한 이의신청. -/
abbrev objection (contestsRefusal written : Prop) (daysSinceRefusal : Nat) : Prop :=
  contestsRefusal ∧ written ∧ daysSinceRefusal ≤ 60

/-- 제35조제2항. 이의신청 결정과 연장. -/
abbrev decision (unavoidable reasonsNotified : Prop) (days extensionDays : Nat) : Prop :=
  days ≤ 10 ∨ (unavoidable ∧ reasonsNotified ∧ extensionDays ≤ 10 ∧ days ≤ 10 + extensionDays)

end KoreanLaw.CivilPetitions
