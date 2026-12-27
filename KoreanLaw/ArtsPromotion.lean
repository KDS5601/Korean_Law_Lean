import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 문화예술진흥법 -/

namespace KoreanLaw.ArtsPromotion

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«문화예술» : LegalTerm .artsPromotion :=
  ⟨"문화예술", "제2조제1항제1호", "\"문화예술\"이란 문학, 미술(응용미술을 포함한다), 음악, 무용, 연극, 영화, 연예(演藝), 국악, 사진, 건축, 어문(語文), 출판, 만화, 게임, 애니메이션 및 뮤지컬 등 지적, 정신적, 심미적 감상과 의미의 소통을 목적으로 개인이나 집단이 자신 또는 타인의 인상(印象), 견문, 경험 등을 바탕으로 수행한 창의적 표현활동과 그 결과물을 말한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«문화산업» : LegalTerm .artsPromotion :=
  ⟨"문화산업", "제2조제1항제2호", "\"문화산업\"이란 문화예술의 창작물 또는 문화예술 용품을 산업 수단에 의하여 기획ㆍ제작ㆍ공연ㆍ전시ㆍ판매하는 것을 업(業)으로 하는 것을 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«문화시설» : LegalTerm .artsPromotion :=
  ⟨"문화시설", "제2조제1항제3호", "\"문화시설\"이란 문화예술 활동에 지속적으로 이용되는 다음 각 목의 시설을 말한다.\n가. 「공연법」 제2조제4호에 따른 공연장 등 공연시설\n나. 「박물관 및 미술관 진흥법」 제2조제1호 및 제2호에 따른 박물관 및 미술관 등 전시시설\n다. 「도서관법」 제3조제1호에 따른 도서관 등 도서시설\n라. 「문학진흥법」 제2조제5호에 따른 문학관\n마. 문화예술회관 등 공연시설과 다른 문화시설이 복합된 종합시설\n바. 예술인이 창작활동을 영위하기 위한 창작공간으로서 다중이용에 제공되는 시설 또는 예술인의 창작물을 공연ㆍ전시 등을 하기 위하여 조성된 시설\n사. 그 밖에 대통령령으로 정하는 시설"⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«문화이용권» : LegalTerm .artsPromotion :=
  ⟨"문화이용권", "제2조제1항제4호", "\"문화이용권\"이란 문화소외계층이 공연ㆍ전시ㆍ영화ㆍ도서ㆍ음반 등 문화예술 프로그램을 관람 또는 이용하거나 여행 및 체육 활동을 영위할 수 있도록 금액이나 수량이 기재(전자적 또는 자기적 방법에 의한 기록을 포함한다. 이하 같다)된 증표를 말한다."⟩

/-- 제20조제1항. 설치 선언. -/
def «설치».«한국문화예술위원회» : Institution .artsPromotion :=
  ⟨"한국문화예술위원회", "제20조제1항", .required, "문화예술 진흥을 위한 사업과 활동을 지원하기 위하여 한국문화예술위원회(이하 \"위원회\"라 한다)를 둔다."⟩

/-- 제38조제1항. 설치 선언. -/
def «설치».«한국문화예술회관연합회» : Institution .artsPromotion :=
  ⟨"한국문화예술회관연합회", "제38조제1항", .optional, "문화예술회관은 문화예술회관 상호간의 협력증진과 문화예술 진흥을 도모하기 위하여 문화체육관광부장관의 인가를 받아 한국문화예술회관연합회(이하 \"연합회\"라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조의2제3항. 문화시설에 관한 실태조사 및 통계작성 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제2항. 전문예술법인ㆍ단체의 지정ㆍ육성 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제7조제4항. 전문예술법인ㆍ단체의 지정ㆍ육성 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제7항. 전문예술법인ㆍ단체의 지정ㆍ육성 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p7 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조제3항. 건축물에 대한 미술작품의 설치 등 중 ‘100분의 1 이하’. -/
abbrev ratio9p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 1 * base

/-- 제11조제2항. 장려금 지급 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems22p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제23조제1항. 위원회의 구성 중 ‘15명 이내’. -/
abbrev bound23p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제27조. 위원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제29조제3항. 위원의 직무상 독립 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제1항. 위원회의 회의 등 중 ‘3분의 1 이상’. -/
abbrev ratio31p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제32조제2항. 소위원회 중 ‘1명 이상’. -/
abbrev bound32p2 (people : Nat) : Prop :=
  people ≥ 1

end KoreanLaw.ArtsPromotion
