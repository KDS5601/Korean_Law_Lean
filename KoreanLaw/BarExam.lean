import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 변호사시험법 -/

namespace KoreanLaw.BarExam

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제14조제1항. 설치 선언. -/
def «설치».«변호사시험 관리위원회» : Institution .barExam :=
  ⟨"변호사시험 관리위원회", "제14조제1항", .required, "시험을 실시하기 위하여 법무부에 변호사시험 관리위원회(이하 \"위원회\"라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 시험의 실시 및 공고 중 ‘1회 이상’. -/
abbrev bound4p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제4조제1항. 시험의 실시 및 공고 중 ‘매년’의 주기. -/
abbrev annual4p1 (years : Nat) : Prop :=
  years = 1

/-- 제5조제2항. 응시자격 중 ‘3개월 이내’. -/
abbrev bound5p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제6조. 응시 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem6 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제9조제4항. 시험과목 중 ‘2년 이상’. -/
abbrev bound9p4 (years : Nat) : Prop :=
  years ≥ 2

/-- 제16조제2항. 위원회의 회의 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes16p2 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제17조제1항. 부정행위자에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제1항. 부정행위자에 대한 조치 중 ‘5년 이내’. -/
abbrev bound17p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제18조제1항. 시험정보의 공개 중 ‘5년 이내’. -/
abbrev bound18p1 (years : Nat) : Prop :=
  years ≤ 5

end KoreanLaw.BarExam
