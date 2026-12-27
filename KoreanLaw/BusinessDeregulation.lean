import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 기업활동 규제완화에 관한 특별조치법 -/

namespace KoreanLaw.BusinessDeregulation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«기업활동» : LegalTerm .businessDeregulation :=
  ⟨"기업활동", "제2조제1호", "“기업활동”이란 법인 또는 개인이 영리를 목적으로 계속적ㆍ반복적으로 행하는 모든 행위 및 이에 부수되는 행위를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«행정규제» : LegalTerm .businessDeregulation :=
  ⟨"행정규제", "제2조제2호", "“행정규제”란 국가, 지방자치단체 또는 법령에 따라 행정권한을 행사하거나 행정권한을 위임 또는 위탁받은 법인ㆍ단체 또는 개인이 특정한 행정목적을 실현하기 위하여 기업활동에 직접적 또는 간접적으로 개입하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«공장» : LegalTerm .businessDeregulation :=
  ⟨"공장", "제2조제3호", "“공장”이란 「산업집적활성화 및 공장설립에 관한 법률」 제2조제1호에 따른 공장을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«산업단지» : LegalTerm .businessDeregulation :=
  ⟨"산업단지", "제2조제4호", "“산업단지”란 「산업입지 및 개발에 관한 법률」 제2조제8호에 따른 산업단지를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«중소기업자» : LegalTerm .businessDeregulation :=
  ⟨"중소기업자", "제2조제5호", "“중소기업자”란 「중소기업기본법」 제2조에 따른 중소기업자를 말한다."⟩

/-- 제40조제2항. 정의 선언. -/
def «정의».«관계중앙행정기관의 장 또는 시ㆍ도지사» : LegalTerm .businessDeregulation :=
  ⟨"관계중앙행정기관의 장 또는 시ㆍ도지사", "제40조제2항", "제1항에서 “관계중앙행정기관의 장 또는 시ㆍ도지사”란 다음 각 호의 중앙행정기관의 장 또는 시ㆍ도지사를 말한다.\n1. 삭제\n2. 제1항제3호에 따른 사람의 업무를 수탁하는 관리대행기관의 경우에는 소방청장\n3. 제1항제4호에 따른 사람의 업무를 수탁하는 관리대행기관의 경우에는 행정안전부장관\n4. 제1항제5호에 따른 사람의 업무를 수탁하는 관리대행기관의 경우에는 기후에너지환경부장관\n5. 제1항제6호부터 제8호까지의 규정에 따른 사람의 업무를 수탁하는 관리대행기관의 경우에는 시ㆍ도지사"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제24조제3항. 시설 설치 완료일부터 선택 가능한 분할징수 방식. -/
abbrev instalments (coveredCharge equalInstalments : Prop) (years : Nat) : Prop :=
  coveredCharge ∧ equalInstalments ∧ years = 3

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제9조제4항. 사업계획 승인 등에 관한 특례 중 ‘2인 이상’. -/
abbrev bound9p4 (people : Nat) : Prop :=
  people ≥ 2

/-- 제10조제4항. 공장설립승인등의 신속 처리 중 ‘20일 이내’. -/
abbrev bound10p4 (days : Nat) : Prop :=
  days ≤ 20

/-- 제13조. 농지취득자격증명에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem13 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조제2항. 공장증설에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제4항. 공장증설에 관한 특례 중 ‘100분의 20 이내’. -/
abbrev ratio16p4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 20 * base

/-- 제16조의2. 공장 시설물의 교체에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제1항제1호. 산업단지의 공공녹지 확보기준의 완화 중 ‘100분의 10 이상’. -/
abbrev ratio21p1i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제21조제1항제1호. 산업단지의 공공녹지 확보기준의 완화 중 ‘100분의 13 미만’. -/
abbrev ratio21p1i1n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 13 * base

/-- 제21조제1항제2호. 산업단지의 공공녹지 확보기준의 완화 중 ‘100분의 10 미만’. -/
abbrev ratio21p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 10 * base

/-- 제21조제1항제3호. 산업단지의 공공녹지 확보기준의 완화 중 ‘100분의 5 이상’. -/
abbrev ratio21p1i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 5 * base

/-- 제26조제2항제1호. 공장용지 안 등의 조경의무의 완화 중 ‘100분의 10 이상’. -/
abbrev ratio26p2i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제26조제2항제2호. 공장용지 안 등의 조경의무의 완화 중 ‘100분의 5 이상’. -/
abbrev ratio26p2i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 5 * base

/-- 제26조제2항제3호. 공장용지 안 등의 조경의무의 완화 중 ‘100분의 10 이상’. -/
abbrev ratio26p2i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제28조제1항. 기업의 자율 고용 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제29조제1항. 안전관리자의 겸직 허용 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제29조제1항. 안전관리자의 겸직 허용 중 ‘2명 이상’. -/
abbrev bound29p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제29조제2항. 안전관리자의 겸직 허용 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제29조제4항. 안전관리자의 겸직 허용 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조제4항. 안전관리자의 겸직 허용 중 ‘2명 이상’. -/
abbrev bound29p4 (people : Nat) : Prop :=
  people ≥ 2

/-- 제30조제2항. 중소기업자등에 대한 안전관리자 고용의무의 완화 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제30조제3항. 중소기업자등에 대한 안전관리자 고용의무의 완화 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제31조제1항. 두 종류 이상의 자격증 보유자를 채용한 중소기업자등에 대한 의무고용의 완화 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제32조제1항. 위험물안전관리자 등의 공동채용 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제36조. 산업안전관리자 등의 공동채용 중 ‘300명 이내’. -/
abbrev bound36 (people : Nat) : Prop :=
  people ≤ 300

/-- 제40조제1항. 안전관리 등의 외부 위탁 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제47조제1항. 검사 등의 완화 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p1 (item1 item2 item3 item3s2 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6

/-- 제54조. 배출허용기준의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem54 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.BusinessDeregulation
