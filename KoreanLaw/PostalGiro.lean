import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 우편대체법 -/

namespace KoreanLaw.PostalGiro

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«우편대체» : LegalTerm .postalGiro :=
  ⟨"우편대체", "제3조제1호", "“우편대체”란 이 법에 따라 체신관서에서 취급하는 납입ㆍ지급 및 이체를 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«납입» : LegalTerm .postalGiro :=
  ⟨"납입", "제3조제2호", "“납입”이란 가입자 또는 가입자 아닌 자가 가입자의 계좌에 금액을 입금하는 것을 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«지급» : LegalTerm .postalGiro :=
  ⟨"지급", "제3조제3호", "“지급”이란 가입자의 계좌에 입금된 금액을 그 가입자나 가입자가 지정한 자에게 지급하는 것을 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«이체» : LegalTerm .postalGiro :=
  ⟨"이체", "제3조제4호", "“이체”란 가입자의 계좌에 입금된 금액을 그 가입자가 지정하는 다른 계좌로 옮기는 것을 말한다."⟩

/-- 제3조제5호. 정의 선언. -/
def «정의».«자동이체» : LegalTerm .postalGiro :=
  ⟨"자동이체", "제3조제5호", "“자동이체”란 가입자와 체신관서와의 사전협약에 의하여 정기적으로 발생하는 각종 세금 및 공과금과 공공요금 등의 수납을 위하여 자동으로 이체하는 것을 말한다."⟩

/-- 제3조제6호. 정의 선언. -/
def «정의».«가입자» : LegalTerm .postalGiro :=
  ⟨"가입자", "제3조제6호", "“가입자”란 우편대체를 위하여 계좌를 가진 자를 말한다."⟩

/-- 제3조제7호. 정의 선언. -/
def «정의».«지급증서» : LegalTerm .postalGiro :=
  ⟨"지급증서", "제3조제7호", "“지급증서”란 지급금을 받을 권리를 증명하기 위하여 체신관서에서 발행하는 증서를 말한다."⟩

/-- 제3조제8호. 정의 선언. -/
def «정의».«우편대체자금» : LegalTerm .postalGiro :=
  ⟨"우편대체자금", "제3조제8호", "“우편대체자금”이란 우편대체로서 입금된 금액 및 「우편환법」에 따른 우편환금액 중 지급에 지장이 없는 자금을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제27조제1항. 지급증서 유효기간 후 미청구 소멸. -/
abbrev lapse (certificateExpired noClaimWithinThreeYears extinguished : Prop) : Prop :=
  certificateExpired ∧ noClaimWithinThreeYears → extinguished

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제17조. 지급증서의 재발행 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제2항. 수수료의 반환 중 ‘1년 이내’. -/
abbrev bound19p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제24조. 면책 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제1항. 계좌의 폐쇄 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제27조제1항. 권리의 소멸 중 ‘3년 이내’. -/
abbrev bound27p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제27조의2. 지급 미청구자에 대한 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem27s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.PostalGiro
