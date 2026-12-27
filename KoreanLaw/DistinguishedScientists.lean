import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 과학기술유공자 예우 및 지원에 관한 법률 -/

namespace KoreanLaw.DistinguishedScientists

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«과학기술인» : LegalTerm .distinguishedScientists :=
  ⟨"과학기술인", "제2조제1호", "“과학기술인”이란 이학ㆍ공학 등의 분야와 이와 관련되는 학제 간 융합 분야(이하 “과학기술 분야”라 한다)에서 연구개발 및 기술혁신 활동에 종사하는 사람으로서 대통령령으로 정하는 사람을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«과학기술유공자» : LegalTerm .distinguishedScientists :=
  ⟨"과학기술유공자", "제2조제2호", "“과학기술유공자”란 과학기술인 중에서 국가 과학기술 발전에 이바지한 공적이 현저한 사람으로 제7조에 따라 지정된 사람(사망한 자를 포함한다. 이하 같다)을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«연구기관 등» : LegalTerm .distinguishedScientists :=
  ⟨"연구기관 등", "제2조제3호", "“연구기관 등”이란 과학기술 분야의 연구개발 및 기술혁신 활동을 수행하는 대학, 정부출연연구기관 및 기업부설연구소 등으로서 대통령령으로 정하는 기관을 말한다."⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«과학기술유공자심사위원회» : Institution .distinguishedScientists :=
  ⟨"과학기술유공자심사위원회", "제8조제1항", .required, "과학기술유공자 지정심사 등의 업무를 수행하기 위하여 과학기술정보통신부장관 소속으로 과학기술유공자심사위원회(이하 “위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 지원계획의 수립 등. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 지원계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 지원계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제6조제2항. 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제3항. 과학기술유공자심사위원회 중 ‘15명 이내’. -/
abbrev bound8p3 (people : Nat) : Prop :=
  people ≤ 15

/-- 제9조제1항. 과학기술유공자의 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.DistinguishedScientists
