import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 여수세계박람회 기념 및 사후활용에 관한 특별법 -/

namespace KoreanLaw.YeosuExpo

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«박람회 시설» : LegalTerm .yeosuExpo :=
  ⟨"박람회 시설", "제2조제1호", "“박람회 시설”이란 2012여수세계박람회(이하 “박람회”라 한다)의 개최 또는 사후활용을 위하여 해양박람회특구 내에 조성되었거나 조성되는 시설로서 대통령령으로 정하는 시설을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«박람회 사후활용» : LegalTerm .yeosuExpo :=
  ⟨"박람회 사후활용", "제2조제2호", "“박람회 사후활용”이란 박람회 개최 이후 박람회 정신과 성과를 계승ㆍ발전시키고, 박람회 시설을 효율적으로 관리(매각ㆍ임대 및 개발을 포함한다)하며, 박람회 관련 기념사업 등을 수행하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«해양박람회특구» : LegalTerm .yeosuExpo :=
  ⟨"해양박람회특구", "제2조제3호", "“해양박람회특구”란 박람회 사후활용을 효율적으로 추진하기 위하여 제15조제1항에 따라 지정ㆍ고시된 구역을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«여수선언» : LegalTerm .yeosuExpo :=
  ⟨"여수선언", "제2조제4호", "“여수선언”이란 기후변화ㆍ자원부족ㆍ식량난 등 지구 공동의 문제 해결과 녹색성장의 원천으로 바다를 재조명하고, 바다의 현명한 이용과 해양환경 보호를 위한 국제사회의 노력을 표명한 선언으로서 박람회에서 채택된 선언을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«여수프로젝트» : LegalTerm .yeosuExpo :=
  ⟨"여수프로젝트", "제2조제5호", "“여수프로젝트”란 여수선언의 정신에 따라 개발도상국의 해양문제 대처능력 향상을 지원하기 위한 국제협력 사업을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제14조제4항. 계획 변경 시 제1항부터 제3항 준용과 제2항 예외. -/
abbrev change (changed firstApplies thirdApplies secondApplies minorByDecree : Prop) : Prop :=
  (changed → firstApplies ∧ thirdApplies) ∧ (changed → (secondApplies ↔ ¬minorByDecree))

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제15조제3항. 해양박람회특구의 지정 중 ‘14일 이상’. -/
abbrev bound15p3 (days : Nat) : Prop :=
  days ≥ 14

/-- 제17조의2. 사업시행자의 변경 및 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조의2제1호. 사업시행자의 변경 및 취소 중 ‘2년 이내’. -/
abbrev bound17s2i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제17조의2제2호. 사업시행자의 변경 및 취소 중 ‘1년 이내’. -/
abbrev bound17s2i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제18조제2항. 실시계획의 승인 등 중 ‘14일 이상’. -/
abbrev bound18p2 (days : Nat) : Prop :=
  days ≥ 14

end KoreanLaw.YeosuExpo
