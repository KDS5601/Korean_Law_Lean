import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 수출용 원재료에 대한 관세 등 환급에 관한 특례법 -/

namespace KoreanLaw.CustomsRefund

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«관세등» : LegalTerm .customsRefund :=
  ⟨"관세등", "제2조제1호", "“관세등”이란 관세, 임시수입부가세, 개별소비세, 주세, 교통ㆍ에너지ㆍ환경세, 농어촌특별세 및 교육세를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«수출등» : LegalTerm .customsRefund :=
  ⟨"수출등", "제2조제2호", "“수출등”이란 「관세법」, 「임시수입부가세법」, 「개별소비세법」, 「주세법」, 「교통ㆍ에너지ㆍ환경세법」, 「농어촌특별세법」 및 「교육세법」(이하 “「관세법」등”이라 한다)의 규정에도 불구하고 제4조 각 호의 어느 하나에 해당하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«수출물품» : LegalTerm .customsRefund :=
  ⟨"수출물품", "제2조제3호", "“수출물품”이란 수출등의 용도에 제공되는 물품을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«소요량» : LegalTerm .customsRefund :=
  ⟨"소요량", "제2조제4호", "“소요량”이란 수출물품을 생산(수출물품을 가공ㆍ조립ㆍ수리ㆍ재생 또는 개조하는 것을 포함한다. 이하 같다)하는 데에 드는 원재료의 양으로서 생산과정에서 정상적으로 발생되는 손모량(損耗量)을 포함한 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«환급» : LegalTerm .customsRefund :=
  ⟨"환급", "제2조제5호", "“환급”이란 제3조에 따른 수출용원재료를 수입하는 때에 납부하였거나 납부할 관세등을 「관세법」등의 규정에도 불구하고 이 법에 따라 수출자나 수출물품의 생산자에게 되돌려 주는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«정산» : LegalTerm .customsRefund :=
  ⟨"정산", "제2조제6호", "“정산”이란 제6조제1항에 따라 제3조에 따른 수출용원재료에 대하여 일정 기간별로 일괄납부(一括納付)할 관세등과 제16조제3항에 따라 지급이 보류된 환급금을 상계(相計)하는 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제20조제1항. 환급등 신청일부터 보관할 지정 서류와 대통령령상 기간 상한. -/
abbrev retention (prescribedDocument retained : Prop) (decreeMonths : Nat) : Prop :=
  prescribedDocument → retained ∧ decreeMonths ≤ 60

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 환급대상 원재료 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제4조. 환급대상 수출등 중 각 호의 결합(어느 하나). -/
abbrev anyItem4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제6조제1항. 관세등의 일괄납부 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제9조제1항. 관세등의 환급 중 ‘2년 이내’. -/
abbrev bound9p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제9조제1항. 관세등의 환급 중 ‘3년 이내’. -/
abbrev bound9p1n2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제10조제4항. 환급금의 산출 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제2항. 평균세액증명 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제2항. 기초원재료납세증명 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제1항. 환급신청 중 ‘5년 이내’. -/
abbrev bound14p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제14조제1항. 환급신청 중 ‘5년 이내’. -/
abbrev bound14p1n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제21조제1항. 과다환급금의 징수 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조제6항. 과다환급금의 징수 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound23p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제23조제1항. 벌칙 중 ‘5배 이하’. -/
abbrev bound23p1n2 (multiple : Nat) : Prop :=
  multiple ≤ 5

/-- 제23조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound23p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제23조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount23p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제23조제3항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount23p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제23조제4항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount23p4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제23조의5. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare23s5 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.CustomsRefund
