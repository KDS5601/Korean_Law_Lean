import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 한국고전번역원법 -/

namespace KoreanLaw.ClassicsInstitute

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«고전문헌» : LegalTerm .classicsInstitute :=
  ⟨"고전문헌", "제2조", "이 법에서 “고전문헌”이란 1909년 이전에 한자 또는 한글 등의 문자로 쓰여진 학술연구 가치가 있는 문서ㆍ도서와 그 밖의 기록물을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 번역원의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제22조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
번역원의 임원 및 직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 임원의 선임 등 중 ‘15인 이내’. -/
abbrev bound7p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제7조제1항. 임원의 선임 등 중 ‘2인 이내’. -/
abbrev bound7p1n2 (people : Nat) : Prop :=
  people ≤ 2

/-- 제9조제3항. 이사회 중 ‘3분의 1 이상’. -/
abbrev ratio9p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제15조제1항. 업무협조 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제24조. 벌칙 중 ‘1년 이하’. -/
abbrev bound24 (years : Nat) : Prop :=
  years ≤ 1

/-- 제24조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount24 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제25조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount25p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.ClassicsInstitute
