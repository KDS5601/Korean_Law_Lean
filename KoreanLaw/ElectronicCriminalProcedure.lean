import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 형사사법절차에서의 전자문서 이용 등에 관한 법률 -/

namespace KoreanLaw.ElectronicCriminalProcedure

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«전자문서» : LegalTerm .electronicCriminalProcedure :=
  ⟨"전자문서", "제2조제1호", "\"전자문서\"란 「전자문서 및 전자거래 기본법」 제2조제1호에 따른 전자문서를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«전자화문서» : LegalTerm .electronicCriminalProcedure :=
  ⟨"전자화문서", "제2조제2호", "\"전자화문서\"란 종이문서나 그 밖에 전자적인 형태로 작성되지 아니한 서류 또는 도면ㆍ사진ㆍ음성ㆍ영상자료 등(이하 \"전자화대상문서\"라 한다)을 전자적인 형태로 변환하여 전산정보처리시스템에 등재한 전자문서를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«형사사법업무» : LegalTerm .electronicCriminalProcedure :=
  ⟨"형사사법업무", "제2조제3호", "\"형사사법업무\"란 「형사사법절차 전자화 촉진법」 제2조제1호에 따른 형사사법업무를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«형사사법업무 처리기관» : LegalTerm .electronicCriminalProcedure :=
  ⟨"형사사법업무 처리기관", "제2조제4호", "\"형사사법업무 처리기관\"이란 「형사사법절차 전자화 촉진법」 제2조제2호에 따른 형사사법업무 처리기관을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«전산정보처리시스템» : LegalTerm .electronicCriminalProcedure :=
  ⟨"전산정보처리시스템", "제2조제5호", "\"전산정보처리시스템\"이란 「형사사법절차 전자화 촉진법」 제2조제4호에 따른 형사사법정보시스템으로서 이 법 제3조 각 호의 어느 하나에 해당하는 법률에 따른 형사사법절차에 필요한 전자문서를 작성, 제출, 송신ㆍ수신하거나 관리하는 데 이용되는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«전자서명» : LegalTerm .electronicCriminalProcedure :=
  ⟨"전자서명", "제2조제6호", "\"전자서명\"이란 「전자서명법」 제2조제2호에 따른 전자서명을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«행정전자서명» : LegalTerm .electronicCriminalProcedure :=
  ⟨"행정전자서명", "제2조제7호", "\"행정전자서명\"이란 「전자정부법」 제2조제9호에 따른 행정전자서명을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«사법전자서명» : LegalTerm .electronicCriminalProcedure :=
  ⟨"사법전자서명", "제2조제8호", "\"사법전자서명\"이란 행정전자서명으로서 법관 또는 법원서기관ㆍ법원사무관ㆍ법원주사ㆍ법원주사보(이하 \"법원사무관등\"이라 한다)가 형사사법절차에서 사용하는 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제3항. 사용자등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제14조제1항. 전자적 송달 또는 통지 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제1항. 전자문서를 출력한 서면에 의한 송달 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조. 벌칙 중 ‘1년 이하’. -/
abbrev bound22 (years : Nat) : Prop :=
  years ≤ 1

/-- 제22조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount22 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.ElectronicCriminalProcedure
