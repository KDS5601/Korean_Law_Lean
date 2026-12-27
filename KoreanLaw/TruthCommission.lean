import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 진실ㆍ화해를 위한 과거사정리 기본법 -/

namespace KoreanLaw.TruthCommission

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제4조제1항. 설치 선언. -/
def «설치».«진실ㆍ화해를위한과거사정리위원회» : Institution .truthCommission :=
  ⟨"진실ㆍ화해를위한과거사정리위원회", "제4조제1항", .required, "이 법에서 정하는 업무를 수행하기 위하여 진실ㆍ화해를위한과거사정리위원회(이하 \"위원회\"라 한다)를 둔다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«소위원회» : Institution .truthCommission :=
  ⟨"소위원회", "제7조제1항", .optional, "위원회는 진실규명 등 그 밖의 위원회 업무의 일부를 수행하게 하기 위하여 소위원회를 둘 수 있다."⟩

/-- 제20조제1항. 설치 선언. -/
def «설치».«징계위원회» : Institution .truthCommission :=
  ⟨"징계위원회", "제20조제1항", .required, "위원회 직원의 징계처분을 의결하기 위하여 위원회에 징계위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 피해자 등의 권리 등. -/
abbrev submissions (victim bereavedFamily inquiryUnderArticle2 rightToSubmitViews : Prop) : Prop :=
  (victim ∨ bereavedFamily) ∧ inquiryUnderArticle2 → rightToSubmitViews

/-- 제5조제2항. 위원회의 구성 중 각 호의 결합(어느 하나). -/
abbrev items5p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제6조제2항. 위원장 및 위원의 임기 중 수치 기준 ‘30일 이내’. -/
abbrev bound6p2 (days : Nat) : Prop := days ≤ 30

/-- 제9조제2항. 위원의 직무상 독립과 신분보장 중 각 호의 결합(어느 하나). -/
abbrev items9p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제1항. 위원의 결격사유 등 중 각 호의 결합(어느 하나). -/
abbrev items10p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제11조제1항. 위원의 겸직금지 등 중 각 호의 결합(어느 하나). -/
abbrev items11p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제1항. 위원의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev items12p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제22조제2항. 진실규명 신청 중 수치 기준 ‘2년 이내’. -/
abbrev bound22p2 (years : Nat) : Prop := years ≤ 2

/-- 제24조제1항. 각하결정 중 각 호의 결합(어느 하나). -/
abbrev items24p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제1항. 진실규명 조사방법 중 각 호의 결합(어느 하나). -/
abbrev items26p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제26조제9항. 진실규명 조사방법 중 수치 기준 ‘5일 이내’. -/
abbrev bound26p9 (days : Nat) : Prop := days ≤ 5

/-- 제28조제1항. 동행명령 등 중 수치 기준 ‘3회 이상’. -/
abbrev bound28p1 (times : Nat) : Prop := 3 ≤ times

/-- 제35조제2항. 조사기간 중 수치 기준 ‘1년 이내’. -/
abbrev bound35p2 (years : Nat) : Prop := years ≤ 1

/-- 제38조제4항. 결정통지 및 이의신청 중 수치 기준 ‘60일 이내’. -/
abbrev bound38p4 (days : Nat) : Prop := days ≤ 60

/-- 제38조제5항. 결정통지 및 이의신청 중 수치 기준 ‘60일 이내’. -/
abbrev bound38p5 (days : Nat) : Prop := days ≤ 60

/-- 제43조제2항. 보고 및 의견진술 기회의 부여 중 수치 기준 ‘6개월 이내’. -/
abbrev bound43p2 (months : Nat) : Prop := months ≤ 6

/-- 제43조제4항. 보고 및 의견진술 기회의 부여 중 각 호의 결합(모두). -/
abbrev items43p4 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제44조제3항. 국가기관의 권고사항 이행노력 의무 등 중 수치 기준 ‘3개월 이내’. -/
abbrev bound44p3 (months : Nat) : Prop := months ≤ 3

/-- 제63조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev items63p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제63조제1항. 벌칙 중 수치 기준 ‘5년 이하’. -/
abbrev bound63p1_1 (years : Nat) : Prop := years ≤ 5

/-- 제63조제1항. 벌칙 중 수치 기준 ‘5천만원 이하’. -/
abbrev bound63p1_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 5

/-- 제63조제2항. 벌칙 중 수치 기준 ‘3년 이하’. -/
abbrev bound63p2_1 (years : Nat) : Prop := years ≤ 3

/-- 제63조제2항. 벌칙 중 수치 기준 ‘3천만원 이하’. -/
abbrev bound63p2_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 3

/-- 제63조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev items63p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제63조제3항. 벌칙 중 수치 기준 ‘2년 이하’. -/
abbrev bound63p3_1 (years : Nat) : Prop := years ≤ 2

/-- 제63조제3항. 벌칙 중 수치 기준 ‘2천만원 이하’. -/
abbrev bound63p3_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 2

/-- 제63조제4항. 벌칙 중 수치 기준 ‘1년 이하’. -/
abbrev bound63p4_1 (years : Nat) : Prop := years ≤ 1

/-- 제63조제4항. 벌칙 중 수치 기준 ‘1천만원 이하’. -/
abbrev bound63p4_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 1

/-- 제66조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev items66p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제66조제1항. 과태료 중 수치 기준 ‘3천만원 이하’. -/
abbrev bound66p1 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 3

/-- 제66조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev items66p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제66조제2항. 과태료 중 수치 기준 ‘1천만원 이하’. -/
abbrev bound66p2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 1

end KoreanLaw.TruthCommission
