import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 재외국민의 교육지원 등에 관한 법률 -/

namespace KoreanLaw.OverseasEducation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«재외국민» : LegalTerm .overseasEducation :=
  ⟨"재외국민", "제2조제1호", "“재외국민”이라 함은 외국에 거주하는 대한민국 국민을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«재외교육기관» : LegalTerm .overseasEducation :=
  ⟨"재외교육기관", "제2조제2호", "“재외교육기관”이라 함은 재외국민에게 학교교육 및 평생교육 등을 실시하기 위하여 외국에 설립된 한국학교ㆍ한글학교ㆍ한국교육원 등의 교육기관을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«한국학교» : LegalTerm .overseasEducation :=
  ⟨"한국학교", "제2조제3호", "“한국학교”라 함은 재외국민에게 「초ㆍ중등교육법」의 규정에 따른 학교교육을 실시하기 위하여 교육부장관의 승인을 얻어 외국에 설립된 교육기관을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«한글학교» : LegalTerm .overseasEducation :=
  ⟨"한글학교", "제2조제4호", "“한글학교”라 함은 재외국민에게 한국어ㆍ한국역사 및 한국문화 등을 교육하기 위하여 재외국민단체 등이 자체적으로 설립하여 해당 지역을 관할하는 재외공관의 장에게 등록한 비정규학교를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«재외교육단체» : LegalTerm .overseasEducation :=
  ⟨"재외교육단체", "제2조제5호", "“재외교육단체”라 함은 재외교육기관 외에 재외국민의 교육 및 민족문화를 연구하고 널리 알리기 위하여 외국에 설립된 단체를 말한다."⟩

/-- 제11조제1항. 설치 선언. -/
def «설치».«학교운영위원회» : Institution .overseasEducation :=
  ⟨"학교운영위원회", "제11조제1항", .required, "한국학교의 운영의 자율성을 높이고 소재국의 사정과 특성에 맞는 교육을 실시하기 위하여 한국학교에 학교운영위원회를 설치ㆍ운영하여야 한다."⟩

/-- 제26조제2항. 설치 선언. -/
def «설치».«교원징계위원회» : Institution .overseasEducation :=
  ⟨"교원징계위원회", "제26조제2항", .required, "한국학교 교원의 징계사건을 심의ㆍ의결하기 위하여 학교법인의 정관으로 정하는 바에 따라 학교법인에 교원징계위원회를 둔다."⟩

/-- 제28조제1항. 설치 선언. -/
def «설치».«한국교육원» : Institution .overseasEducation :=
  ⟨"한국교육원", "제28조제1항", .optional, "교육부장관은 재외국민에 대한 평생교육 및 그 밖의 교육활동을 실시하기 위하여 필요하다고 인정하는 때에는 외교부장관과 협의하여 외국에 한국교육원(이하 “교육원”이라 한다)을 설치할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제13조. 학교법인 정관 변경 시 재적이사 동의, 공관장 경유와 교육부장관 승인. -/
abbrev charterChange (total yes : Nat) (viaMission approvedByMinister : Prop) : Prop :=
  0 < total ∧ yes ≤ total ∧ 2 * total ≤ 3 * yes ∧ viaMission ∧ approvedByMinister

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 한국학교의 설립 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조. 정관의 변경 중 ‘3분의 2이상’. -/
abbrev ratio13 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제14조제1항. 임원 및 임원선임의 제한 등 중 ‘7인 이상’. -/
abbrev bound14p1 (people : Nat) : Prop :=
  people ≥ 7

/-- 제14조제2항. 임원 및 임원선임의 제한 등 중 ‘2분의 1이상’. -/
abbrev ratio14p2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제14조제3항. 임원 및 임원선임의 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제3항. 임원의 승인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제3항. 임원의 승인 등 중 ‘30일 이상’. -/
abbrev bound15p3 (days : Nat) : Prop :=
  days ≥ 30

/-- 제15조의2제1항. 임원의 직무집행정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제1항. 재산 관리 중 ‘3분의 2이상’. -/
abbrev ratio18p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제21조제3항. 교원과 직원의 임면 중 ‘7일 이내’. -/
abbrev bound21p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제33조. 국고지원의 중지 중 각 호의 결합(어느 하나). -/
abbrev anyItem33 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조제2항. 외국 교육기관 등에 대한 지원 중 ‘2분의 1이상’. -/
abbrev ratio34p2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제42조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem42 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제42조. 벌칙 중 ‘2년 이하’. -/
abbrev bound42 (years : Nat) : Prop :=
  years ≤ 2

/-- 제42조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount42 (won : Nat) : Prop :=
  won ≤ 20000000

end KoreanLaw.OverseasEducation
