import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 에너지이용 합리화법 -/

namespace KoreanLaw.EnergyEfficiency

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«에너지경영시스템» : LegalTerm .energyEfficiency :=
  ⟨"에너지경영시스템", "제2조제1항제1호", "“에너지경영시스템”이란 에너지사용자 또는 에너지공급자가 에너지이용효율을 개선할 수 있는 경영목표를 설정하고, 이를 달성하기 위하여 인적ㆍ물적 자원을 일정한 절차와 방법에 따라 체계적이고 지속적으로 관리하는 경영활동체제를 말한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«에너지관리시스템» : LegalTerm .energyEfficiency :=
  ⟨"에너지관리시스템", "제2조제1항제2호", "“에너지관리시스템”이란 에너지사용을 효율적으로 관리하기 위하여 센서ㆍ계측장비, 분석 소프트웨어 등을 설치하고 에너지사용현황을 실시간으로 모니터링하여 필요시 에너지사용을 제어할 수 있는 통합관리시스템을 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«에너지진단» : LegalTerm .energyEfficiency :=
  ⟨"에너지진단", "제2조제1항제3호", "“에너지진단”이란 에너지를 사용하거나 공급하는 시설에 대한 에너지 이용실태와 손실요인 등을 파악하여 에너지이용효율의 개선 방안을 제시하는 모든 행위를 말한다."⟩

/-- 제45조제1항. 설치 선언. -/
def «설치».«한국에너지공단» : Institution .energyEfficiency :=
  ⟨"한국에너지공단", "제45조제1항", .required, "에너지이용 합리화사업을 효율적으로 추진하기 위하여 한국에너지공단(이하 “공단”이라 한다)을 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제11조제1항. 에너지사용계획의 검토 등. 해당 요청을 받은 자의 이행 의무와 정당한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

/-- 제49조제1항. 공단의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제50조. 공단 이외의 자가 한국에너지공단 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

/-- 제70조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
기후에너지환경부장관이 제69조제3항에 따라 위탁한 업무에 종사하는 기관 또는 단체의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제2항. 에너지이용 합리화 기본계획 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제11조제1항. 에너지사용계획의 검토 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation11p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제5항. 효율관리기자재의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제5항. 대기전력경고표지대상제품의 지정 등 중 각 호의 결합(모두). -/
abbrev allItems19p5 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제22조제7항. 고효율에너지기자재의 인증 등 중 각 호의 결합(모두). -/
abbrev allItems22p7 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제23조제1항. 고효율에너지기자재의 사후관리 중 ‘6개월 이내’. -/
abbrev bound23p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제24조제1항. 시험기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제24조제1항. 시험기관의 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound24p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제24조제2항. 시험기관의 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound24p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제25조제1항. 에너지절약전문기업의 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조. 에너지절약전문기업의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제26조제7호. 에너지절약전문기업의 등록취소 등 중 ‘3년 이내’. -/
abbrev bound26i7 (years : Nat) : Prop :=
  years ≤ 3

/-- 제26조제7호. 에너지절약전문기업의 등록취소 등 중 ‘3년 이상’. -/
abbrev bound26i7n2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제31조제1항. 에너지다소비사업자의 신고 등 중 ‘매년’의 주기. -/
abbrev annual31p1 (years : Nat) : Prop :=
  years = 1

/-- 제31조제2항. 에너지다소비사업자의 신고 등 중 ‘매년’의 주기. -/
abbrev annual31p2 (years : Nat) : Prop :=
  years = 1

/-- 제31조제3항. 에너지다소비사업자의 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제32조제2항. 에너지진단 등 중 ‘3년 이상’. -/
abbrev bound32p2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제33조. 진단기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제33조. 진단기관의 지정취소 등 중 ‘2년 이내’. -/
abbrev bound33 (years : Nat) : Prop :=
  years ≤ 2

/-- 제33조제6호. 진단기관의 지정취소 등 중 ‘3년 이상’. -/
abbrev bound33i6 (years : Nat) : Prop :=
  years ≥ 3

/-- 제39조제2항. 검사대상기기의 검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조제7항. 검사대상기기의 검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p7 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제40조의2제1항. 검사대상기기 사고의 통보 및 조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem40s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제48조. 정관 중 각 호의 결합(모두). -/
abbrev allItems48 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제51조제3호. 임원 중 ‘9명 이내’. -/
abbrev bound51i3 (people : Nat) : Prop :=
  people ≤ 9

/-- 제51조제3호. 임원 중 ‘6명 이내’. -/
abbrev bound51i3n2 (people : Nat) : Prop :=
  people ≤ 6

/-- 제67조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem67 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제68조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem68 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제72조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem72 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제72조. 벌칙 중 ‘2년 이하’. -/
abbrev bound72 (years : Nat) : Prop :=
  years ≤ 2

/-- 제72조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount72 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제73조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem73 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제73조. 벌칙 중 ‘1년 이하’. -/
abbrev bound73 (years : Nat) : Prop :=
  years ≤ 1

/-- 제73조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount73 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제74조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount74 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제75조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount75 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제76조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem76 (item2 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item2 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제76조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount76 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제77조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare77 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제78조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem78p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제78조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount78p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제78조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem78p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제78조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount78p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제78조제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount78p3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제78조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem78p4 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item9s2 item9s3 item9s4 item9s5 item9s6 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item9s2 ∨ item9s3 ∨ item9s4 ∨ item9s5 ∨ item9s6 ∨ item10 ∨ item11 ∨ item12

/-- 제78조제4항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount78p4 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.EnergyEfficiency
