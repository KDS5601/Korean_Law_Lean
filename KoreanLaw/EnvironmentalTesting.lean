import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 환경분야 시험ㆍ검사 등에 관한 법률 -/

namespace KoreanLaw.EnvironmentalTesting

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«시험ㆍ검사등» : LegalTerm .environmentalTesting :=
  ⟨"시험ㆍ검사등", "제2조제1호", "\"시험ㆍ검사등\"이란 환경의 관리ㆍ보전을 위하여 환경분야 관련 법령에 따라 수행하는 환경오염 또는 환경유해성의 측정ㆍ분석ㆍ평가(측정ㆍ분석ㆍ평가를 위한 시료의 채취를 포함한다), 측정기기ㆍ환경설비의 시험ㆍ검사 및 이와 관련된 규격의 제정ㆍ확인 등을 말한다. 다만, 해양수산부 소관 법률에 따른 해양환경 분야의 경우는 제외한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«측정기기» : LegalTerm .environmentalTesting :=
  ⟨"측정기기", "제2조제2호", "\"측정기기\"라 함은 제6조제1항 각 호의 규정에 따른 오염물질 등을 측정ㆍ분석하거나 검사하는 장비 또는 기기를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 환경시험ㆍ검사발전기본계획의 수립. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

/-- 제34조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제33조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 환경시험ㆍ검사발전기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle3p1 (years : Nat) : Prop :=
  years = 5

/-- 제3조제2항. 환경시험ㆍ검사발전기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems3p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제7조. 공정시험기준 관련 법령 등의 협의 중 각 호의 결합(어느 하나). -/
abbrev anyItem7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조의2제1항. 신제품에 대한 예비형식승인 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조의2제4항. 신제품에 대한 예비형식승인 중 ‘3개월 이내’. -/
abbrev bound9s2p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제9조의2제5항. 신제품에 대한 예비형식승인 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s2p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조의3제3항. 간이측정기의 성능인증 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s3p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조. 형식승인 및 수입신고의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제3항. 환경측정기기검사기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제14조제1항. 환경측정기기검사기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 item4s2 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제14조제1항. 환경측정기기검사기관의 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound14p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제14조제1항제2호. 환경측정기기검사기관의 지정취소 등 중 ‘2년 이내’. -/
abbrev bound14p1i2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제14조제1항제2호. 환경측정기기검사기관의 지정취소 등 중 ‘2년 이상’. -/
abbrev bound14p1i2n2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제14조제1항제6호. 환경측정기기검사기관의 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound14p1i6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제16조제5항. 측정대행업의 등록 중 ‘20일 이내’. -/
abbrev bound16p5 (days : Nat) : Prop :=
  days ≤ 20

/-- 제16조의2제5항. 측정대행계약관리기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s2p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조의2제5항. 측정대행계약관리기관의 지정 등 중 ‘6개월 이내’. -/
abbrev bound16s2p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제17조제1항. 측정대행업의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 item5 item6 item6s2 item7 item7s2 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7 ∨ item7s2 ∨ item8

/-- 제17조제1항. 측정대행업의 등록취소 등 중 ‘1년 이내’. -/
abbrev bound17p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제17조제1항제2호. 측정대행업의 등록취소 등 중 ‘2년 이내’. -/
abbrev bound17p1i2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제17조제1항제2호. 측정대행업의 등록취소 등 중 ‘2년 이상’. -/
abbrev bound17p1i2n2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제17조제1항제6호. 측정대행업의 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound17p1i6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제17조의2제1항. 측정대행업 기술인력의 자격정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조의2제6항. 시험ㆍ검사기관의 정도관리 중 ‘1명 이상’. -/
abbrev bound18s2p6 (people : Nat) : Prop :=
  people ≥ 1

/-- 제19조제2항. 환경측정분석사 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p2 (item1 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5

/-- 제20조제1항. 환경측정분석사의 자격취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조제1항. 환경측정분석사의 자격취소 등 중 ‘3년 이내’. -/
abbrev bound20p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제22조. 교육 및 검정기관의 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem22 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제2항. 사후관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p2 (item1 item1s2 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제29조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem29 (item1 item1s2 item2 item3 item3s2 item4 item4s2 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item4s2 ∨ item5

/-- 제32조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem32 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제33조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound33p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제33조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount33p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제33조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제33조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound33p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제33조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount33p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제33조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제33조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound33p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제33조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount33p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제34조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare34 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제35조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount35p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제35조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p2 (item1 item2 item2s2 item2s3 item3 item4 item4s2 item4s3 item4s4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3 ∨ item4 ∨ item4s2 ∨ item4s3 ∨ item4s4 ∨ item5 ∨ item6 ∨ item7

/-- 제35조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount35p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.EnvironmentalTesting
