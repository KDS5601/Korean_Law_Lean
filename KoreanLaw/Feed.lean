import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 사료관리법 -/

namespace KoreanLaw.Feed

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«사료» : LegalTerm .feed :=
  ⟨"사료", "제2조제1호", "“사료”란 「축산법」에 따른 가축이나 그 밖에 농림축산식품부장관이 정하여 고시하는 동물ㆍ어류 등(이하 “동물등”이라 한다)에 영양이 되거나 그 건강유지 또는 성장에 필요한 것으로서 단미사료(單味飼料)ㆍ배합사료(配合飼料) 및 보조사료(補助飼料)를 말한다. 다만, 동물용의약으로서 섭취하는 것을 제외한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«단미사료» : LegalTerm .feed :=
  ⟨"단미사료", "제2조제2호", "“단미사료”란 식물성ㆍ동물성 또는 광물성 물질로서 사료로 직접 사용되거나 배합사료의 원료로 사용되는 것으로서 농림축산식품부장관이 정하여 고시하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«배합사료» : LegalTerm .feed :=
  ⟨"배합사료", "제2조제3호", "“배합사료”란 단미사료ㆍ보조사료 등을 적정한 비율로 배합 또는 가공한 것으로서 용도에 따라 농림축산식품부장관이 정하여 고시하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«보조사료» : LegalTerm .feed :=
  ⟨"보조사료", "제2조제4호", "“보조사료”란 사료의 품질저하 방지 또는 사료의 효용을 높이기 위하여 사료에 첨가하는 것으로서 농림축산식품부장관이 정하여 고시하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«제조업» : LegalTerm .feed :=
  ⟨"제조업", "제2조제5호", "“제조업”이란 사료를 제조(혼합ㆍ배합ㆍ화합 또는 가공하는 경우를 포함한다. 이하 같다)하여 판매 또는 공급하는 업을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«수입업» : LegalTerm .feed :=
  ⟨"수입업", "제2조제6호", "“수입업”이란 사료를 수입하여 판매(단순히 재포장하는 경우를 포함한다. 이하 같다)하는 업을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«제조업자» : LegalTerm .feed :=
  ⟨"제조업자", "제2조제7호", "“제조업자”란 제조업을 영위하는 자를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«수입업자» : LegalTerm .feed :=
  ⟨"수입업자", "제2조제8호", "“수입업자”란 수입업을 영위하는 자를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«판매업자» : LegalTerm .feed :=
  ⟨"판매업자", "제2조제9호", "“판매업자”란 제조업자 및 수입업자 외의 자로서 사료의 판매를 업으로 하는 자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제10조제4항. 사료안전관리인. 해당 요청을 받은 자의 이행 의무와 정당한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

/-- 제32조. 이 조항이 열거한 대상자를 형법 제129조부터 제132조까지 적용할 때의 공무원 의제에 한정한다. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조제4항. 제조업의 등록 등 중 ‘10일 이내’. -/
abbrev bound8p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제8조의2. 제조업 등록의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제9조제3항. 제조업의 승계 중 ‘30일 이내’. -/
abbrev bound9p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제12조제3항. 사료의 성분등록 및 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제3항제2호. 사료의 성분등록 및 취소 중 ‘1년 이상’. -/
abbrev bound12p3i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제14조제1항. 제조ㆍ수입ㆍ판매 또는 사용 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제16조제7항. 위해요소중점관리기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p7 (item1 item2 item3 item3s2 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5

/-- 제16조제7항제4호. 위해요소중점관리기준 중 ‘2개월 이상’. -/
abbrev bound16p7i4 (months : Nat) : Prop :=
  months ≥ 2

/-- 제20조의3제1항. 사료시험검사기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조의3제1항. 사료시험검사기관의 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound20s3p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제22조제3항. 사료검정기관 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제22조제3항. 사료검정기관 지정 등 중 ‘6개월 이내’. -/
abbrev bound22p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제24조. 폐기 등의 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조제1항. 제조업의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 item4 item4s2 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 item19 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18 ∨ item19

/-- 제25조제1항. 제조업의 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound25p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제26조제1항. 과징금처분 중 ‘3회 이상’. -/
abbrev bound26p1 (times : Nat) : Prop :=
  times ≥ 3

/-- 제26조제1항. 과징금처분 중 ‘1억원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제27조의2제2항. 사료관리정보시스템의 구축ㆍ운영 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation27s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제28조제1항. 수수료 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제28조제2항. 수수료 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem33 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조. 벌칙 중 ‘3년 이하’. -/
abbrev bound33 (years : Nat) : Prop :=
  years ≤ 3

/-- 제33조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount33 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제34조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem34 (item1 item2 item3 item4 item5 item6 item7 item8 item8s2 item9 item10 item11 item12 item13 item14 item15 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item8s2 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15

/-- 제34조. 벌칙 중 ‘1년 이하’. -/
abbrev bound34 (years : Nat) : Prop :=
  years ≤ 1

/-- 제34조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount34 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제36조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제36조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount36p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.Feed
