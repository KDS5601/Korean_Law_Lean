import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 기능성 양잠산업 육성 및 지원에 관한 법률 -/

namespace KoreanLaw.Sericulture

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«기능성 양잠산업» : LegalTerm .sericulture :=
  ⟨"기능성 양잠산업", "제2조제1호", "“기능성 양잠산업”이란 다음 각 목의 산업을 말한다.\n가. 인체에 유용한 효과를 주는 식품ㆍ소재 등에 사용하기 위하여 누에, 뽕나무, 누에고치, 오디, 뽕잎, 그 밖에 대통령령으로 정하는 산물 또는 그 각각의 부산물을 생산(가공을 포함한다. 이하 이 조에서 같다)하는 산업\n나. 누에, 뽕나무, 누에고치, 오디, 뽕잎, 그 밖에 대통령령으로 정하는 산물 또는 그 각각의 부산물로부터 인체에 유용한 효과를 주는 식품ㆍ소재 등을 생산하는 산업\n다. 가목에 따른 산물 또는 그 각각의 부산물이나 나목에 따른 식품ㆍ소재 등(이하 “양잠산물등”이라 한다)의 도매ㆍ소매 및 이를 경영하기 위한 보관ㆍ배송ㆍ포장과 이와 관련된 정보ㆍ용역의 제공 등을 목적으로 하는 산업\n라. 그 밖에 양잠산물등과 관련하여 대통령령으로 정하는 산업"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«기능성 양잠농가» : LegalTerm .sericulture :=
  ⟨"기능성 양잠농가", "제2조제2호", "“기능성 양잠농가”란 기능성 양잠산업을 하는 농가를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제3항. 실태조사 등. 해당 자료요청을 받은 자의 이행 의무와 특별한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

/-- 제12조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
농림축산식품부장관이 제11조에 따라 위탁한 업무에 종사하는 기관 또는 단체의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조. 다른 법률과의 관계 중 다른 법률의 특별 규정이 없는 경우. -/
abbrev application4 (withinScope specialRule applies : Prop) : Prop :=
  withinScope ∧ ¬specialRule → applies

/-- 제5조제4항. 종합계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual5p4 (years : Nat) : Prop :=
  years = 1

/-- 제5조제6항. 종합계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual5p6 (years : Nat) : Prop :=
  years = 1

/-- 제5조제7항. 종합계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual5p7 (years : Nat) : Prop :=
  years = 1

/-- 제5조제8항. 종합계획의 수립 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p8 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제3항. 실태조사 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조의4제1항. 양잠인의 날 중 ‘매년’의 주기. -/
abbrev annual9s4p1 (years : Nat) : Prop :=
  years = 1

end KoreanLaw.Sericulture
