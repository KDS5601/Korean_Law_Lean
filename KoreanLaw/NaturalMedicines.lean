import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 천연물신약 연구개발 촉진법 -/

namespace KoreanLaw.NaturalMedicines

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«천연물» : LegalTerm .naturalMedicines :=
  ⟨"천연물", "제2조제1호", "“천연물”이란 육상 및 해양에 살고 있는 동물ㆍ식물 등의 생물과 생물의 세포 또는 조직배양 산물(産物) 등 생물을 기원(基源)으로 하는 산물을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«천연물성분» : LegalTerm .naturalMedicines :=
  ⟨"천연물성분", "제2조제2호", "“천연물성분”이란 천연물에 함유되어 있는 물질로서 생체에 직접적ㆍ간접적으로 영향을 미치는 등 생물활성(生物活性)을 가지는 물질을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«천연물신약» : LegalTerm .naturalMedicines :=
  ⟨"천연물신약", "제2조제3호", "“천연물신약”이란 천연물성분을 이용하여 연구ㆍ개발한 의약품으로서 조성 성분, 효능 등이 새로운 의약품을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«천연물과학» : LegalTerm .naturalMedicines :=
  ⟨"천연물과학", "제2조제4호", "“천연물과학”이란 천연물로부터 천연물성분의 분리, 화학구조의 구명(究明), 생물활성의 탐색, 효과적인 생산 및 제조 방법의 탐구 등 천연물과 그 성분을 연구ㆍ활용하는 학문과 기술을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제10조. 보건복지부장관의 국내외 연구개발·시장 동향 등 정보 수집·분석과 체계적·종합적 관리·보급. -/
abbrev researchData (collected analyzed managed disseminated : Prop) : Prop :=
  collected ∧ analyzed ∧ managed ∧ disseminated

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 연구개발촉진계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems3p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

end KoreanLaw.NaturalMedicines
