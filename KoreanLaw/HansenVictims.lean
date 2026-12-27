import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 한센인피해사건의 진상규명 및 피해자 지원 등에 관한 법률 -/

namespace KoreanLaw.HansenVictims

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«한센인» : LegalTerm .hansenVictims :=
  ⟨"한센인", "제2조제1호", "“한센인”이란 한센병에 걸린 자 또는 한센병에 걸렸다가 치료가 종결된 자를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«한센인입소자» : LegalTerm .hansenVictims :=
  ⟨"한센인입소자", "제2조제2호", "“한센인입소자”란 한센인으로서 국립소록도병원 또는 「감염병의 예방 및 관리에 관한 법률」 제36조 및 제37조에 따른 감염병관리기관(이하 “수용시설”이라 한다)에 격리 수용된 자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«한센인피해사건» : LegalTerm .hansenVictims :=
  ⟨"한센인피해사건", "제2조제3호", "“한센인피해사건”이란 다음 각 목의 어느 하나에 해당하는 사건을 말한다.\n가. 한센인입소자가 1945년 8월 16일부터 1963년 2월 8일까지 수용시설에 격리 수용되어 폭행, 부당한 감금 또는 본인의 동의 없이 단종수술을 당한 사건\n나. 1945년 8월 20일을 전후하여 전남광주통합특별시 고흥군 도양읍 소록도에서 소록도 갱생원 직원에 의한 폭력으로 한센인이 사망, 행방불명 또는 부상을 당한 사건\n다. 1962년 7월 10일부터 1964년 7월 25일까지 전남광주통합특별시 고흥군 도양면 봉암반도와 풍양반도를 잇는 간척공사와 관련하여 한센인이 강제노역을 당한 사건\n라. 그 밖에 제3조에 따른 한센인피해사건진상규명위원회(이하 “위원회”라 한다)에서 심의ㆍ결정한 사건"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«피해자» : LegalTerm .hansenVictims :=
  ⟨"피해자", "제2조제4호", "“피해자”란 위원회가 제2조제3호의 각 목에서 정한 사건으로 피해를 당한 자 중에서 제3조제2항제2호에 따라 결정한 자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«유족» : LegalTerm .hansenVictims :=
  ⟨"유족", "제2조제5호", "“유족”이란 피해자의 배우자(사실상의 배우자를 포함한다) 및 직계존비속을 말한다. 다만, 배우자 및 직계존비속이 없는 경우에는 형제자매를 말한다."⟩

/-- 제3조제1항. 설치 선언. -/
def «설치».«한센인피해사건진상규명위원회» : Institution .hansenVictims :=
  ⟨"한센인피해사건진상규명위원회", "제3조제1항", .required, "한센인피해사건의 진상을 규명하고 이 법에 따른 피해자의 심사ㆍ결정에 관한 사항을 심의ㆍ의결하기 위하여 보건복지부장관 소속으로 한센인피해사건진상규명위원회를 둔다."⟩

/-- 제4조제1항. 설치 선언. -/
def «설치».«한센인피해사건진상규명실무위원회» : Institution .hansenVictims :=
  ⟨"한센인피해사건진상규명실무위원회", "제4조제1항", .required, "위원회의 의결사항을 실행하고 위원회에서 위임받은 사항을 처리하기 위하여 보건복지부장관 소속으로 한센인피해사건진상규명실무위원회(이하 “실무위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제1항. 위원회 구성 완료일부터 한센인피해사건 자료 수집ㆍ분석 기한. -/
abbrev collection (collected analyzed : Prop) (years : Nat) : Prop :=
  collected ∧ analyzed ∧ years ≤ 2

/-- 제13조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
위원회 또는 실무위원회의 위원 중 공무원이 아닌 사람. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제3항. 한센인피해사건진상규명위원회 중 ‘20인 이내’. -/
abbrev bound3p3 (people : Nat) : Prop :=
  people ≤ 20

/-- 제4조제3항. 한센인피해사건진상규명실무위원회 중 ‘15인 이내’. -/
abbrev bound4p3 (people : Nat) : Prop :=
  people ≤ 15

/-- 제6조제1항. 한센인피해사건 관련 자료의 수집 및 분석 중 ‘2년 이내’. -/
abbrev bound6p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제7조. 진상조사보고서 작성 중 ‘6개월 이내’. -/
abbrev bound7 (months : Nat) : Prop :=
  months ≤ 6

/-- 제11조제1항. 의료지원금등의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound14p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제14조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount14p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제14조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound14p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제14조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount14p2 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.HansenVictims
