import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 한국전문대학교육협의회법 -/

namespace KoreanLaw.CollegeCouncil

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항. 설치 선언. -/
def «설치».«한국전문대학교육협의회» : Institution .collegeCouncil :=
  ⟨"한국전문대학교육협의회", "제2조제1항", .required, "전문대학의 장은 제1조의 목적을 달성하기 위하여 한국전문대학교육협의회(이하 “협의회”라 한다)를 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제3항. 임원 임기와 보궐임원의 잔여 임기. 월 단위인 경우. -/
abbrev tenure (replacement : Prop) (months remaining : Nat) : Prop :=
  (¬replacement → months = 24) ∧ (replacement → months = remaining)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조. 정관 중 각 호의 결합(모두). -/
abbrev allItems4 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제6조제1항. 임원 중 ‘10명 이내’. -/
abbrev bound6p1 (people : Nat) : Prop :=
  people ≤ 10

/-- 제6조제1항. 임원 중 ‘25명 이상 30명 이하’. -/
abbrev bound6p1n2 (people : Nat) : Prop :=
  people ≥ 25 ∧ people ≤ 30

/-- 제15조. 결산보고 중 ‘2개월 이내’. -/
abbrev bound15 (months : Nat) : Prop :=
  months ≤ 2

/-- 제21조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.CollegeCouncil
