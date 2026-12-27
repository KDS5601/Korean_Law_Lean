import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 대한지방행정공제회법 -/

namespace KoreanLaw.LocalOfficialsMutual

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제8조제1항. 설치 선언. -/
def «설치».«운영위원회» : Institution .localOfficialsMutual :=
  ⟨"운영위원회", "제8조제1항", .required, "공제회는 결의기관으로서 대의원회와 운영위원회를 두고, 집행기관으로서 이사장과 이사를 두며, 감사기관(監査機關)으로서 감사(監事)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제10조제5항. 이사장이 인정한 필요에 따른 임시회 소집 재량과 재적 대의원 3분의 1 이상 요구 시 의무. -/
abbrev specialMeeting (necessary mayCall convened : Prop) (delegates requests days : Nat) : Prop :=
  (necessary → mayCall) ∧ (delegates > 0 ∧ 3 * requests ≥ delegates → convened ∧ days ≤ 14)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems5p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13

/-- 제7조제2항. 회원의 자격 및 권리ㆍ의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제10조제4항. 대의원회 중 ‘매년’의 주기. -/
abbrev annual10p4 (years : Nat) : Prop :=
  years = 1

/-- 제10조제5항. 대의원회 중 ‘14일 이내’. -/
abbrev bound10p5 (days : Nat) : Prop :=
  days ≤ 14

/-- 제10조제5항. 대의원회 중 ‘3분의 1 이상’. -/
abbrev ratio10p5 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제19조제2항. 예산 및 결산 중 ‘3개월 이내’. -/
abbrev bound19p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제25조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount25p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.LocalOfficialsMutual
