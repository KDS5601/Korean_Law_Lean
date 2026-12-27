import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 어선원 및 어선 재해보상보험법 -/

namespace KoreanLaw.SeafarerAccidents

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«어선» : LegalTerm .seafarerAccidents :=
  ⟨"어선", "제2조제1항제1호", "\"어선\"이란 「어선법」 제2조제1호라목에 따른 선박을 말한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«어선원» : LegalTerm .seafarerAccidents :=
  ⟨"어선원", "제2조제1항제2호", "\"어선원\"이란 임금을 받을 목적으로 어선에서 근로를 제공하기 위하여 고용된 사람을 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«가족어선원» : LegalTerm .seafarerAccidents :=
  ⟨"가족어선원", "제2조제1항제3호", "\"가족어선원\"이란 어선의 소유자의 배우자(사실혼 관계에 있는 사람을 포함한다) 및 직계 존속ㆍ비속으로서 그 어선에서 근로를 제공하는 사람을 말한다."⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«어선의 소유자» : LegalTerm .seafarerAccidents :=
  ⟨"어선의 소유자", "제2조제1항제4호", "\"어선의 소유자\"란 선주, 어선차용인, 어선관리인, 용선인 등 명칭에 상관 없이 어선원을 고용하고 그 어선원에게 임금을 지급하거나 자기가 직접 또는 가족어선원과 함께 어업 활동을 하는 자를 말한다."⟩

/-- 제2조제1항제5호. 정의 선언. -/
def «정의».«임금» : LegalTerm .seafarerAccidents :=
  ⟨"임금", "제2조제1항제5호", "\"임금\", \"통상임금\", \"승선평균임금\"이란 「선원법」에 따른 각각의 임금, 통상임금, 승선평균임금을 말한다."⟩

/-- 제2조제1항제5호. 정의 선언. -/
def «정의».«통상임금» : LegalTerm .seafarerAccidents :=
  ⟨"통상임금", "제2조제1항제5호", "\"임금\", \"통상임금\", \"승선평균임금\"이란 「선원법」에 따른 각각의 임금, 통상임금, 승선평균임금을 말한다."⟩

/-- 제2조제1항제5호. 정의 선언. -/
def «정의».«승선평균임금» : LegalTerm .seafarerAccidents :=
  ⟨"승선평균임금", "제2조제1항제5호", "\"임금\", \"통상임금\", \"승선평균임금\"이란 「선원법」에 따른 각각의 임금, 통상임금, 승선평균임금을 말한다."⟩

/-- 제2조제1항제6호. 정의 선언. -/
def «정의».«어선원등의 재해» : LegalTerm .seafarerAccidents :=
  ⟨"어선원등의 재해", "제2조제1항제6호", "\"어선원등의 재해\"란 어선원, 가족어선원 및 어선의 소유자(이하 \"어선원등\"이라 한다)가 어업 활동과 관련하여 입은 부상ㆍ질병ㆍ신체장애 또는 사망을 말한다."⟩

/-- 제2조제1항제7호. 정의 선언. -/
def «정의».«어선재해» : LegalTerm .seafarerAccidents :=
  ⟨"어선재해", "제2조제1항제7호", "\"어선재해\"란 침몰ㆍ좌초ㆍ충돌ㆍ화재ㆍ손상 등 어선의 사고(어선의 수리 또는 정박 중에 생긴 사고를 포함한다)를 말한다."⟩

/-- 제2조제1항제8호. 정의 선언. -/
def «정의».«치유» : LegalTerm .seafarerAccidents :=
  ⟨"치유", "제2조제1항제8호", "\"치유\"란 부상 또는 질병이 완치되거나 치료의 효과를 더 이상 기대할 수 없고 그 증상이 고정된 상태에 이르게 된 것을 말한다."⟩

/-- 제2조제1항제9호. 정의 선언. -/
def «정의».«장해» : LegalTerm .seafarerAccidents :=
  ⟨"장해", "제2조제1항제9호", "\"장해\"란 부상 또는 질병이 치유되었으나 정신적 또는 육체적 훼손으로 인하여 노동능력이 손실되거나 감소된 상태를 말한다."⟩

/-- 제60조제1항. 설치 선언. -/
def «설치».«어업재해보상보험 심사위원회» : Institution .seafarerAccidents :=
  ⟨"어업재해보상보험 심사위원회", "제60조제1항", .required, "제59조에 따른 재심사청구를 심리ㆍ재결(裁決)하게 하기 위하여 해양수산부에 어업재해보상보험 심사위원회(이하 \"심사위원회\"라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제58조제1항. 심사청구 수령일부터 결정기간과 부득이한 사유에 의한 1회 연장. -/
abbrev review (days count extra : Nat) (unavoidable : Prop) : Prop :=
  days ≤ 60 + extra ∧ ((count = 0 ∧ extra = 0) ∨
    (count = 1 ∧ 0 < extra ∧ extra ≤ 20 ∧ unavoidable))

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 기준임금 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제1항. 업무에 대한 감독 중 ‘2개월 이내’. -/
abbrev bound10p1 (months : Nat) : Prop :=
  months ≤ 2

