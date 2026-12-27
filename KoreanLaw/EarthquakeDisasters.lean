import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지진ㆍ화산재해대책법 -/

namespace KoreanLaw.EarthquakeDisasters

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«지진재해» : LegalTerm .earthquakeDisasters :=
  ⟨"지진재해", "제2조제1호", "\"지진재해\"는 「재난 및 안전 관리기본법」 제3조제1호가목에 따른 지진 또는 지진해일로 인하여 발생하는 피해로서 지진동(地震動 : 지진으로 일어나는 지면의 진동)에 의한 직접 피해 및 화재, 폭발, 그 밖의 현상에 따라 발생되는 재해를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«화산재해» : LegalTerm .earthquakeDisasters :=
  ⟨"화산재해", "제2조제2호", "\"화산재해\"는 「재난 및 안전관리 기본법」 제3조제1호가목에 따른 화산활동으로 인하여 발생하는 피해로서 화산재, 화쇄류, 화산이류, 화산가스, 용암, 화산성 지진ㆍ홍수 등에 의한 직접 피해 및 그로 인한 화재, 폭발, 그 밖의 현상에 따라 발생하는 재해를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«지진방재» : LegalTerm .earthquakeDisasters :=
  ⟨"지진방재", "제2조제3호", "\"지진방재\"는 지진재해의 발생을 방지하고 지진재해가 발생한 경우 피해를 줄이기 위하여 조치하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«화산방재» : LegalTerm .earthquakeDisasters :=
  ⟨"화산방재", "제2조제4호", "\"화산방재\"는 화산재해의 발생을 방지하고 화산재해가 발생한 경우 피해를 줄이기 위하여 조치하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«지진위험도» : LegalTerm .earthquakeDisasters :=
  ⟨"지진위험도", "제2조제5호", "\"지진위험도(地震危險度)\"는 내진설계(耐震設計)의 기초가 되는 지진구역을 설정하기 위하여 과거의 지진기록과 지질 및 지반특성 등을 종합적으로 분석하여 산정한 지진의 위험정도를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«지진가속도계측» : LegalTerm .earthquakeDisasters :=
  ⟨"지진가속도계측", "제2조제6호", "\"지진가속도계측\"은 지진가속도계를 이용하여 각종 구조물과 기기 등(이하 \"시설물\"이라 한다)을 설치하거나 관리하는 자가 시설물이 지진으로 인한 외부적인 힘에 반응하여 움직이는 특성[이하 \"지진거동특성(地震擧動特性)\"이라 한다]을 감지하는 행위를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«내진보강» : LegalTerm .earthquakeDisasters :=
  ⟨"내진보강", "제2조제7호", "\"내진보강\"은 지진으로부터 각종 시설물이 견딜 수 있는 성능을 향상시키는 일체의 행위를 말한다."⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«지진ㆍ지진해일 및 화산활동 관측기관협의회» : Institution .earthquakeDisasters :=
  ⟨"지진ㆍ지진해일 및 화산활동 관측기관협의회", "제9조제1항", .optional, "기상청장은 지진ㆍ지진해일 및 화산활동 관측망 운영, 관측기관 간의 협력 강화, 제5조에 따른 지진ㆍ지진해일 또는 화산활동의 관측시설 및 관측장비 설치, 관측결과등의 공유와 통보 등에 필요한 업무협조를 위하여 관측기관이 참여하는 지진ㆍ지진해일 및 화산활동 관측기관협의회(이하 \"관측기관협의회\"라 한다)를 설치할 수 있다."⟩

/-- 제9조의3제1항. 설치 선언. -/
def «설치».«지진ㆍ화산방재정책위원회» : Institution .earthquakeDisasters :=
  ⟨"지진ㆍ화산방재정책위원회", "제9조의3제1항", .required, "지진ㆍ화산방재정책에 대한 다음 각 호의 사항을 심의하기 위하여 행정안전부장관 소속으로 지진ㆍ화산방재정책위원회(이하 이 조에서 \"위원회\"라 한다)를 둔다.\n1. 종합계획\n2. 제14조제4항의 국가 내진성능의 목표와 내진설계기준 공통적용사항\n3. 제15조의 기존시설물 내진보강기본계획\n4. 그 밖에 지진ㆍ화산방재정책과 관련된 사항으로서 대통령령으로 정하는 사항"⟩

/-- 제9조의3제4항. 설치 선언. -/
def «설치».«전문위원회» : Institution .earthquakeDisasters :=
  ⟨"전문위원회", "제9조의3제4항", .optional, "위원회의 업무를 효율적으로 수행하기 위하여 위원회의 위원과 외부 전문가로 구성되는 분야별 전문위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 지진ㆍ지진해일 또는 화산활동의 관측시설 설치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제5조제3항. 지진ㆍ지진해일 또는 화산활동의 관측시설 설치 등 중 각 호의 결합(모두). -/
abbrev allItems5p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제6조의4제1항. 성능검사기관의 지정 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s4p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제6조의4제1항. 성능검사기관의 지정 취소 중 ‘1년 이내’. -/
abbrev bound6s4p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제7조제2항. 지진가속도계측과 관리 등 중 ‘매년’의 주기. -/
abbrev annual7p2 (years : Nat) : Prop :=
  years = 1

/-- 제9조의2제1항. 지진방재종합계획의 수립ㆍ추진 등 중 ‘5년마다’. -/
abbrev cycle9s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제9조의3제3항. 지진ㆍ화산방재정책위원회 및 전문위원회 중 ‘20명 이내’. -/
abbrev bound9s3p3 (people : Nat) : Prop :=
  people ≤ 20

/-- 제10조의2제3항. 지진해일 대비 주민대피계획 수립 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조제2항. 국가지진위험지도의 제작ㆍ활용 등 중 ‘5년마다’. -/
abbrev cycle12p2 (years : Nat) : Prop :=
  years = 5

/-- 제13조제2항. 지질ㆍ지반조사 자료 축적ㆍ관리 등 중 각 호의 결합(모두). -/
abbrev allItems13p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제15조제1항. 기존 시설물의 내진보강기본계획 수립 등 중 ‘5년마다’. -/
abbrev cycle15p1 (years : Nat) : Prop :=
  years = 5

/-- 제15조제2항. 기존 시설물의 내진보강기본계획 수립 등 중 각 호의 결합(모두). -/
abbrev allItems15p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제16조의3제5항. 지진안전 시설물의 인증 및 인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s3p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조의4제2항. 지진안전 시설물의 인증기관의 지정 및 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s4p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제16조의4제2항제3호. 지진안전 시설물의 인증기관의 지정 및 지정취소 중 ‘2년 이상’. -/
abbrev bound16s4p2i3 (years : Nat) : Prop :=
  years ≥ 2

/-- 제19조. 긴급지원체계의 구축 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조제1항. 토지에의 출입 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조의2. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem26s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조. 벌칙 중 ‘200만원 이하’(원 단위). -/
abbrev amount28 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제29조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제29조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount29p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.EarthquakeDisasters
