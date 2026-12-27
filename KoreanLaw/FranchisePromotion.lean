import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 가맹사업 진흥에 관한 법률 -/

namespace KoreanLaw.FranchisePromotion

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«가맹사업» : LegalTerm .franchisePromotion :=
  ⟨"가맹사업", "제2조제1호", "“가맹사업”이란 가맹본부가 가맹점사업자로 하여금 자기의 상표, 서비스표, 상호, 휘장(徽章) 또는 그 밖의 영업표지[이하 “영업표지(營業標識)”라 한다]를 사용하여 일정한 품질기준이나 영업방식에 따라 상품(원재료 및 부재료를 포함한다) 또는 용역을 판매하도록 하면서 이에 따른 경영 및 영업활동 등에 대한 지원ㆍ교육과 통제를 하고, 가맹점사업자는 이에 대한 대가로 가맹본부에 금전을 지급하는 계속적인 거래관계를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«가맹본부» : LegalTerm .franchisePromotion :=
  ⟨"가맹본부", "제2조제2호", "“가맹본부”란 가맹계약에 따라 가맹점사업자에게 가맹사업을 경영할 수 있는 권리를 주는 사업자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«가맹점사업자» : LegalTerm .franchisePromotion :=
  ⟨"가맹점사업자", "제2조제3호", "“가맹점사업자”란 가맹계약에 따라 가맹본부로부터 자기의 책임과 비용으로 가맹사업을 경영할 수 있는 권리를 받은 사업자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«가맹사업자» : LegalTerm .franchisePromotion :=
  ⟨"가맹사업자", "제2조제4호", "“가맹사업자”란 가맹본부와 가맹점사업자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제1항. 산업통상부장관의 가맹사업 실태조사 주기. -/
abbrev survey (conducted : Prop) (intervalYears : Nat) : Prop :=
  conducted ∧ intervalYears = 2

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 기본계획 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제2항. 기본계획 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제7조제1항. 실태조사 중 ‘2년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 2

/-- 제16조의2제2항. 정보체계의 구축 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.FranchisePromotion
