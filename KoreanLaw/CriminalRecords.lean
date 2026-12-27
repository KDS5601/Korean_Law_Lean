import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 형의 실효 등에 관한 법률 -/

namespace KoreanLaw.CriminalRecords

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«수형인» : LegalTerm .criminalRecords :=
  ⟨"수형인", "제2조제1호", "“수형인”이란 「형법」 제41조에 규정된 형을 받은 자를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«수형인명부» : LegalTerm .criminalRecords :=
  ⟨"수형인명부", "제2조제2호", "“수형인명부”란 자격정지 이상의 형을 받은 수형인을 기재한 명부로서 공소청 및 군검찰부에서 관리하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«수형인명표» : LegalTerm .criminalRecords :=
  ⟨"수형인명표", "제2조제3호", "“수형인명표”란 자격정지 이상의 형을 받은 수형인을 기재한 명표로서 수형인의 등록기준지 시ㆍ구ㆍ읍ㆍ면 사무소에서 관리하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«수사자료표» : LegalTerm .criminalRecords :=
  ⟨"수사자료표", "제2조제4호", "“수사자료표”란 수사기관이 피의자의 지문을 채취하고 피의자의 인적사항과 죄명 등을 기재한 표(전산입력되어 관리되거나 자기테이프, 마이크로필름, 그 밖에 이와 유사한 매체에 기록ㆍ저장된 표를 포함한다)로서 경찰청에서 관리하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«범죄경력자료» : LegalTerm .criminalRecords :=
  ⟨"범죄경력자료", "제2조제5호", "“범죄경력자료”란 수사자료표 중 다음 각 목에 해당하는 사항에 관한 자료를 말한다.\n가. 벌금 이상의 형의 선고, 면제 및 선고유예\n나. 보호감호, 치료감호, 보호관찰\n다. 선고유예의 실효\n라. 집행유예의 취소\n마. 벌금 이상의 형과 함께 부과된 몰수, 추징(追徵), 사회봉사명령, 수강명령(受講命令) 등의 선고 또는 처분"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«수사경력자료» : LegalTerm .criminalRecords :=
  ⟨"수사경력자료", "제2조제6호", "“수사경력자료”란 수사자료표 중 벌금 미만의 형의 선고, 사법경찰관의 불송치결정 및 검사의 불기소처분에 관한 자료 등 범죄경력자료를 제외한 나머지 자료를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«전과기록» : LegalTerm .criminalRecords :=
  ⟨"전과기록", "제2조제7호", "“전과기록”이란 수형인명부, 수형인명표 및 범죄경력자료를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«범죄경력조회» : LegalTerm .criminalRecords :=
  ⟨"범죄경력조회", "제2조제8호", "“범죄경력조회”란 수형인명부 또는 전산입력된 범죄경력자료를 열람ㆍ대조확인(정보통신망에 의한 열람ㆍ대조확인을 포함한다)하는 방법으로 신원 및 범죄경력에 관하여 조회하는 것을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«수사경력조회» : LegalTerm .criminalRecords :=
  ⟨"수사경력조회", "제2조제9호", "“수사경력조회”란 전산입력된 수사경력자료를 열람ㆍ대조확인(정보통신망에 의한 열람ㆍ대조확인을 포함한다)하는 방법으로 신원 및 수사경력에 관하여 조회하는 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제3항. 법정 용도 외의 사용을 목적으로 한 범죄경력ㆍ수사경력자료 취득 금지. -/
abbrev unlawfulAcquisition (criminal investigation outsidePurpose : Prop) : Prop :=
  (criminal ∨ investigation) ∧ outsidePurpose

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제2항. 수형인명표 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제6조제1항. 범죄경력조회ㆍ수사경력조회 및 회보의 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제8조제1항. 수형인명부 및 수형인명표의 정리 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조의2제1항. 수사경력자료의 정리 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제8조의2제2항제1호. 수사경력자료의 정리 중 ‘10년 이상’. -/
abbrev bound8s2p2i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제8조의2제2항제2호. 수사경력자료의 정리 중 ‘2년 이상’. -/
abbrev bound8s2p2i2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제8조의2제2항제3호. 수사경력자료의 정리 중 ‘2년 미만’. -/
abbrev bound8s2p2i3 (years : Nat) : Prop :=
  years < 2

/-- 제9조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제1항. 벌칙 중 ‘1년 이상’. -/
abbrev bound9p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제9조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound10p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제10조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount10p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제10조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound10p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제10조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount10p2 (won : Nat) : Prop :=
  won ≤ 20000000

end KoreanLaw.CriminalRecords
