import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 소형모듈원자로 개발 촉진 및 지원에 관한 특별법 -/

namespace KoreanLaw.ModularReactors

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«소형모듈원자로» : LegalTerm .modularReactors :=
  ⟨"소형모듈원자로", "제2조제1호", "“소형모듈원자로”란 「원자력안전법」 제2조제8호에 따른 원자로 중 원자로 노형과 관계없이 모듈당 발전설비용량이 300메가와트(MW) 이하이거나 열출력이 1천메가와트 이하인 원자로로서 대통령령으로 정하는 특성을 갖춘 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«비경수형 소형모듈원자로» : LegalTerm .modularReactors :=
  ⟨"비경수형 소형모듈원자로", "제2조제2호", "“비경수형 소형모듈원자로”란 소형모듈원자로 중 원자로 냉각재로 물을 사용하지 아니하는 원자로를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«소형모듈원자로시스템» : LegalTerm .modularReactors :=
  ⟨"소형모듈원자로시스템", "제2조제3호", "“소형모듈원자로시스템”이란 소형모듈원자로 및 이와 결합 또는 연계하는 대통령령으로 정하는 부대시설과 장치를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«소형모듈원자로시스템 기술» : LegalTerm .modularReactors :=
  ⟨"소형모듈원자로시스템 기술", "제2조제4호", "“소형모듈원자로시스템 기술”이란 소형모듈원자로시스템 연구ㆍ개발ㆍ실증에 필요한 기술 또는 그 활용 기술을 말한다."⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«소형모듈원자로시스템 개발 촉진위원회» : Institution .modularReactors :=
  ⟨"소형모듈원자로시스템 개발 촉진위원회", "제8조제1항", .required, "소형모듈원자로시스템 개발등의 촉진 및 지원 등에 관한 사항을 전문적으로 심의하기 위하여 위원회에 소형모듈원자로시스템 개발 촉진위원회(이하 “촉진위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 소형모듈원자로시스템 개발 기본계획 등의 수립. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 소형모듈원자로시스템 개발 기본계획 등의 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 소형모듈원자로시스템 개발 기본계획 등의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제5조제3항. 소형모듈원자로시스템 개발 기본계획 등의 수립 중 ‘매년’의 주기. -/
abbrev annual5p3 (years : Nat) : Prop :=
  years = 1

/-- 제5조제4항. 소형모듈원자로시스템 개발 기본계획 등의 수립 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제3항. 소형모듈원자로시스템 개발 촉진위원회 중 ‘25명 이내’. -/
abbrev bound8p3 (people : Nat) : Prop :=
  people ≤ 25

/-- 제9조제4항. 제도개선등 중 ‘30일 이내’. -/
abbrev bound9p4 (days : Nat) : Prop :=
  days ≤ 30

end KoreanLaw.ModularReactors
