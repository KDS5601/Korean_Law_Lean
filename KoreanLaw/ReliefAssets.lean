import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 원호재산특별처리법 -/

namespace KoreanLaw.ReliefAssets

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항. 정의 선언. -/
def «정의».«원호대상자» : LegalTerm .reliefAssets :=
  ⟨"원호대상자", "제2조제1항", "이 법에서 “원호대상자”라 함은 다음 각호의 1에 해당하는 자를 말한다.\n1. 군사원호보상법 제2조제1항제2호 및 제3호의 1에 해당하는 자\n2. 사망한 상이군경의 처ㆍ자녀ㆍ부모\n3. 국가유공자등특별원호법 제2조제1항 각호의 1에 해당하는 자\n4. 제1호 내지 제3호에 해당하는 자로 구성된 법인"⟩

/-- 제2조제2항. 정의 선언. -/
def «정의».«원호재산» : LegalTerm .reliefAssets :=
  ⟨"원호재산", "제2조제2항", "이 법에서 “원호재산”이라 함은 국가가 국유재산 또는 귀속재산중 원호대상자에게 원호의 목적으로 그 사용 또는 수익을 허가한 모든 부동산ㆍ동산중 별표에 기재된 재산을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제2항. 사용ㆍ수익을 허가받은 사람에 대한 원호재산 공유 증여. -/
abbrev donation (mayGrantCoOwnershipToUsers : Prop) (authorized : Nat) : Prop :=
  2 ≤ authorized → mayGrantCoOwnershipToUsers

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 원호재산의 증여 중 ‘2인이상’. -/
abbrev bound3p2 (people : Nat) : Prop :=
  people ≥ 2

end KoreanLaw.ReliefAssets
