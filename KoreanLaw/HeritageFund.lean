import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국가유산보호기금법 -/

namespace KoreanLaw.HeritageFund

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«국가유산» : LegalTerm .heritageFund :=
  ⟨"국가유산", "제2조제1호", "“국가유산”이란 「국가유산기본법」 제3조에 따른 국가유산을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«지정문화유산» : LegalTerm .heritageFund :=
  ⟨"지정문화유산", "제2조제2호", "“지정문화유산”이란 「문화유산의 보존 및 활용에 관한 법률」 제2조제3항에 따른 지정문화유산을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«천연기념물등» : LegalTerm .heritageFund :=
  ⟨"천연기념물등", "제2조제3호", "“천연기념물등”이란 「자연유산의 보존 및 활용에 관한 법률」 제2조제5호에 따른 천연기념물등을 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«국가유산보호기금심의회» : Institution .heritageFund :=
  ⟨"국가유산보호기금심의회", "제7조제1항", .required, "기금의 관리ㆍ운용에 관한 다음 각 호의 사항을 심의하기 위하여 국가유산청장 소속으로 국가유산보호기금심의회(이하 “심의회”라 한다)를 둔다.\n1. 기금의 관리 및 운용에 관한 주요 정책\n2. 「국가재정법」 제66조에 따른 기금운용계획안의 수립\n3. 「국가재정법」 제70조제2항에 따른 주요항목 지출금액의 변경\n4. 「국가재정법」 제85조의6제1항에 따른 기금 성과보고서 및 같은 법 제73조에 따른 기금 결산보고서의 작성\n5. 기금의 관리ㆍ운용에 관한 중요 사항으로서 대통령령으로 정하는 사항과 그 밖에 심의회의 위원장이 필요하다고 인정하여 회의에 부치는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제2항. 위원장 포함 총원 대비 공무원ㆍ보호단체 관계자가 아닌 위원 비율. -/
abbrev outsideMembers (members independent : Nat) : Prop :=
  0 < members ∧ independent ≤ members ∧ members ≤ 2 * independent

/-- 제13조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제6조제2항에 따라 위탁한 기금의 관리ㆍ운용 사무를 수행하는 법인의 임원 및 직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조. 기금의 용도 중 각 호의 결합(어느 하나). -/
abbrev anyItem5 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제7조제2항. 국가유산보호기금심의회 중 ‘2분의 1 이상’. -/
abbrev ratio7p2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

end KoreanLaw.HeritageFund
