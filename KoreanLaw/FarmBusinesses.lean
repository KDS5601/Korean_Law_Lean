import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 농어업경영체 육성 및 지원에 관한 법률 -/

namespace KoreanLaw.FarmBusinesses

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«농업인» : LegalTerm .farmBusinesses :=
  ⟨"농업인", "제2조제1호", "“농업인”이란 「농업ㆍ농촌 및 식품산업 기본법」 제3조제2호에 따른 농업인을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«농업법인» : LegalTerm .farmBusinesses :=
  ⟨"농업법인", "제2조제2호", "“농업법인”이란 제16조에 따른 영농조합법인과 제19조에 따른 농업회사법인을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«농업경영체» : LegalTerm .farmBusinesses :=
  ⟨"농업경영체", "제2조제3호", "“농업경영체”란 농업인과 농업법인을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«어업인» : LegalTerm .farmBusinesses :=
  ⟨"어업인", "제2조제4호", "“어업인”이란 「수산업ㆍ어촌 발전 기본법」 제3조제3호에 따른 어업인을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«어업법인» : LegalTerm .farmBusinesses :=
  ⟨"어업법인", "제2조제5호", "“어업법인”이란 제16조에 따른 영어조합법인과 제19조에 따른 어업회사법인을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«어업경영체» : LegalTerm .farmBusinesses :=
  ⟨"어업경영체", "제2조제6호", "“어업경영체”란 어업인과 어업법인을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«농어업경영체» : LegalTerm .farmBusinesses :=
  ⟨"농어업경영체", "제2조제7호", "“농어업경영체”란 농업경영체와 어업경영체를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«농어촌 관광휴양사업» : LegalTerm .farmBusinesses :=
  ⟨"농어촌 관광휴양사업", "제2조제8호", "“농어촌 관광휴양사업”이란 「농어촌정비법」 제2조제16호 가목부터 다목까지의 사업을 말한다(다만, 같은 법 제84조에 따른 토지와 시설의 분양은 제외한다)."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제32조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제31조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 등록정보의 확인 등 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation5p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제5조제2항. 등록정보의 확인 등 중 ‘30일 이내’. -/
abbrev bound5p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제6조의2제1항. 등록정보의 정정 또는 말소 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s2p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제6조의2제2항. 등록정보의 정정 또는 말소 중 ‘14일 이내’. -/
abbrev bound6s2p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제6조의3제1항. 등록정보 정정 등에 대한 이의신청 특례 중 ‘30일 이내’. -/
abbrev bound6s3p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제6조의3제2항. 등록정보 정정 등에 대한 이의신청 특례 중 ‘10일 이내’. -/
abbrev bound6s3p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제16조제1항. 영농조합법인 및 영어조합법인의 설립신고 등 중 ‘5인 이상’. -/
abbrev bound16p1 (people : Nat) : Prop :=
  people ≥ 5

/-- 제16조제2항. 영농조합법인 및 영어조합법인의 설립신고 등 중 ‘5인 이상’. -/
abbrev bound16p2 (people : Nat) : Prop :=
  people ≥ 5

/-- 제16조제4항. 영농조합법인 및 영어조합법인의 설립신고 등 중 ‘20일 이내’. -/
abbrev bound16p4 (days : Nat) : Prop :=
  days ≤ 20

/-- 제16조의3제1항. 영농조합법인 및 영어조합법인의 설립등기 등 중 ‘14일 이내’. -/
abbrev bound16s3p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제16조의3제2항. 영농조합법인 및 영어조합법인의 설립등기 등 중 ‘14일 이내’. -/
abbrev bound16s3p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제17조의2제1항. 영농조합법인 및 영어조합법인의 임원 등 중 ‘3분의 2 이상’. -/
abbrev ratio17s2p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제18조제1항. 영농조합법인 및 영어조합법인의 조직변경 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item2s2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4

/-- 제18조제5항. 영농조합법인 및 영어조합법인의 조직변경 중 ‘1개월 이상’. -/
abbrev bound18p5 (months : Nat) : Prop :=
  months ≥ 1

/-- 제18조의2제5항. 영농조합법인 및 영어조합법인의 합병ㆍ분할 중 ‘1개월 이상’. -/
abbrev bound18s2p5 (months : Nat) : Prop :=
  months ≥ 1

/-- 제19조제6항. 농업회사법인 및 어업회사법인의 설립신고 등 중 ‘20일 이내’. -/
abbrev bound19p6 (days : Nat) : Prop :=
  days ≤ 20

/-- 제19조의3제1항. 농업회사법인 및 어업회사법인의 설립등기 등 중 ‘14일 이내’. -/
abbrev bound19s3p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제19조의3제2항. 농업회사법인 및 어업회사법인의 설립등기 등 중 ‘14일 이내’. -/
abbrev bound19s3p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제19조의6. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s6 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제20조의2제8항제1호. 실태조사 중 ‘5명 미만’. -/
abbrev bound20s2p8i1 (people : Nat) : Prop :=
  people < 5

/-- 제20조의3제2항제1호. 해산명령 중 ‘5명 미만’. -/
abbrev bound20s3p2i1 (people : Nat) : Prop :=
  people < 5

/-- 제20조의3제2항제1호. 해산명령 중 ‘1년 이내’. -/
abbrev bound20s3p2i1n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제20조의3제2항제1호. 해산명령 중 ‘5명 이상’. -/
abbrev bound20s3p2i1n3 (people : Nat) : Prop :=
  people ≥ 5

/-- 제20조의3제2항제2호. 해산명령 중 ‘1년 이상’. -/
abbrev bound20s3p2i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제20조의3제2항제6호. 해산명령 중 ‘3회 이상’. -/
abbrev bound20s3p2i6 (times : Nat) : Prop :=
  times ≥ 3

/-- 제20조의5제2항. 종합정보시스템의 구축 중 각 호의 결합(모두). -/
abbrev allItems20s5p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제22조제4항. 농어업교육 계획의 수립 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제3항. 통합농어업교육정보시스템의 운영 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation25p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제27조제3항. 농어업인재개발전문기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제3항. 농어업인재개발전문기관의 지정 등 중 ‘6개월 이내’. -/
abbrev bound27p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제27조제3항제3호. 농어업인재개발전문기관의 지정 등 중 ‘1년 이상’. -/
abbrev bound27p3i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제27조의2제3항. 농어업경영체 지원사업 평가 및 성과관리 전담기관 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27s2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조의3제2항. 공동농업경영체의 지정 등 중 각 호의 결합(모두). -/
abbrev allItems27s3p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제27조의5제1항. 공동농업경영체의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27s5p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조의5제1항제3호. 공동농업경영체의 지정취소 등 중 ‘1년 이상’. -/
abbrev bound27s5p1i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제28조제1항. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제31조. 벌칙 중 ‘5년 이하’. -/
abbrev bound31 (years : Nat) : Prop :=
  years ≤ 5

/-- 제31조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount31 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제31조의2제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조의2제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound31s2p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제31조의2제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount31s2p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제31조의2제2항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount31s2p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제32조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare32 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제33조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount33p1 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제33조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount33p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제33조제2항제2호. 과태료 중 ‘2회 이상’. -/
abbrev bound33p2i2 (times : Nat) : Prop :=
  times ≥ 2

end KoreanLaw.FarmBusinesses
