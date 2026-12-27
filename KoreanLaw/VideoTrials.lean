import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 원격영상재판에 관한 특례법 -/

namespace KoreanLaw.VideoTrials

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«재판관계인» : LegalTerm .videoTrials :=
  ⟨"재판관계인", "제2조제1호", "\"재판관계인\"이란 법관, 당사자, 증인 등 법원의 재판절차에 참여하는 자를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«원격영상재판» : LegalTerm .videoTrials :=
  ⟨"원격영상재판", "제2조제2호", "\"원격영상재판\"이란 재판관계인이 교통의 불편 등으로 법정(法廷)에 직접 출석하기 어려운 경우에 동영상과 음성을 동시에 송수신(送受信)하는 장치가 갖추어진 다른 원격지(遠隔地)의 법정에 출석하여 진행하는 재판을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조. 대리인 또는 변호인이 당사자 또는 피고인과 다른 법정에 출석할 때 비공개 대화 장치 마련. -/
abbrev privateChannel (remote separateRooms equipped : Prop) : Prop :=
  remote ∧ separateRooms → equipped

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조. 원격영상재판의 장치 중 각 호의 결합(모두). -/
abbrev allItems5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

end KoreanLaw.VideoTrials
