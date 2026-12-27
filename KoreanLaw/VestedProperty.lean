import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 귀속재산처리법 -/

namespace KoreanLaw.VestedProperty

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«귀속재산» : LegalTerm .vestedProperty :=
  ⟨"귀속재산", "제2조", "본법에서 귀속재산이라 함은 단기 4281년 9월 11일부 대한민국정부와 미국정부간에 체결된 재정 및 재산에 관한 최초협정 제5조의 규정에 의하여 대한민국정부에 이양된 일체의 재산을 지칭한다. 단, 농경지는 따로 농지개혁법에 의하여 처리한다.\n북위38도선이북 수복지구내에 있는 재산으로서 단기 4278년 8월 9일 현재 일본인인 개인, 법인, 단체, 조합, 그 대행기관이나 그 정부의 조직 또는 통제한 단체가 직접, 간접 혹은 전부 또는 일부를 소유한 일체의 재산은 전항에 규정하는 귀속재산으로 취급하여 본법을 적용한다.<신설 1956ㆍ12ㆍ31>\n단기 4278년 8월 9일이전에 한국내에서 설립되어 그 주식 또는 지분이 일본기관, 그 국민 또는 그 단체에 소속되었던 영리법인 또는 조합기타에 대하여서는 그 주식 또는 지분이 귀속된 것(以下 歸屬된 株式또는 持分이라 稱한다)으로 간주한다.\n단기 4278년 8월 9일이전에 한국내에서 설립되어 그 이사행사권 또는 사원권이 일본기관, 그 국민 또는 그 단체에 소속되었던 재단법인 또는 사단법인에 대하여서는 그 이사행사권 또는 사원권도 귀속된 것(以下 歸屬된 理事行使權 또는 社員權이라 稱한다)으로 간주한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제30조. 이사제를 실시할 수 있는 중요 기업체와 공동관리인 인원 한도. -/
abbrev jointManagement (importantEnterprise : Prop) (managers : Nat) : Prop :=
  importantEnterprise ∧ 1 ≤ managers ∧ managers ≤ 9

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제12조. 제12조 중 ‘1년이상’. -/
abbrev bound12 (years : Nat) : Prop :=
  years ≥ 1

/-- 제22조. 제22조 중 ‘2년이내’. -/
abbrev bound22 (years : Nat) : Prop :=
  years ≤ 2

/-- 제22조. 제22조 중 ‘4년이내’. -/
abbrev bound22n2 (years : Nat) : Prop :=
  years ≤ 4

/-- 제30조. 제30조 중 ‘9인이내’. -/
abbrev bound30 (people : Nat) : Prop :=
  people ≤ 9

/-- 제40조. 제40조 중 ‘5년이하’. -/
abbrev bound40 (years : Nat) : Prop :=
  years ≤ 5

/-- 제41조. 제41조 중 ‘3년이하’. -/
abbrev bound41 (years : Nat) : Prop :=
  years ≤ 3

end KoreanLaw.VestedProperty
