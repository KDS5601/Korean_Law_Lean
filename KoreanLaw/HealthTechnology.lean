import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 보건의료기술 진흥법 -/

namespace KoreanLaw.HealthTechnology

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«보건의료기술» : LegalTerm .healthTechnology :=
  ⟨"보건의료기술", "제2조제1항제1호", "\"보건의료기술\"이란 다음 각 목에 해당하는 것을 말한다.\n가. 의과학ㆍ치의학ㆍ한의학ㆍ의료공학 및 의료정보학 등에 관련되는 기술\n나. 의약품ㆍ의료기기ㆍ식품ㆍ화장품ㆍ한약 등의 개발 및 성능 향상에 관련되는 기술\n다. 그 밖에 인체의 건강과 생명의 유지ㆍ증진에 필요한 상품 및 서비스와 관련되는 보건ㆍ의료 관련 기술"⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«의약품» : LegalTerm .healthTechnology :=
  ⟨"의약품", "제2조제1항제2호", "\"의약품\"이란 「약사법」 제2조제4호 및 제7호에 규정된 것을 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«의료기기» : LegalTerm .healthTechnology :=
  ⟨"의료기기", "제2조제1항제3호", "\"의료기기\"란 「의료기기법」 제2조제1항에 규정된 것을 말한다."⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«식품» : LegalTerm .healthTechnology :=
  ⟨"식품", "제2조제1항제4호", "\"식품\"이란 「식품위생법」 제2조제1호에 규정된 것을 말한다."⟩

/-- 제2조제1항제5호. 정의 선언. -/
def «정의».«화장품» : LegalTerm .healthTechnology :=
  ⟨"화장품", "제2조제1항제5호", "\"화장품\"이란 「화장품법」 제2조제1호에 규정된 것을 말한다."⟩

/-- 제2조제1항제6호. 정의 선언. -/
def «정의».«한약» : LegalTerm .healthTechnology :=
  ⟨"한약", "제2조제1항제6호", "\"한약\"이란 「약사법」 제2조제5호 및 제6호에 규정된 것을 말한다."⟩

/-- 제2조제1항제7호. 정의 선언. -/
def «정의».«보건신기술» : LegalTerm .healthTechnology :=
  ⟨"보건신기술", "제2조제1항제7호", "\"보건신기술\"이란 국내에서 최초로 이루어진 기술개발의 성과나 기존 기술의 개량에 따른 새로운 보건의료기술로서 보건복지부장관이 인증한 것을 말한다."⟩

/-- 제2조제1항제8호. 정의 선언. -/
def «정의».«보건의료기술 연구개발사업» : LegalTerm .healthTechnology :=
  ⟨"보건의료기술 연구개발사업", "제2조제1항제8호", "\"보건의료기술 연구개발사업\"이란 보건의료기술의 연구ㆍ개발(다음 각 목의 법률에 따른 연구ㆍ개발을 포함한다)을 위하여 예산 또는 기금으로 지원하는 사업을 말한다.\n가. 「화장품법」\n나. 「암관리법」\n다. 「한의약 육성법」\n라. 「의료기기법」\n마. 「건강검진기본법」\n바. 「감염병의 예방 및 관리에 관한 법률」\n사. 「치매관리법」\n아. 「식품안전기본법」\n자. 「약사법」\n차. 「마약류 관리에 관한 법률」\n카. 「천연물신약 연구개발 촉진법」"⟩

/-- 제2조제1항제9호. 정의 선언. -/
def «정의».«산병연협력» : LegalTerm .healthTechnology :=
  ⟨"산병연협력", "제2조제1항제9호", "\"산병연협력\"이란 국가와 지방자치단체, 산업체, 사업자단체, 직능단체, 병원, 연구기관이 상호 협력하여 행하는 다음 각 목의 활동을 말한다.\n가. 보건의료분야의 새로운 지식ㆍ기술의 창출 및 확산을 위한 연구개발ㆍ사업화\n나. 산업체, 사업자단체, 직능단체(이하 \"산업체등\"이라 한다)로의 보건의료기술 이전과 산업자문\n다. 보건의료분야의 인력, 시설ㆍ장비, 연구개발 정보 등 유형ㆍ무형의 보유자원 공동 활용 등"⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«보건의료기술정책심의위원회» : Institution .healthTechnology :=
  ⟨"보건의료기술정책심의위원회", "제6조제1항", .required, "보건의료기술 진흥을 위한 시책의 수립 등 보건의료기술에 관한 중요 사항을 심의하기 위하여 보건복지부장관 소속으로 보건의료기술정책심의위원회(이하 \"위원회\"라 한다)를 둔다."⟩

/-- 제19조제1항. 설치 선언. -/
def «설치».«한국보건의료연구원» : Institution .healthTechnology :=
  ⟨"한국보건의료연구원", "제19조제1항", .required, "보건의료기술 및 이를 이용하여 생산한 제품(식품 및 화장품에 관한 기술 및 그 제품은 제외한다. 이하 같다)에 대한 분석 및 평가를 위하여 한국보건의료연구원을 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조의2. 다른 법률과의 관계 중 다른 법률의 특별 규정이 없는 경우. -/
abbrev application2s2 (withinScope specialRule applies : Prop) : Prop :=
  withinScope ∧ ¬specialRule → applies

/-- 제4조제1항. 보건의료기술육성기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제3항. 보건의료기술육성기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems4p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제8조의2제3항. 보건신기술 인증표시의 사용 등 중 ‘매년’의 주기. -/
abbrev annual8s2p3 (years : Nat) : Prop :=
  years = 1

/-- 제9조제1항. 보건신기술 인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제3항. 연구중심병원의 인증 등 중 ‘3년마다’. -/
abbrev cycle15p3 (years : Nat) : Prop :=
  years = 3

/-- 제15조의2제1항. 연구중심병원의 인증 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조의2제2항. 연구중심병원의 인증 취소 중 ‘1년 이내’. -/
abbrev bound15s2p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제16조제1호. 연구중심병원의 책무 중 ‘3년마다’. -/
abbrev cycle16i1 (years : Nat) : Prop :=
  years = 3

/-- 제20조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems20p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제23조제1항. 임원 중 ‘15명 이내’. -/
abbrev bound23p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제23조제3항. 임원 중 ‘2명 이내’. -/
abbrev bound23p3 (people : Nat) : Prop :=
  people ≤ 2

/-- 제28조의13제3항. 산병연협력계약 중 각 호의 결합(모두). -/
abbrev allItems28s13p3 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제28조의14제5항. 지식재산권의 취득ㆍ관리 중 각 호의 결합(모두). -/
abbrev allItems28s14p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제28조의17제1항. 임원 중 ‘11명 이내’. -/
abbrev bound28s17p1 (people : Nat) : Prop :=
  people ≤ 11

/-- 제28조의17제3항. 임원 중 ‘2명 이내’. -/
abbrev bound28s17p3 (people : Nat) : Prop :=
  people ≤ 2

/-- 제29조. 벌칙 중 ‘2년 이하’. -/
abbrev bound29 (years : Nat) : Prop :=
  years ≤ 2

/-- 제29조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount29 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제30조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount30p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제30조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제30조제2항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount30p2 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.HealthTechnology
