import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 한국대학교육협의회법 -/

namespace KoreanLaw.UniversityCouncil

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항. 설치 선언. -/
def «설치».«한국대학교육협의회» : Institution .universityCouncil :=
  ⟨"한국대학교육협의회", "제2조제1항", .required, "대학(사범대학 및 교육대학을 포함하되 대학의 단과대학은 제외한다. 이하 같다)의 장은 제1조의 목적을 달성하기 위하여 한국대학교육협의회(이하 “협의회”라 한다)를 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제3항. 임원 임기와 보궐임원의 잔여 임기. 월 단위인 경우. -/
abbrev tenure (replacement : Prop) (months remaining : Nat) : Prop :=
  (¬replacement → months = 24) ∧ (replacement → months = remaining)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조. 정관 중 각 호의 결합(모두). -/
abbrev allItems4 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제6조제1항. 임원 중 ‘10명 이상 20명 이하’. -/
abbrev bound6p1 (people : Nat) : Prop :=
  people ≥ 10 ∧ people ≤ 20

/-- 제15조. 결산보고 중 ‘2개월 이내’. -/
abbrev bound15 (months : Nat) : Prop :=
  months ≤ 2

/-- 제21조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.UniversityCouncil