/-- 제16조제3항. 보험가입자 중 ‘2년 이상’. -/
abbrev bound16p3 (years : Nat) : Prop :=
  years ≥ 2

/-- 제18조. 보험관계의 성립일 중 각 호의 결합(어느 하나). -/
abbrev anyItem18 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조. 보험관계의 소멸일 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제1항. 보험관계의 신고 및 변경신고 중 ‘14일 이내’. -/
abbrev bound20p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제20조제2항. 보험관계의 신고 및 변경신고 중 ‘14일 이내’. -/
abbrev bound20p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제21조제3항. 보험급여의 종류 등 중 ‘14일 이내’. -/
abbrev bound21p3 (days : Nat) : Prop :=
  days ≤ 14

/-- 제23조제1항. 승무 중 직무 외의 원인에 의한 요양급여의 지급 등 중 ‘3개월 이내’. -/
abbrev bound23p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제23조제2항. 승무 중 직무 외의 원인에 의한 요양급여의 지급 등 중 ‘3개월 이내’. -/
abbrev bound23p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제23조의4제1항. 전원 요양 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s4p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조의5. 추가 부상ㆍ질병에 따른 요양급여의 신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제1항. 부상 및 질병급여 중 ‘4개월 이내’. -/
abbrev bound24p1 (months : Nat) : Prop :=
  months ≤ 4

/-- 제24조제2항. 부상 및 질병급여 중 ‘3개월 이내’. -/
abbrev bound24p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제32조제1항. 부당이득의 징수 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조. 보험료율의 결정 중 ‘3년 미만’. -/
abbrev bound39 (years : Nat) : Prop :=
  years < 3

/-- 제39조. 보험료율의 결정 중 ‘매년’의 주기. -/
abbrev annual39 (years : Nat) : Prop :=
  years = 1

/-- 제41조제1항. 보험료의 신고ㆍ납부 중 ‘70일 이내’. -/
abbrev bound41p1 (days : Nat) : Prop :=
  days ≤ 70

/-- 제41조의3. 보험료 등의 일부면제 중 ‘1년 이상’. -/
abbrev bound41s3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제44조. 보험가입자로부터의 보험급여액 징수 중 각 호의 결합(어느 하나). -/
abbrev anyItem44 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제45조제3항. 징수금의 통지 및 독촉 중 ‘20일 이상’. -/
abbrev bound45p3 (days : Nat) : Prop :=
  days ≥ 20

/-- 제46조의3제2항. 상속으로 인한 납부의무의 승계 중 ‘2명 이상’. -/
abbrev bound46s3p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제47조제1항. 징수금의 결손처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조제2항. 보험대상의 범위 및 보험기간 중 ‘1년 이내’. -/
abbrev bound50p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제51조제2항. 어선보험급여 중 ‘14일 이내’. -/
abbrev bound51p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제53조제2항. 어선보험료 및 보험료율의 결정 중 ‘매년’의 주기. -/
abbrev annual53p2 (years : Nat) : Prop :=
  years = 1

/-- 제57조제1항. 심사청구의 제기 중 ‘5일 이내’. -/
abbrev bound57p1 (days : Nat) : Prop :=
  days ≤ 5

/-- 제57조제2항. 심사청구의 제기 중 ‘90일 이내’. -/
abbrev bound57p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제58조제1항. 심사청구에 대한 심리ㆍ결정 중 ‘60일 이내’. -/
abbrev bound58p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제59조제3항. 재심사청구의 제기 중 ‘10일 이내’. -/
abbrev bound59p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제59조제4항. 재심사청구의 제기 중 ‘90일 이내’. -/
abbrev bound59p4 (days : Nat) : Prop :=
  days ≤ 90

/-- 제60조제2항. 어업재해보상보험 심사위원회 중 ‘15명 이내’. -/
abbrev bound60p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제60조제3항. 어업재해보상보험 심사위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제60조제3항. 어업재해보상보험 심사위원회 중 ‘3명 이상’. -/
abbrev bound60p3 (people : Nat) : Prop :=
  people ≥ 3

/-- 제60조제3항제2호. 어업재해보상보험 심사위원회 중 ‘10년 이상’. -/
abbrev bound60p3i2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제60조제3항제4호. 어업재해보상보험 심사위원회 중 ‘15년 이상’. -/
abbrev bound60p3i4 (years : Nat) : Prop :=
  years ≥ 15

/-- 제60조제4항. 어업재해보상보험 심사위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제69조의3제1항. 보험급여의 일시중지 중 각 호의 결합(어느 하나). -/
abbrev anyItem69s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제71조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount71p1 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제71조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem71p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제71조제2항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount71p2 (won : Nat) : Prop :=
  won ≤ 500000

end KoreanLaw.SeafarerAccidents
