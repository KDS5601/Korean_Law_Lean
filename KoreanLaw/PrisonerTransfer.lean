import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국제수형자이송법 -/

namespace KoreanLaw.PrisonerTransfer

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«자유형» : LegalTerm .prisonerTransfer :=
  ⟨"자유형", "제2조제1호", "“자유형”이라 함은 국내이송을 실시하는 때에는 징역 또는 금고에 상당하는 외국 법령상의 형을 말하고, 국외이송을 실시하는 때에는 징역 또는 금고를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«국내이송» : LegalTerm .prisonerTransfer :=
  ⟨"국내이송", "제2조제2호", "“국내이송”이라 함은 외국에서 자유형을 선고받아 그 형이 확정되어 형집행중인 대한민국 국민(이하 “국내이송대상수형자”라 한다)을 외국으로부터 인도받아 그 자유형을 집행하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«국외이송» : LegalTerm .prisonerTransfer :=
  ⟨"국외이송", "제2조제3호", "“국외이송”이라 함은 대한민국에서 자유형을 선고받아 그 형이 확정되어 형집행중인 외국인(이하 “국외이송대상수형자”라 한다)을 외국으로 인도하여 그 자유형을 집행받도록 하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«국제수형자이송» : LegalTerm .prisonerTransfer :=
  ⟨"국제수형자이송", "제2조제4호", "“국제수형자이송”이라 함은 국내이송 및 국외이송을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«외국인» : LegalTerm .prisonerTransfer :=
  ⟨"외국인", "제2조제5호", "“외국인”이라 함은 대한민국과 국제수형자이송에 관한 조약ㆍ협정 등(이하 “조약”이라 한다)을 체결한 외국의 국민 및 조약에 의하여 그 외국의 국민으로 간주되는 자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 외국과의 이송 문서·통지 접수 및 송부 주체와 외교부장관 동의에 의한 예외. -/
abbrev communications (foreignMinister urgent special justiceMinister consent : Prop) : Prop :=
  foreignMinister ∨ ((urgent ∨ special) ∧ consent ∧ justiceMinister)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제13조제3항. 국내이송 명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제4항. 국외이송 명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.PrisonerTransfer
