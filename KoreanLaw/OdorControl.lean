import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 악취방지법 -/

namespace KoreanLaw.OdorControl

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«악취» : LegalTerm .odorControl :=
  ⟨"악취", "제2조제1호", "“악취”란 황화수소, 메르캅탄류, 아민류, 그 밖에 자극성이 있는 물질이 사람의 후각을 자극하여 불쾌감과 혐오감을 주는 냄새를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«지정악취물질» : LegalTerm .odorControl :=
  ⟨"지정악취물질", "제2조제2호", "“지정악취물질”이란 악취의 원인이 되는 물질로서 기후에너지환경부령으로 정하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«악취배출시설» : LegalTerm .odorControl :=
  ⟨"악취배출시설", "제2조제3호", "“악취배출시설”이란 악취를 유발하는 시설, 기계, 기구, 그 밖의 것으로서 기후에너지환경부장관이 관계 중앙행정기관의 장과 협의하여 기후에너지환경부령으로 정하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«복합악취» : LegalTerm .odorControl :=
  ⟨"복합악취", "제2조제4호", "“복합악취”란 두 가지 이상의 악취물질이 함께 작용하여 사람의 후각을 자극하여 불쾌감과 혐오감을 주는 냄새를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«신고대상시설» : LegalTerm .odorControl :=
  ⟨"신고대상시설", "제2조제5호", "“신고대상시설”이란 다음 각 목의 어느 하나에 해당하는 시설을 말한다.\n가. 제8조제1항 또는 제5항에 따라 신고하여야 하는 악취배출시설\n나. 제8조의2제2항에 따라 신고하여야 하는 악취배출시설"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제13조제1항. 시도지사 또는 대도시장의 미신고 시설 사용중지 명령과 타법상 입지 금지 시 폐쇄 명령. -/
abbrev unreportedFacility (installedOrOperated unreported prohibitedLocation suspension closure :
    Prop) : Prop :=
  (installedOrOperated ∧ unreported ∧ ¬prohibitedLocation → suspension) ∧
    (installedOrOperated ∧ unreported ∧ prohibitedLocation → closure)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제4항. 국가ㆍ지방자치단체 및 국민의 책무 중 ‘10년마다’. -/
abbrev cycle3p4 (years : Nat) : Prop :=
  years = 10

/-- 제4조제2항. 악취실태조사 중 ‘매년’의 주기. -/
abbrev annual4p2 (years : Nat) : Prop :=
  years = 1

/-- 제6조제1항. 악취관리지역의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제1항제1호. 악취관리지역의 지정 중 ‘1년 이상’. -/
abbrev bound6p1i1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제6조제8항. 악취관리지역의 지정 중 ‘1년 이내’. -/
abbrev bound6p8 (years : Nat) : Prop :=
  years ≤ 1

/-- 제8조제5항. 악취관리지역의 악취배출시설 설치신고 등 중 ‘6개월 이내’. -/
abbrev bound8p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제8조제5항. 악취관리지역의 악취배출시설 설치신고 등 중 ‘1년 이내’. -/
abbrev bound8p5n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제8조의2제1항. 악취관리지역 외의 지역에서의 악취배출시설 신고 등 중 ‘1년 이상’. -/
abbrev bound8s2p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제8조의2제1항. 악취관리지역 외의 지역에서의 악취배출시설 신고 등 중 ‘3회 이상’. -/
abbrev bound8s2p1n2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제8조의2제2항. 악취관리지역 외의 지역에서의 악취배출시설 신고 등 중 ‘6개월 이내’. -/
abbrev bound8s2p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제8조의2제3항. 악취관리지역 외의 지역에서의 악취배출시설 신고 등 중 ‘1년 이내’. -/
abbrev bound8s2p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제9조제2항. 권리ㆍ의무의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제1항. 조업정지명령 중 ‘2년 이내’. -/
abbrev bound11p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제12조제1항. 과징금처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제12조제1항. 과징금처분 중 ‘1억원 이하’(원 단위). -/
abbrev amount12p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제16조의2제1항. 기술진단 등 중 ‘5년마다’. -/
abbrev cycle16s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제16조의4제3호. 기술진단전문기관 등의 준수사항 중 ‘30일 이내’. -/
abbrev bound16s4i3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제16조의5. 기술진단전문기관 등록의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제16조의6제1항. 기술진단전문기관의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s6p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제16조의6제1항. 기술진단전문기관의 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound16s6p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제16조의6제1항제2호. 기술진단전문기관의 등록취소 등 중 ‘1년 이내’. -/
abbrev bound16s6p1i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제16조의6제1항제2호. 기술진단전문기관의 등록취소 등 중 ‘1년 이상’. -/
abbrev bound16s6p1i2n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제16조의6제1항제6호. 기술진단전문기관의 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound16s6p1i6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제19조제1항. 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제1항. 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound19p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제20조. 관계 기관의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation20 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제22조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem22 (item1 item2 item2s2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3

/-- 제26조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem26 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조. 벌칙 중 ‘3년 이하’. -/
abbrev bound26 (years : Nat) : Prop :=
  years ≤ 3

/-- 제26조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount26 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제27조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조. 벌칙 중 ‘1년 이하’. -/
abbrev bound27 (years : Nat) : Prop :=
  years ≤ 1

/-- 제27조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount27 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제28조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount28 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제29조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare29 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제30조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제30조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount30p1 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제30조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount30p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.OdorControl
