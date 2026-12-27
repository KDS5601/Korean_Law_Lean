import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 6ㆍ25 전사자유해의 발굴 등에 관한 법률 -/

namespace KoreanLaw.WarRemains

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«6ㆍ25전쟁» : LegalTerm .warRemains :=
  ⟨"6ㆍ25전쟁", "제2조제1호", "“6ㆍ25전쟁”이란 「참전유공자 예우 및 단체설립에 관한 법률」 제2조제1호의 6ㆍ25전쟁을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«전사자» : LegalTerm .warRemains :=
  ⟨"전사자", "제2조제2호", "“전사자”란 다음 각 목의 어느 하나에 해당하는 자로서 6ㆍ25전쟁 중 사망하였거나 전쟁에 참전하였다가 실종된 자를 말한다.\n가. 군인\n나. 군무원\n다. 경찰공무원\n라. 6ㆍ25전쟁에 참전(병역의무 없이 참전한 소년지원병을 포함한다)한 사실이 있다고 국방부장관이 인정한 자\n마. 경찰서장 등 경찰관서장의 지휘ㆍ통제를 받아 6ㆍ25전쟁에 참전한 사실이 있다고 경찰청장이 인정한 자\n바. 정부의 승인을 받아 6ㆍ25전쟁 중 전투나 군 작전에 종군한 기자로서 그 전투 또는 군 작전에 종군하던 중 사망하였거나 실종된 자\n사. 「전시근로동원법」(1999년 2월 8일 법률 제5846호로 폐지되기 전의 것을 말한다)에 따라 동원된 자, 청년단원ㆍ향토방위대원ㆍ소방관ㆍ의용소방관ㆍ학도병, 그 밖에 애국단체원으로서 전투나 이에 준하는 행위 또는 이와 관련된 교육훈련 중 사망하였거나 실종된 자"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«전사자유해» : LegalTerm .warRemains :=
  ⟨"전사자유해", "제2조제3호", "“전사자유해”란 제2호에 따른 전사자 유골의 전부 또는 일부를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제17조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제8조제1항 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제2항. 전사자유해의 조사ㆍ발굴 등에 관한 기본계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제6조제3항. 전사자유해의 조사ㆍ발굴 등에 관한 기본계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual6p3 (years : Nat) : Prop :=
  years = 1

/-- 제6조제6항. 전사자유해의 조사ㆍ발굴 등에 관한 기본계획의 수립ㆍ시행 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제13조제1항. 손실보상 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조. 벌칙 중 ‘1년 이하’. -/
abbrev bound16 (years : Nat) : Prop :=
  years ≤ 1

/-- 제16조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount16 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.WarRemains
