import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 산업표준화법 -/

namespace KoreanLaw.IndustrialStandards

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«산업표준» : LegalTerm .industrialStandards :=
  ⟨"산업표준", "제2조제1호", "“산업표준”이란 산업표준화를 위한 기준을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«산업표준화» : LegalTerm .industrialStandards :=
  ⟨"산업표준화", "제2조제2호", "“산업표준화”란 다음 각 목의 사항을 통일하고 단순화하는 것을 말한다.\n가. 광공업품의 종류ㆍ형상ㆍ치수ㆍ구조ㆍ장비ㆍ품질ㆍ등급ㆍ성분ㆍ성능ㆍ기능ㆍ내구도ㆍ안전도\n나. 광공업품의 생산방법ㆍ설계방법ㆍ제도방법(製圖方法)ㆍ사용방법ㆍ운용방법ㆍ원단위(原單位) 생산에 관한 작업방법ㆍ안전조건\n다. 광공업품의 포장의 종류ㆍ형상ㆍ치수ㆍ구조ㆍ성능ㆍ등급ㆍ방법\n라. 광공업품 또는 광공업의 기술과 관련되는 시험ㆍ분석ㆍ감정ㆍ검사ㆍ검정ㆍ통계적 기법ㆍ측정방법 및 용어ㆍ약어ㆍ기호ㆍ부호ㆍ표준수(標準數)ㆍ단위\n마. 구축물과 그 밖의 공작물의 설계ㆍ시공방법 또는 안전조건\n바. 기업활동과 관련되는 물품의 조달ㆍ설계ㆍ생산ㆍ운용ㆍ보수ㆍ폐기 등을 관리하는 정보체계 및 전자통신매체에 의한 상업적 거래\n사. 산업활동과 관련된 서비스(전기통신 관련 서비스를 제외한다. 이하 “서비스”라 한다)의 제공절차ㆍ방법ㆍ체계ㆍ평가방법 등에 관한 사항"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«품질경영» : LegalTerm .industrialStandards :=
  ⟨"품질경영", "제2조제3호", "“품질경영”이란 기업ㆍ공공기관ㆍ단체 등(이하 “기업등”이라 한다)이 고객이 만족할 수 있는 품질목표를 설정하고 이를 달성하기 위하여 체계적으로 품질을 계획ㆍ관리ㆍ보증ㆍ개선하는 등의 경영활동을 말한다."⟩

/-- 제4조제1항. 설치 선언. -/
def «설치».«산업표준심의회» : Institution .industrialStandards :=
  ⟨"산업표준심의회", "제4조제1항", .required, "산업통상부에 산업표준심의회(이하 “심의회”라 한다)를 둔다."⟩

/-- 제32조제1항. 설치 선언. -/
def «설치».«한국표준협회» : Institution .industrialStandards :=
  ⟨"한국표준협회", "제32조제1항", .optional, "인증받은자는 산업통상부장관의 인가를 받아 한국표준협회(이하 “협회”라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제10조제1항. 산업통상부장관의 산업표준 제정·개정일부터 적부 확인 주기와 심의회 심의. -/
abbrev review (suitabilityChecked councilReviewed : Prop) (intervalYears : Nat) : Prop :=
  (suitabilityChecked ∧ intervalYears = 5) ∧ councilReviewed

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제5항. 산업표준의 제정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조제5항제3호. 산업표준의 제정 등 중 ‘3년 이상’. -/
abbrev bound5p5i3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제10조제1항. 산업표준의 적부확인 등 중 ‘5년마다’. -/
abbrev cycle10p1 (years : Nat) : Prop :=
  years = 5

/-- 제14조제1항. 인증기관의 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제14조제1항. 인증기관의 지정취소 중 ‘6개월 이내’. -/
abbrev bound14p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제14조제1항제2호. 인증기관의 지정취소 중 ‘1년 이상’. -/
abbrev bound14p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제16조제1항. 서비스의 인증 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제3항. 인증심사원 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p3 (item1 item2 item3 item3s2 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5

/-- 제18조제3항. 인증심사원 중 ‘6개월 이내’. -/
abbrev bound18p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제21조제1항. 표시제거 등의 명령 중 ‘6개월 이내’. -/
abbrev bound21p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제22조제1항. 인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제22조제3항. 인증의 취소 중 ‘1년 이내’. -/
abbrev bound22p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제30조의2제1항. 실태조사 중 ‘매년’의 주기. -/
abbrev annual30s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제30조의2제3항. 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation30s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제31조의2제1항. 품질경영에 관한 종합시책 중 ‘3년마다’. -/
abbrev cycle31s2p1 (years : Nat) : Prop :=
  years = 3

/-- 제32조제3항. 한국표준협회 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제35조제1항. 승계 중 ‘1년 이내’. -/
abbrev bound35p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제41조. 벌칙적용에서의 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem41 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제42조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem42 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제42조. 벌칙 중 ‘3년 이하’. -/
abbrev bound42 (years : Nat) : Prop :=
  years ≤ 3

/-- 제42조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount42 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제43조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare43 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제44조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제44조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount44p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.IndustrialStandards
