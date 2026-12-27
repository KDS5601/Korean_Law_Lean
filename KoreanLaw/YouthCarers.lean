import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 가족돌봄 등 위기아동ㆍ청년 지원에 관한 법률 -/

namespace KoreanLaw.YouthCarers

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«위기아동ㆍ청년» : LegalTerm .youthCarers :=
  ⟨"위기아동ㆍ청년", "제2조제1호", "\"위기아동ㆍ청년\"이란 34세 이하의 사람으로서 다음 각 목의 어느 하나에 해당하는 사람을 말한다. 다만, 가목의 가족돌봄 아동ㆍ청년의 연령에 대하여는 「병역법」에 따른 병역의무를 이행하고 있거나 이행한 경우 그 병역의무를 이행한 기간을 가산한다.\n가. 가족돌봄 아동ㆍ청년: 돌봄이 필요한 가족에게 간호ㆍ간병 및 일상생활 관리 또는 그 밖의 도움을 제공하고 있는 사람\n나. 고립ㆍ은둔 아동ㆍ청년: 타인과의 교류가 거의 없거나 상당한 기간 이상 제한된 거주공간에서만 생활하여 일상생활이 현저히 곤란한 사람\n다. 그 밖에 대통령령으로 정하는 위기상황에 놓인 사람"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«사회보장급여» : LegalTerm .youthCarers :=
  ⟨"사회보장급여", "제2조제2호", "\"사회보장급여\"란 「사회보장기본법」 제3조제1호에 따라 국가 및 지방자치단체가 제공하는 현금, 현물, 서비스 및 그 이용권을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«사례관리» : LegalTerm .youthCarers :=
  ⟨"사례관리", "제2조제3호", "\"사례관리\"란 사회보장급여와 민간 부문의 서비스를 이 법에 따른 지원체계를 통하여 대상자별 맞춤형으로 연계ㆍ제공하는 지원을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«도움필요 아동ㆍ청년» : LegalTerm .youthCarers :=
  ⟨"도움필요 아동ㆍ청년", "제2조제4호", "\"도움필요 아동ㆍ청년\"이란 위기아동ㆍ청년 중에서 사례관리를 희망하는 사람을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«지원대상자» : LegalTerm .youthCarers :=
  ⟨"지원대상자", "제2조제5호", "\"지원대상자\"란 도움필요 아동ㆍ청년 중에서 제13조에 따라 사례관리 대상자로 선정된 사람을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«전담조직» : LegalTerm .youthCarers :=
  ⟨"전담조직", "제2조제6호", "\"전담조직\"이란 위기아동ㆍ청년 전담 지원 업무를 수행하기 위하여 제22조에 따라 국가와 지방자치단체로부터 지정ㆍ위탁을 받은 기관ㆍ단체 또는 법인을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1호. ‘위기아동ㆍ청년’의 정의 중 ‘34세 이하’. -/
abbrev bound2i1 (age : Nat) : Prop :=
  age ≤ 34

/-- 제6조제1항. 위기아동ㆍ청년 지원 기본계획의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제1항. 연도별 시행계획의 수립ㆍ시행 등 중 ‘매년’의 주기. -/
abbrev annual7p1 (years : Nat) : Prop :=
  years = 1

/-- 제7조제2항. 연도별 시행계획의 수립ㆍ시행 등 중 ‘매년’의 주기. -/
abbrev annual7p2 (years : Nat) : Prop :=
  years = 1

/-- 제8조제1항. 실태조사 중 ‘3년마다’. -/
abbrev cycle8p1 (years : Nat) : Prop :=
  years = 3

/-- 제9조. 계획수립 및 실태조사 협조 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제1항. 도움필요 아동ㆍ청년의 발굴 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제2항. 상담 중 각 호의 결합(모두). -/
abbrev allItems12p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제24조제1항. 위기아동ㆍ청년 데이터 제공ㆍ활용 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제24조제1항제2호. 위기아동ㆍ청년 데이터 제공ㆍ활용 등 중 ‘19세 이상 34세 이하’. -/
abbrev bound24p1i2 (age : Nat) : Prop :=
  age ≥ 19 ∧ age ≤ 34

/-- 제24조제3항. 위기아동ㆍ청년 데이터 제공ㆍ활용 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제2항. 인증의 유효기간ㆍ취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조. 벌칙 중 ‘5년 이하’. -/
abbrev bound31 (years : Nat) : Prop :=
  years ≤ 5

/-- 제31조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount31 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제32조. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem32 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount32 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.YouthCarers
