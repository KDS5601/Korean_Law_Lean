import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 양육비 이행확보 및 지원에 관한 법률 -/

namespace KoreanLaw.ChildSupport

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«양육비» : LegalTerm .childSupport :=
  ⟨"양육비", "제2조제1호", "\"양육비\"란 「민법」 제4조에 따른 성년이 아닌 자녀(이하 \"미성년 자녀\"라 한다)를 보호ㆍ양육하는 데 필요한 비용을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«양육비 채무» : LegalTerm .childSupport :=
  ⟨"양육비 채무", "제2조제2호", "\"양육비 채무\"란 「민법」 제836조의2 및 「가사소송법」상의 집행권원이 있는 양육비용 부담에 관한 채무를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«양육부ㆍ모» : LegalTerm .childSupport :=
  ⟨"양육부ㆍ모", "제2조제3호", "\"양육부ㆍ모\"란 미성년 자녀를 직접 양육하고 있는 부 또는 모를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«비양육부ㆍ모» : LegalTerm .childSupport :=
  ⟨"비양육부ㆍ모", "제2조제4호", "\"비양육부ㆍ모\"란 미성년 자녀를 직접 양육하지 아니하는 부 또는 모를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«양육비 채권자» : LegalTerm .childSupport :=
  ⟨"양육비 채권자", "제2조제5호", "\"양육비 채권자\"란 양육자로 지정된 부 또는 모이거나 법정대리인 등 실질적으로 미성년 자녀를 양육하고 있는 사람으로서 양육비 채무의 이행을 청구할 수 있는 사람을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«양육비 채무자» : LegalTerm .childSupport :=
  ⟨"양육비 채무자", "제2조제6호", "\"양육비 채무자\"란 미성년 자녀를 직접 양육하지 아니하는 부 또는 모로서 양육비 채무를 이행하여야 하는 사람(비양육부ㆍ모의 부모가 부양료를 지급하여야 하는 경우에는 비양육부ㆍ모의 부모를 포함한다)을 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«양육비이행심의위원회» : Institution .childSupport :=
  ⟨"양육비이행심의위원회", "제6조제1항", .required, "다음 각 호의 사항을 심의ㆍ의결하기 위하여 성평등가족부에 양육비이행심의위원회(이하 \"위원회\"라 한다)를 둔다.\n1. 양육비 이행확보를 위한 제도의 신설 및 개선에 관한 사항\n2. 양육비 채무 불이행자에 대한 제재조치에 관한 사항\n3. 관계 행정기관 및 공공기관과의 협조에 관한 사항\n4. 양육비 가이드라인의 마련에 관한 사항\n5. 제21조의6에 따른 양육비 선지급에 관한 제도개선 사항\n6. 성평등가족부장관 또는 위원회의 위원장이 양육비 이행확보와 관련하여 위원회에서 심의할 필요가 있다고 인정하는 사항"⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«양육비이행관리원» : Institution .childSupport :=
  ⟨"양육비이행관리원", "제7조제1항", .required, "미성년 자녀의 양육비 청구와 이행확보 지원 등에 관한 업무를 수행하기 위하여 양육비이행관리원(이하 \"이행관리원\"이라 한다)을 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제2항. 비양육부ㆍ모가 부양능력 없는 미성년자일 때 그 부모에게 지급 의무가 생기는 단서. -/
abbrev grandparentDuty (noncustodialParentMinor ableToSupport : Prop) : Prop :=
  noncustodialParentMinor ∧ ¬ableToSupport

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제2항. 양육비이행심의위원회 중 ‘14명 이내’. -/
abbrev bound6p2 (people : Nat) : Prop :=
  people ≤ 14

/-- 제7조제3항. 양육비이행관리원 중 각 호의 결합(모두). -/
abbrev allItems7p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제15조제2항. 양육비 이행 청구 및 조사 중 ‘1개월 이내’. -/
abbrev bound15p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제16조제2항. 양육비 채무자의 재산 등에 관한 조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제19조제2항. 양육비 채무자의 재산에 대한 추심 중 ‘7일 이내’. -/
abbrev bound19p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제21조의3제2항. 운전면허 정지처분 요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation21s3p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제21조의5제2항. 명단 공개 중 ‘10일 이상’. -/
abbrev bound21s5p2 (days : Nat) : Prop :=
  days ≥ 10

/-- 제21조의6제1항. 양육비 선지급 신청 중 각 호의 결합(모두). -/
abbrev allItems21s6p1 (item1 item3 : Prop) : Prop :=
  item1 ∧ item3

/-- 제21조의7제1항. 양육비 선지급의 결정 중 ‘30일 이내’. -/
abbrev bound21s7p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제21조의8제2항. 양육비 선지급 결정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s8p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조의11제5항. 양육비 선지급을 위한 조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation21s11p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제21조의11제6항. 양육비 선지급을 위한 조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation21s11p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제21조의13제1항. 양육비 선지급 결정 등에 대한 이의신청 특례 중 ‘30일 이내’. -/
abbrev bound21s13p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제21조의13제1항. 양육비 선지급 결정 등에 대한 이의신청 특례 중 ‘30일 이내’. -/
abbrev bound21s13p1n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제21조의15제2항. 전산관리시스템의 구축ㆍ운영 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation21s15p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제22조. 양육비 이행확보 지원의 우선 제공 중 각 호의 결합(어느 하나). -/
abbrev anyItem22 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제27조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound27p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제27조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount27p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제27조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound27p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제27조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount27p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제27조제2항제2호. 벌칙 중 ‘1년 이내’. -/
abbrev bound27p2i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제27조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound27p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제28조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.ChildSupport
