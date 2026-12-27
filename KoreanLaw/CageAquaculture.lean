import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 내수면 가두리양식어업 면허기간 연장불허에 따른 손실보상에 관한 특별법 -/

namespace KoreanLaw.CageAquaculture

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«내수면» : LegalTerm .cageAquaculture :=
  ⟨"내수면", "제2조제1호", "“내수면”이란 「내수면어업법」 제2조제1호에 따른 내수면을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«가두리양식어업» : LegalTerm .cageAquaculture :=
  ⟨"가두리양식어업", "제2조제2호", "“가두리양식어업”이란 일정한 수면을 구획하고 뜸ㆍ그물 등을 이용한 구조물을 설치하여 그 안에 수산동식물을 가두어 양식하는 어업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«수면관리자» : LegalTerm .cageAquaculture :=
  ⟨"수면관리자", "제2조제3호", "“수면관리자”란 「내수면어업법」 제2조제4호에 따른 수면관리자를 말한다."⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«손실보상대책위원회» : Institution .cageAquaculture :=
  ⟨"손실보상대책위원회", "제5조제1항", .required, "면허연장불허에 따른 손실보상을 위한 다음 각 호의 사항을 심의하기 위하여 해양수산부장관 소속으로 손실보상대책위원회(이하 “대책위원회”라 한다)를 둔다.\n1. 면허연장불허로 인하여 손실을 입은 양식어업인(이하 “피해어업인”이라 한다)에 해당하는지의 여부\n2. 면허연장불허에 따른 손실보상 여부 및 보상금 지급 결정\n3. 제10조에 따른 이의신청\n4. 그 밖에 위원장이 피해어업인의 손실보상을 위하여 필요하다고 인정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제2항. 손실보상대책위원회. 위원장 포함 구성 인원에 한정한다. -/
abbrev board (members chairs : Nat) : Prop :=
  chairs = 1 ∧ chairs ≤ members ∧ members ≤ 15

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 손실보상대책위원회 중 ‘15명 이내’. -/
abbrev bound5p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제5조제3항. 손실보상대책위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조제5항. 손실보상대책위원회 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조제1항. 보상금 지급신청 중 ‘90일 이상’. -/
abbrev bound9p1 (days : Nat) : Prop :=
  days ≥ 90

/-- 제9조제3항. 보상금 지급신청 중 ‘90일 이내’. -/
abbrev bound9p3 (days : Nat) : Prop :=
  days ≤ 90

/-- 제9조제4항. 보상금 지급신청 중 ‘30일 이내’. -/
abbrev bound9p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제10조제1항. 이의신청 특례 중 ‘30일 이내’. -/
abbrev bound10p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제10조제2항. 이의신청 특례 중 ‘30일 이내’. -/
abbrev bound10p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제12조제1항. 보상금의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound15p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제15조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount15p1 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.CageAquaculture
