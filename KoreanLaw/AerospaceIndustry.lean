import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 항공우주산업개발 촉진법 -/

namespace KoreanLaw.AerospaceIndustry

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«항공우주산업» : LegalTerm .aerospaceIndustry :=
  ⟨"항공우주산업", "제2조제1호", "“항공우주산업”이라 함은 항공기ㆍ우주비행체ㆍ관련부속기기류 또는 관련소재류를 생산(製造ㆍ加工ㆍ組立ㆍ再生ㆍ改造 또는 修理하는 것을 포함하되 「항공안전법」 제2조제1호에 따른 항공기의 整備ㆍ修理ㆍ改造등 航空機使用者가 그 運航上의 필요로 행하는 作業을 제외한다. 이하 같다)하는 사업과 항공기ㆍ우주비행체를 과학기술정보통신부령이 정하는 바에 따라 이용하는 응용사업(「항공사업법」에 따른 항공운송사업 및 항공기사용사업은 제외한다)을 말한다."⟩

/-- 제2조제1호의2. 정의 선언. -/
def «정의».«항공우주산업사업자» : LegalTerm .aerospaceIndustry :=
  ⟨"항공우주산업사업자", "제2조제1호의2", "“항공우주산업사업자”라 함은 항공기, 우주비행체, 관련 부속기기류 또는 관련 소재류의 생산을 업(業)으로 하는 자를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«항공기» : LegalTerm .aerospaceIndustry :=
  ⟨"항공기", "제2조제2호", "“항공기”라 함은 항공에 사용할 수 있는 비행기ㆍ회전익항공기ㆍ활공기ㆍ비행선과 기타 대통령령이 정하는 항공에 사용할 수 있는 기기를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«우주비행체» : LegalTerm .aerospaceIndustry :=
  ⟨"우주비행체", "제2조제3호", "“우주비행체”라 함은 지구대기권 내외를 비행할 수 있는 우주발사체ㆍ항공우주선ㆍ인공위성ㆍ유인 또는 무인우주선과 기타 대통령령이 정하는 우주비행에 사용할 수 있는 기기를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«관련부속기기류» : LegalTerm .aerospaceIndustry :=
  ⟨"관련부속기기류", "제2조제4호", "“관련부속기기류(이하 \"機器類\"라 한다)”라 함은 항공기 또는 우주비행체의 구성품을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«관련소재류» : LegalTerm .aerospaceIndustry :=
  ⟨"관련소재류", "제2조제5호", "“관련소재류(이하 \"素材類\"라 한다)”라 함은 항공기 또는 우주비행체의 생산에 사용되는 재료를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«항공우주과학기술» : LegalTerm .aerospaceIndustry :=
  ⟨"항공우주과학기술", "제2조제6호", "“항공우주과학기술”이라 함은 항공우주산업에 관련되는 과학기술, 지구대기권 내외의 비행에 관련되는 과학기술 또는 항공기ㆍ우주비행체를 이용하는 응용과학기술을 말한다."⟩

/-- 제16조제3항. 설치 선언. -/
def «설치».«자문위원회» : Institution .aerospaceIndustry :=
  ⟨"자문위원회", "제16조제3항", .optional, "심의회의 위원장은 민간ㆍ군사부분간의 업무조정 및 협조등이 필요하다고 인정할 경우 적절한 조치를 강구하기 위하여 대통령령이 정하는 바에 따라 자문위원회를 설치ㆍ운영할 수 있다."⟩

/-- 제16조제4항. 설치 선언. -/
def «설치».«실무위원회» : Institution .aerospaceIndustry :=
  ⟨"실무위원회", "제16조제4항", .optional, "우주항공청장은 심의회의 안건을 사전에 검토하거나 자문에 응하기 위하여 심의회에 우주항공청 차장을 위원장으로 하는 실무위원회(이하 “실무위원회”라 한다)를 구성ㆍ운영할 수 있다.\n1. 삭제\n2. 삭제"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제16조제1항. 심의회의 구성등. 위원장 포함 구성 인원에 한정한다. -/
abbrev board (members chairs : Nat) : Prop :=
  chairs = 1 ∧ chairs ≤ members ∧ members ≤ 15

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 항공우주산업개발기본계획의 수립 중 ‘매년’의 주기. -/
abbrev annual3p2 (years : Nat) : Prop :=
  years = 1

/-- 제3조의2제2항. 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation3s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제2항. 성능검사 및 품질검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제1항. 심의회의 구성등 중 ‘15인이내’. -/
abbrev bound16p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제21조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.AerospaceIndustry
