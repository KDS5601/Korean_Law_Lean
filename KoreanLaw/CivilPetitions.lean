import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 민원 처리에 관한 법률 -/

namespace KoreanLaw.CivilPetitions

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«민원» : LegalTerm .civilPetitions :=
  ⟨"민원", "제2조제1호", "\"민원\"이란 민원인이 행정기관에 대하여 처분 등 특정한 행위를 요구하는 것을 말하며, 그 종류는 다음 각 목과 같다.\n가. 일반민원\n1) 법정민원: 법령ㆍ훈령ㆍ예규ㆍ고시ㆍ자치법규 등(이하 \"관계법령등\"이라 한다)에서 정한 일정 요건에 따라 인가ㆍ허가ㆍ승인ㆍ특허ㆍ면허 등을 신청하거나 장부ㆍ대장 등에 등록ㆍ등재를 신청 또는 신고하거나 특정한 사실 또는 법률관계에 관한 확인 또는 증명을 신청하는 민원\n2) 질의민원: 법령ㆍ제도ㆍ절차 등 행정업무에 관하여 행정기관의 설명이나 해석을 요구하는 민원\n3) 건의민원: 행정제도 및 운영의 개선을 요구하는 민원\n4) 기타민원: 법정민원, 질의민원, 건의민원 및 고충민원 외에 행정기관에 단순한 행정절차 또는 형식요건 등에 대한 상담ㆍ설명을 요구하거나 일상생활에서 발생하는 불편사항에 대하여 알리는 등 행정기관에 특정한 행위를 요구하는 민원\n나. 고충민원: 「부패방지 및 국민권익위원회의 설치와 운영에 관한 법률」 제2조제5호에 따른 고충민원"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«민원인» : LegalTerm .civilPetitions :=
  ⟨"민원인", "제2조제2호", "\"민원인\"이란 행정기관에 민원을 제기하는 개인ㆍ법인 또는 단체를 말한다. 다만, 행정기관(사경제의 주체로서 제기하는 경우는 제외한다), 행정기관과 사법(私法)상 계약관계(민원과 직접 관련된 계약관계만 해당한다)에 있는 자, 성명ㆍ주소 등이 불명확한 자 등 대통령령으로 정하는 자는 제외한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«행정기관» : LegalTerm .civilPetitions :=
  ⟨"행정기관", "제2조제3호", "\"행정기관\"이란 다음 각 목의 자를 말한다.\n가. 국회ㆍ법원ㆍ헌법재판소ㆍ중앙선거관리위원회의 행정사무를 처리하는 기관, 중앙행정기관(대통령 소속 기관과 국무총리 소속 기관을 포함한다. 이하 같다)과 그 소속 기관, 지방자치단체와 그 소속 기관\n나. 공공기관\n1) 「공공기관의 운영에 관한 법률」 제4조에 따른 법인ㆍ단체 또는 기관\n2) 「지방공기업법」에 따른 지방공사 및 지방공단\n3) 특별법에 따라 설립된 특수법인\n4) 「초ㆍ중등교육법」ㆍ「고등교육법」 및 그 밖의 다른 법률에 따라 설치된 각급 학교\n5) 그 밖에 대통령령으로 정하는 법인ㆍ단체 또는 기관\n다. 법령 또는 자치법규에 따라 행정권한이 있거나 행정권한을 위임 또는 위탁받은 법인ㆍ단체 또는 그 기관이나 개인"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«처분» : LegalTerm .civilPetitions :=
  ⟨"처분", "제2조제4호", "\"처분\"이란 「행정절차법」 제2조제2호의 처분을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«복합민원» : LegalTerm .civilPetitions :=
  ⟨"복합민원", "제2조제5호", "\"복합민원\"이란 하나의 민원 목적을 실현하기 위하여 관계법령등에 따라 여러 관계 기관(민원과 관련된 단체ㆍ협회 등을 포함한다. 이하 같다) 또는 관계 부서의 인가ㆍ허가ㆍ승인ㆍ추천ㆍ협의 또는 확인 등을 거쳐 처리되는 법정민원을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«다수인관련민원» : LegalTerm .civilPetitions :=
  ⟨"다수인관련민원", "제2조제6호", "\"다수인관련민원\"이란 5세대(世帶) 이상의 공동이해와 관련되어 5명 이상이 연명으로 제출하는 민원을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«무인민원발급창구» : LegalTerm .civilPetitions :=
  ⟨"무인민원발급창구", "제2조제8호", "\"무인민원발급창구\"란 행정기관의 장이 행정기관 또는 공공장소 등에 설치하여 민원인이 직접 민원문서를 발급받을 수 있도록 하는 전자장비를 말한다."⟩

/-- 제34조제1항. 설치 선언. -/
def «설치».«민원조정위원회» : Institution .civilPetitions :=
  ⟨"민원조정위원회", "제34조제1항", .required, "행정기관의 장은 다음 각 호의 사항을 심의하기 위하여 민원조정위원회를 설치ㆍ운영하여야 한다.\n1. 장기 미해결 민원, 반복 민원 및 다수인관련민원에 대한 해소ㆍ방지 대책\n2. 거부처분에 대한 이의신청\n3. 민원처리 주무부서의 법규적용의 타당성 여부와 제32조제3항제4호에 따른 재심의\n4. 그 밖에 대통령령으로 정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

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
