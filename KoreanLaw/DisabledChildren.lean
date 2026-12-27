import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 장애아동 복지지원법 -/

namespace KoreanLaw.DisabledChildren

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«장애아동» : LegalTerm .disabledChildren :=
  ⟨"장애아동", "제2조제1호", "“장애아동”이란 18세 미만의 사람 중 「장애인복지법」 제32조에 따라 등록한 장애인을 말한다. 다만, 9세 미만의 아동으로서 장애가 있다고 보건복지부장관이 별도로 인정하는 사람을 포함한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«장애아동 보호자» : LegalTerm .disabledChildren :=
  ⟨"장애아동 보호자", "제2조제2호", "“장애아동 보호자”(이하 “보호자”라 한다)란 친권자, 후견인, 장애아동을 보호ㆍ양육ㆍ교육하거나 그 의무가 있는 자 또는 업무ㆍ고용 등의 관계로 사실상 장애아동을 보호ㆍ감독하는 자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«장애아동 복지지원» : LegalTerm .disabledChildren :=
  ⟨"장애아동 복지지원", "제2조제3호", "“장애아동 복지지원”(이하 “복지지원”이라 한다)이란 국가와 지방자치단체가 장애아동의 특별한 복지적 욕구에 따라 의료비지원, 보육지원, 가족지원 및 장애아동의 발달에 필요한 지원 등 다양한 인적ㆍ물적 자원을 제공하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«복지지원 대상자» : LegalTerm .disabledChildren :=
  ⟨"복지지원 대상자", "제2조제4호", "“복지지원 대상자”란 이 법에 따라 복지지원을 받는 사람을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«장애아동 복지지원 이용권» : LegalTerm .disabledChildren :=
  ⟨"장애아동 복지지원 이용권", "제2조제5호", "“장애아동 복지지원 이용권”(이하 “복지지원 이용권”이라 한다)이란 그 명칭 또는 형태와 상관없이 이용자가 제공자에게 제시하여 일정한 복지지원을 받을 수 있도록 복지지원의 수량 또는 그에 상응하는 금액이 기재(전자적 또는 자기적 방법에 따른 기록을 포함한다)된 증표를 말한다. 다만, 제22조제1항에 따른 보육료 지원의 경우에는 「영유아보육법」 제34조의3에 따른 보육서비스 이용권으로 대체한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제12조제4항. 같은 정밀검사 비용 중 다른 법에 따른 발달장애 정밀진단 지원분의 중복 지원 배제. -/
abbrev noOverlap (coveredUnderOtherAct alsoFundedHere : Prop) : Prop :=
  coveredUnderOtherAct → ¬alsoFundedHere

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1호. ‘장애아동’의 정의 중 ‘18세 미만’. -/
abbrev bound2i1 (age : Nat) : Prop :=
  age < 18

/-- 제2조제1호. ‘장애아동’의 정의 중 ‘9세 미만’. -/
abbrev bound2i1n2 (age : Nat) : Prop :=
  age < 9

/-- 제11조제1항. 장애아동 복지지원 실태조사 중 ‘3년마다’. -/
abbrev cycle11p1 (years : Nat) : Prop :=
  years = 3

/-- 제14조제3항. 복지지원 대상자 선정 중 ‘30일 이내’. -/
abbrev bound14p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제21조제6항. 발달재활서비스지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조의2. 발달재활서비스 제공기관의 장과 종사자의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제21조의2제5호. 발달재활서비스 제공기관의 장과 종사자의 결격사유 중 ‘300만원 이상’(원 단위). -/
abbrev amount21s2i5 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제24조의3. 장애아 돌보미의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제24조의4제1항. 장애아 돌보미의 자격 정지 및 자격 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s4p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조의4제1항. 장애아 돌보미의 자격 정지 및 자격 취소 중 ‘1년 이내’. -/
abbrev bound24s4p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제24조의4제2항. 장애아 돌보미의 자격 정지 및 자격 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s4p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제24조의4제2항제5호. 장애아 돌보미의 자격 정지 및 자격 취소 중 ‘3회 이상’. -/
abbrev bound24s4p2i5 (times : Nat) : Prop :=
  times ≥ 3

/-- 제27조. 취약가정 복지지원 우선제공 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제27조제2호. 취약가정 복지지원 우선제공 중 ‘2명 이상’. -/
abbrev bound27i2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제29조제1항. 복지지원 비용의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조. 복지지원 제공기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item2 item3 item4 item5 item5s2 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7

/-- 제32조제3항. 장애영유아 어린이집 중 ‘매년’의 주기. -/
abbrev annual32p3 (years : Nat) : Prop :=
  years = 1

/-- 제32조제4항. 장애영유아 어린이집 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p4 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제38조제2항. 이의신청 중 ‘90일 이내’. -/
abbrev bound38p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제38조제2항. 이의신청 중 ‘60일 이내’. -/
abbrev bound38p2n2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제39조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound39p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제39조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount39p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제39조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제39조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound39p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제39조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount39p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제40조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare40 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제41조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제41조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount41p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.DisabledChildren
