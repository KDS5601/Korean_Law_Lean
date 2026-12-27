import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 반도체집적회로의 배치설계에 관한 법률 -/

namespace KoreanLaw.ChipLayouts

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«반도체집적회로» : LegalTerm .chipLayouts :=
  ⟨"반도체집적회로", "제2조제1호", "\"반도체집적회로\"란 반도체 재료 또는 절연(絶緣) 재료의 표면이나 반도체 재료의 내부에 한 개 이상의 능동소자(能動素子)를 포함한 회로소자(回路素子)들과 그들을 연결하는 도선(導線)이 분리될 수 없는 상태로 동시에 형성되어 전자회로의 기능을 가지도록 제조된 중간 및 최종 단계의 제품을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«배치설계» : LegalTerm .chipLayouts :=
  ⟨"배치설계", "제2조제2호", "\"배치설계\"란 반도체집적회로를 제조하기 위하여 여러 가지 회로소자 및 그들을 연결하는 도선을 평면적 또는 입체적으로 배치한 설계를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«창작» : LegalTerm .chipLayouts :=
  ⟨"창작", "제2조제3호", "\"창작\"이란 배치설계 제작자의 지적(知的) 노력의 결과로 통상적이 아닌 배치설계를 제작하는 행위를 말한다. 이 경우 통상적인 배치설계 요소의 조합으로 구성된 경우라도 전체적으로 볼 때 통상적이 아닌 배치설계를 제작하는 행위는 창작으로 본다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«이용» : LegalTerm .chipLayouts :=
  ⟨"이용", "제2조제4호", "\"이용\"이란 다음 각 목의 어느 하나에 해당하는 행위를 말한다.\n가. 배치설계를 복제하는 행위\n나. 배치설계에 따라 반도체집적회로를 제조하는 행위\n다. 배치설계, 배치설계에 따라 제조된 반도체집적회로 또는 반도체집적회로를 사용하여 제조된 물품(이하 \"반도체집적회로등\"이라 한다)을 양도ㆍ대여하거나 전시(양도ㆍ대여를 위한 경우로 한정한다) 또는 수입하는 행위"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«배치설계권» : LegalTerm .chipLayouts :=
  ⟨"배치설계권", "제2조제5호", "\"배치설계권\"이란 배치설계를 제21조제1항에 따라 지식재산처장에게 설정등록함으로써 발생하는 권리를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제40조의3제1항. 잘못 납부한 수수료의 납부자 청구에 따른 반환. -/
abbrev refundDue (mistakenPayment payerRequested : Prop) : Prop :=
  mistakenPayment ∧ payerRequested

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제9조제1항. 배치설계권의 효력이 미치지 아니하는 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제2항. 배치설계권의 양도 및 공유 중 ‘2명 이상’. -/
abbrev bound10p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제11조제3항. 전용이용권 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제3항. 통상이용권 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제1항. 통상이용권 설정의 재정 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제1항제1호. 통상이용권 설정의 재정 중 ‘2년 이상’. -/
abbrev bound13p1i1 (years : Nat) : Prop :=
  years ≥ 2

/-- 제13조제1항제2호. 통상이용권 설정의 재정 중 ‘2년 이상’. -/
abbrev bound13p1i2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제13조제4항. 통상이용권 설정의 재정 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제1항. 재정의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조. 배치설계권의 소멸 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제1항. 배치설계권의 설정등록 신청 중 ‘2년 이내’. -/
abbrev bound19p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제20조제1항. 설정등록 신청의 거절 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조제1항제2호. 설정등록 신청의 거절 중 ‘2명 이상’. -/
abbrev bound20p1i2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제23조제1항. 등록의 효력 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조. 배치설계권의 설정등록 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제39조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem39 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조제1항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제45조제1항. 침해죄 등 중 ‘3년 이하’. -/
abbrev bound45p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제45조제1항. 침해죄 등 중 ‘3천만원 이하’(원 단위). -/
abbrev amount45p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제46조. 거짓 표시의 죄 중 ‘1년 이하’. -/
abbrev bound46 (years : Nat) : Prop :=
  years ≤ 1

/-- 제46조. 거짓 표시의 죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount46 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제47조. 속임수 행위의 죄 중 ‘1년 이하’. -/
abbrev bound47 (years : Nat) : Prop :=
  years ≤ 1

/-- 제47조. 속임수 행위의 죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount47 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제48조. 비밀누설의 죄 중 ‘5년 이하’. -/
abbrev bound48 (years : Nat) : Prop :=
  years ≤ 5

/-- 제48조. 비밀누설의 죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount48 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제49조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare49 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.ChipLayouts
