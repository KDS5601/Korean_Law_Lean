import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 학점인정 등에 관한 법률 -/

namespace KoreanLaw.AcademicCredits

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«평가인정» : LegalTerm .academicCredits :=
  ⟨"평가인정", "제2조제1호", "“평가인정”이란 교육부장관이 제3조제1항에 따른 학습과정에 대하여 같은 조 제5항의 기준을 갖추었는지를 평가하여 학점인정 학습과정으로 인정하는 행위를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«학위» : LegalTerm .academicCredits :=
  ⟨"학위", "제2조제2호", "“학위”란 「고등교육법」 제35조제1항에 따른 학사학위나 같은 법 제50조제1항에 따른 전문학사학위와 같은 수준의 효력을 가지는 학위를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«대학» : LegalTerm .academicCredits :=
  ⟨"대학", "제2조제3호", "“대학”이란 「고등교육법」 제2조제1호부터 제6호까지의 규정에 따른 다음 각 목의 대학을 말한다.\n가. 대학\n나. 산업대학\n다. 교육대학\n라. 전문대학\n마. 방송대학ㆍ통신대학ㆍ방송통신대학 및 사이버대학\n바. 기술대학"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제2항. 제2호부터 제4호의 평가인정 취소 전 시정명령 및 시정 불가능이 명백한 경우. -/
abbrev priorCorrection (item : Nat) (revoking clearlyImpossible ordered reasonableTime : Prop) :
    Prop :=
  2 ≤ item ∧ item ≤ 4 ∧ revoking ∧ ¬clearlyImpossible → ordered ∧ reasonableTime

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 평가인정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제5조제3항. 평가인정의 취소 등 중 ‘3년 이내’. -/
abbrev bound5p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제6조의2제1항. 교육훈련기관의 공시대상정보 등 중 ‘1회 이상’. -/
abbrev bound6s2p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제6조의2제1항. 교육훈련기관의 공시대상정보 등 중 ‘매년’의 주기. -/
abbrev annual6s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조의2제2항. 교육훈련기관의 공시대상정보 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제2항. 학점인정 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제9조제2항. 학위수여 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조의3제1항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s3p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제13조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount13p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.AcademicCredits
