import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 성폭력범죄자의 성충동 약물치료에 관한 법률 -/

namespace KoreanLaw.MedicalTreatmentForOffenders

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«성도착증 환자» : LegalTerm .medicalTreatmentForOffenders :=
  ⟨"성도착증 환자", "제2조제1호", "\"성도착증 환자\"란 「치료감호 등에 관한 법률」 제2조제1항제3호에 해당하는 사람 및 정신건강의학과 전문의의 감정에 의하여 성적 이상 습벽으로 인하여 자신의 행위를 스스로 통제할 수 없다고 판명된 사람을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«성폭력범죄» : LegalTerm .medicalTreatmentForOffenders :=
  ⟨"성폭력범죄", "제2조제2호", "\"성폭력범죄\"란 다음 각 목의 범죄를 말한다.\n가. 「아동ㆍ청소년의 성보호에 관한 법률」 제7조(아동ㆍ청소년에 대한 강간ㆍ강제추행 등)부터 제10조(강간 등 살인ㆍ치사)까지의 죄\n나. 「성폭력범죄의 처벌 등에 관한 특례법」 제3조(특수강도강간 등)부터 제13조(통신매체를 이용한 음란행위)까지의 죄 및 제15조(미수범)의 죄(제3조부터 제9조까지의 미수범만을 말한다)\n다. 「형법」 제297조(강간)ㆍ제297조의2(유사강간)ㆍ제298조(강제추행)ㆍ제299조(준강간, 준강제추행)ㆍ제300조(미수범)ㆍ제301조(강간등 상해ㆍ치상)ㆍ제301조의2(강간등 살인ㆍ치사)ㆍ제302조(미성년자등에 대한 간음)ㆍ제303조(업무상위력등에 의한 간음)ㆍ제305조(미성년자에 대한 간음, 추행)ㆍ제339조(강도강간), 제340조(해상강도)제3항(사람을 강간한 죄만을 말한다) 및 제342조(미수범)의 죄(제339조 및 제340조제3항 중 사람을 강간한 죄의 미수범만을 말한다)\n라. 가목부터 다목까지의 죄로서 다른 법률에 따라 가중 처벌되는 죄"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«성충동 약물치료» : LegalTerm .medicalTreatmentForOffenders :=
  ⟨"성충동 약물치료", "제2조제3호", "\"성충동 약물치료\"(이하 \"약물치료\"라 한다)란 비정상적인 성적 충동이나 욕구를 억제하기 위한 조치로서 성도착증 환자에게 약물 투여 및 심리치료 등의 방법으로 도착적인 성기능을 일정기간 동안 약화 또는 정상화하는 치료를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제27조. 보호관찰관의 집행 시기. 통상 가종료·치료위탁·가출소 전 2개월과 병과 잔형이 있는 가종료자의 형 종료·면제 석방 전 2개월. -/
abbrev treatmentOrder (remainingConcurrentSentence withinOrdinaryWindow withinReleaseWindow : Prop)
    : Prop :=
  (¬remainingConcurrentSentence → withinOrdinaryWindow) ∧ (remainingConcurrentSentence →
    withinReleaseWindow)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 약물치료의 요건 중 각 호의 결합(모두). -/
abbrev allItems3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제4조제1항. 치료명령의 청구 중 ‘19세 이상’. -/
abbrev bound4p1 (age : Nat) : Prop :=
  age ≥ 19

/-- 제8조제3항. 치료명령의 판결 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조의3제1항. 치료감호심의위원회의 치료명령 집행 면제 등 중 ‘9개월 미만’. -/
abbrev bound8s3p1 (months : Nat) : Prop :=
  months < 9

/-- 제11조제1항. 치료명령 판결 등의 통지 중 ‘3일 이내’. -/
abbrev bound11p1 (days : Nat) : Prop :=
  days ≤ 3

/-- 제14조제3항. 치료명령의 집행 중 ‘2개월 이내’. -/
abbrev bound14p3 (months : Nat) : Prop :=
  months ≤ 2

/-- 제14조제4항. 치료명령의 집행 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제2항. 치료명령을 받은 사람의 의무 중 ‘10일 이내’. -/
abbrev bound15p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제15조제3항. 치료명령을 받은 사람의 의무 중 ‘7일 이상’. -/
abbrev bound15p3 (days : Nat) : Prop :=
  days ≥ 7

/-- 제16조제1항. 치료기간의 연장 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조. 치료명령 집행의 종료 중 각 호의 결합(어느 하나). -/
abbrev anyItem20 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제2항제4호. 성폭력 수형자에 대한 치료명령 청구 중 ‘2개월 이내’. -/
abbrev bound22p2i4 (months : Nat) : Prop :=
  months ≤ 2

/-- 제22조제5항. 성폭력 수형자에 대한 치료명령 청구 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제5항. 성폭력 수형자에 대한 치료명령 청구 중 ‘7일 이내’. -/
abbrev bound22p5 (days : Nat) : Prop :=
  days ≤ 7

/-- 제22조제6항. 성폭력 수형자에 대한 치료명령 청구 중 ‘3일 이내’. -/
abbrev bound22p6 (days : Nat) : Prop :=
  days ≤ 3

/-- 제25조제2항. 가종료 등과 치료명령 중 ‘6개월 이내’. -/
abbrev bound25p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제27조. 치료명령의 집행 중 ‘2개월 이내’. -/
abbrev bound27 (months : Nat) : Prop :=
  months ≤ 2

/-- 제27조. 치료명령의 집행 중 ‘2개월 이내’. -/
abbrev bound27n2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제28조. 치료명령 집행의 종료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조제1항. 벌칙 중 ‘7년 이하’. -/
abbrev bound35p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제35조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount35p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제35조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound35p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제35조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount35p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제35조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount35p3 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.MedicalTreatmentForOffenders
