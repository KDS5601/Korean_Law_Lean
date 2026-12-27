import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 예술인 복지법 -/

namespace KoreanLaw.ArtistWelfare

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«문화예술» : LegalTerm .artistWelfare :=
  ⟨"문화예술", "제2조제1호", "\"문화예술\"이란 「문화예술진흥법」 제2조제1항제1호에 따른 문화예술을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«예술인» : LegalTerm .artistWelfare :=
  ⟨"예술인", "제2조제2호", "\"예술인\"이란 예술 활동을 업(業)으로 하여 국가를 문화적, 사회적, 경제적, 정치적으로 풍요롭게 만드는 데 공헌하는 사람으로서 문화예술 분야에서 창작, 실연(實演), 기술지원 등의 활동을 하는 사람을 말한다."⟩

/-- 제2조제2호의2. 정의 선언. -/
def «정의».«예술 활동 증명 예술인» : LegalTerm .artistWelfare :=
  ⟨"예술 활동 증명 예술인", "제2조제2호의2", "\"예술 활동 증명 예술인\"이란 예술인 중 제3조의2에 따라 창작, 실연, 기술지원 등의 활동을 증명한 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«문화예술용역» : LegalTerm .artistWelfare :=
  ⟨"문화예술용역", "제2조제3호", "\"문화예술용역\"이란 문화예술 창작ㆍ실연ㆍ기술지원 등의 용역을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«문화예술기획업자등» : LegalTerm .artistWelfare :=
  ⟨"문화예술기획업자등", "제2조제4호", "\"문화예술기획업자등\"이란 문화예술용역에 관한 기획ㆍ제작ㆍ유통업에 종사하는 자로서 예술인과 계약을 체결하는 자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«문화시설» : LegalTerm .artistWelfare :=
  ⟨"문화시설", "제2조제5호", "\"문화시설\"이란 「문화예술진흥법」 제2조제1항제3호에 따른 문화시설을 말한다."⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«한국예술인복지재단» : Institution .artistWelfare :=
  ⟨"한국예술인복지재단", "제8조제1항", .required, "예술인복지사업을 효율적으로 수행하기 위하여 한국예술인복지재단(이하 \"재단\"이라 한다)을 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조의2. 다른 법률과의 관계 중 다른 법률의 특별 규정이 없는 경우. -/
abbrev application2s2 (withinScope specialRule applies : Prop) : Prop :=
  withinScope ∧ ¬specialRule → applies

/-- 제3조의2제1항. 예술 활동의 증명 중 각 호의 결합(어느 하나). -/
abbrev anyItem3s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제4조의2제1항. 예술인 복지정책 기본계획 중 ‘5년마다’. -/
abbrev cycle4s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조의2제2항. 예술인 복지정책 기본계획 중 각 호의 결합(모두). -/
abbrev allItems4s2p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제4조의2제3항. 예술인 복지정책 기본계획 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제4조의3제1항. 실태조사 중 ‘3년마다’. -/
abbrev cycle4s3p1 (years : Nat) : Prop :=
  years = 3

/-- 제4조의3제2항. 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4s3p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조의4. 보고 및 검사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6s4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조제1항. 임원 중 ‘15명 이내’. -/
abbrev bound12p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제14조제2항. 사업연도 및 사업계획서 중 ‘매년’의 주기. -/
abbrev annual14p2 (years : Nat) : Prop :=
  years = 1

/-- 제15조의2제3항. 자료제공의 요청 및 전산망의 이용 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조. 벌칙 중 ‘3년 이하’. -/
abbrev bound17 (years : Nat) : Prop :=
  years ≤ 3

/-- 제17조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount17 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제18조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item1s2 item1s3 item1s4 item3s2 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item1s4 ∨ item3s2 ∨ item4

/-- 제18조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount18p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.ArtistWelfare
