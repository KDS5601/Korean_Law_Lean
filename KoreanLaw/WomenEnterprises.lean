import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 여성기업지원에 관한 법률 -/

namespace KoreanLaw.WomenEnterprises

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«여성기업» : LegalTerm .womenEnterprises :=
  ⟨"여성기업", "제2조제1호", "\"여성기업\"이란 여성이 소유하고 경영하는 기업으로서 대통령령으로 정하는 기준에 해당하는 기업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«여성경제인» : LegalTerm .womenEnterprises :=
  ⟨"여성경제인", "제2조제2호", "\"여성경제인\"이란 기업의 임원으로서 그 기업의 최고의사 결정에 참여하는 여성을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«공공기관» : LegalTerm .womenEnterprises :=
  ⟨"공공기관", "제2조제3호", "\"공공기관\"이란 「중소기업제품 구매촉진 및 판로지원에 관한 법률」 제2조제2호에 따른 공공기관을 말한다."⟩

/-- 제13조제1항. 설치 선언. -/
def «설치».«한국여성경제인협회» : Institution .womenEnterprises :=
  ⟨"한국여성경제인협회", "제13조제1항", .required, "여성경제인의 공동이익의 증진과 건전한 발전을 도모하고 여성의 기업활동 촉진 업무를 효율적으로 수행하게 하기 위하여 한국여성경제인협회(이하 \"협회\"라 한다)를 설립한다."⟩

/-- 제15조제1항. 설치 선언. -/
def «설치».«여성기업종합지원센터» : Institution .womenEnterprises :=
  ⟨"여성기업종합지원센터", "제15조제1항", .optional, "협회는 여성의 창업과 여성기업의 활동을 적극적으로 촉진하기 위하여 각종 정보 및 교육ㆍ훈련ㆍ연수ㆍ상담 등의 서비스를 제공할 수 있는 여성기업종합지원센터(이하 \"지원센터\"라 한다)를 설치할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제2항. 차별적 관행의 시정 중 ‘90일 이내’. -/
abbrev bound4p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제4조제3항. 차별적 관행의 시정 중 ‘90일 이내’. -/
abbrev bound4p3 (days : Nat) : Prop :=
  days ≤ 90

/-- 제5조제1항. 여성기업활동 촉진에 관한 기본계획 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 여성기업활동 촉진에 관한 기본계획 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제7조제1항. 실태 조사 및 통계 작성 중 ‘매년’의 주기. -/
abbrev annual7p1 (years : Nat) : Prop :=
  years = 1

/-- 제20조의2제3항. 여성기업의 확인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조의3제1항. 여성기업의 확인 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조의6. 벌칙 중 ‘3년 이하’. -/
abbrev bound20s6 (years : Nat) : Prop :=
  years ≤ 3

/-- 제20조의6. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount20s6 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제20조의7. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare20s7 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제21조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제21조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount21p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.WomenEnterprises
