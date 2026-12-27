import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 군법무관 임용 등에 관한 법률 -/

namespace KoreanLaw.MilitaryLawyers

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«군법무관» : LegalTerm .militaryLawyers :=
  ⟨"군법무관", "제2조", "이 법에서 \"군법무관\"이란 육군ㆍ해군ㆍ공군의 법무과(法務科) 장교를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제2조. 육군·해군·공군 소속 및 법무과 장교라는 군법무관의 정의. -/
abbrev militaryLawyer (legalCorpsOfficer army navy airForce : Prop) : Prop :=
  legalCorpsOfficer ∧ (army ∨ navy ∨ airForce)

/-- 제5조제2항. 군법무관 시보 임명의 임용시험 합격 요건. -/
abbrev probationaryAppointment (appointed passedExam : Prop) : Prop :=
  appointed → passedExam

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 임용 자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제4조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.MilitaryLawyers
