import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 성매매방지 및 피해자보호 등에 관한 법률 -/

namespace KoreanLaw.ProstitutionPrevention

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«성매매» : LegalTerm .prostitutionPrevention :=
  ⟨"성매매", "제2조제1호", "\"성매매\"란 「성매매알선 등 행위의 처벌에 관한 법률」 제2조제1항제1호에 따른 행위를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«성매매알선등행위» : LegalTerm .prostitutionPrevention :=
  ⟨"성매매알선등행위", "제2조제2호", "\"성매매알선등행위\"란 「성매매알선 등 행위의 처벌에 관한 법률」 제2조제1항제2호에 따른 행위를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«성매매 목적의 인신매매» : LegalTerm .prostitutionPrevention :=
  ⟨"성매매 목적의 인신매매", "제2조제3호", "\"성매매 목적의 인신매매\"란 「성매매알선 등 행위의 처벌에 관한 법률」 제2조제1항제3호에 따른 행위를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«성매매피해자» : LegalTerm .prostitutionPrevention :=
  ⟨"성매매피해자", "제2조제4호", "\"성매매피해자\"란 「성매매알선 등 행위의 처벌에 관한 법률」 제2조제1항제4호에 따른 사람을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«성접대» : LegalTerm .prostitutionPrevention :=
  ⟨"성접대", "제2조제5호", "\"성접대\"란 거래나 업무 관계에 있는 상대방에게 거래나 업무행위에 대한 대가로서 성을 제공하거나 알선ㆍ권유하는 행위를 말한다."⟩

/-- 제15조제1항. 설치 선언. -/
def «설치».«자활지원센터» : Institution .prostitutionPrevention :=
  ⟨"자활지원센터", "제15조제1항", .optional, "국가 또는 지방자치단체는 성매매피해자등의 회복과 자립에 필요한 지원을 제공하기 위하여 자활지원센터를 설치ㆍ운영할 수 있다."⟩

/-- 제19조제1항. 설치 선언. -/
def «설치».«성매매방지중앙지원센터» : Institution .prostitutionPrevention :=
  ⟨"성매매방지중앙지원센터", "제19조제1항", .optional, "국가는 성매매방지활동 및 성매매피해자등에 대한 지원서비스 전달체계의 효율적인 연계ㆍ조정 등을 위하여 성매매방지중앙지원센터(이하 \"중앙지원센터\"라 한다)를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제30조. 상담소등의 장이나 종사자의 퇴직 후에도 계속되는 비밀유지. -/
abbrev confidentiality (current former learnedAtWork disclosed : Prop) : Prop :=
  (current ∨ former) ∧ learnedAtWork → ¬disclosed

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 성매매 실태조사 중 ‘3년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 3

/-- 제4조제2항. 성매매 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제5조제5항. 성매매 예방교육 중 ‘매년’의 주기. -/
abbrev annual5p5 (years : Nat) : Prop :=
  years = 1

/-- 제9조제1항제2호. 지원시설의 종류 중 ‘19세 미만’. -/
abbrev bound9p1i2 (age : Nat) : Prop :=
  age < 19

/-- 제10조제3항. 지원시설의 설치 중 ‘10일 이내’. -/
abbrev bound10p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제10조제3항. 지원시설의 설치 중 ‘5일 이내’. -/
abbrev bound10p3n2 (days : Nat) : Prop :=
  days ≤ 5

/-- 제13조제3항. 지원시설의 운영 중 ‘1개월 이내’. -/
abbrev bound13p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제15조제3항. 자활지원센터의 설치 및 운영 중 ‘10일 이내’. -/
abbrev bound15p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제15조제3항. 자활지원센터의 설치 및 운영 중 ‘5일 이내’. -/
abbrev bound15p3n2 (days : Nat) : Prop :=
  days ≤ 5

/-- 제17조제3항. 상담소의 설치 중 ‘10일 이내’. -/
abbrev bound17p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제17조제3항. 상담소의 설치 중 ‘5일 이내’. -/
abbrev bound17p3n2 (days : Nat) : Prop :=
  days ≤ 5

/-- 제21조제1항. 수사기관의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation21p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제26조제1항. 상담소등의 평가 중 ‘3년마다’. -/
abbrev cycle26p1 (years : Nat) : Prop :=
  years = 3

/-- 제31조제1항. 상담소등의 폐쇄 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제33조제1항. 정보통신서비스 제공자 및 온라인서비스제공자의 의무 중 ‘2명 이상’. -/
abbrev bound33p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제36조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem36 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제36조. 벌칙 중 ‘1년 이하’. -/
abbrev bound36 (years : Nat) : Prop :=
  years ≤ 1

/-- 제36조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount36 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제37조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare37 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제38조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제38조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount38p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제38조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount38p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.ProstitutionPrevention
