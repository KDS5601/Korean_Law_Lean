import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국가전략기술 육성에 관한 특별법 -/

namespace KoreanLaw.StrategicTechnology

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«국가전략기술» : LegalTerm .strategicTechnology :=
  ⟨"국가전략기술", "제2조제1호", "\"국가전략기술\"이란 외교ㆍ안보 측면의 전략적 중요성이 인정되고 국민경제 및 연관 산업에 미치는 영향이 크며 신기술ㆍ신산업 창출 등 미래 혁신의 기반이 되는 기술로서 제8조제1항에 따라 선정된 기술을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«기술육성주체» : LegalTerm .strategicTechnology :=
  ⟨"기술육성주체", "제2조제2호", "\"기술육성주체\"란 국가전략기술을 연구ㆍ관리ㆍ보유하거나 관련 사업을 경영하는 자로서 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 국가전략기술 관련 사업을 경영하는 사업자\n나. 「과학기술분야 정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률」에 따라 설립된 과학기술분야 정부출연연구기관\n다. 「특정연구기관 육성법」 제2조에 따른 특정연구기관\n라. 국공립연구기관\n마. 「산업기술혁신 촉진법」 제42조에 따른 전문생산기술연구소\n바. 「고등교육법」 제2조에 따른 학교, 같은 법 제29조에 따른 대학원 및 같은 법 제30조에 따른 대학원대학\n사. 「한국과학기술원법」에 따른 한국과학기술원, 「광주과학기술원법」에 따른 광주과학기술원, 「대구경북과학기술원법」에 따른 대구경북과학기술원 및 「울산과학기술원법」에 따른 울산과학기술원\n아. 「국립대학병원 설치법」에 따른 국립대학병원, 「국립대학치과병원 설치법」에 따른 국립대학치과병원, 「서울대학교병원 설치법」에 따른 서울대학교병원 및 「서울대학교치과병원 설치법」에 따른 서울대학교치과병원\n자. 그 밖에 대통령령으로 정하는 기관이나 단체 또는 사업자"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«국가전략기술 연구개발사업» : LegalTerm .strategicTechnology :=
  ⟨"국가전략기술 연구개발사업", "제2조제3호", "\"국가전략기술 연구개발사업\"이란 중앙행정기관이 법령에 근거하여 국가전략기술과 관련된 연구개발을 위하여 예산 또는 기금으로 지원하는 사업으로서 제11조제1항에 따라 지정된 사업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«국가전략기술 연구개발과제» : LegalTerm .strategicTechnology :=
  ⟨"국가전략기술 연구개발과제", "제2조제4호", "\"국가전략기술 연구개발과제\"란 국가전략기술 연구개발사업을 추진하기 위하여 소관 중앙행정기관의 장이 정하는 과제를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 국가전략기술 육성 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제7조제1항. 시행계획의 수립 중 ‘매년’의 주기. -/
abbrev annual7p1 (years : Nat) : Prop :=
  years = 1

/-- 제7조제3항. 시행계획의 수립 중 ‘매년’의 주기. -/
abbrev annual7p3 (years : Nat) : Prop :=
  years = 1

/-- 제8조제4항. 국가전략기술의 선정ㆍ관리 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제3항. 국가전략기술 정책지원기관의 지정ㆍ운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제8항. 국가전략기술 연구개발성과의 확산 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p8 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제2항. 국가전략기술 관련 현황의 조사ㆍ분석 등 중 ‘매년’의 주기. -/
abbrev annual15p2 (years : Nat) : Prop :=
  years = 1

/-- 제18조제4항. 국가전략기술 특화연구소 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제7항. 국가전략기술 분야 인력양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제7항제3호. 국가전략기술 분야 인력양성 중 ‘1년 이상’. -/
abbrev bound23p7i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제25조제4항. 국가전략기술 특화교육기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제4항제2호. 국가전략기술 특화교육기관 중 ‘3개월 이상’. -/
abbrev bound25p4i2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제25조제4항제3호. 국가전략기술 특화교육기관 중 ‘1년 이상’. -/
abbrev bound25p4i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제26조제2항. 해외 우수 인력의 유치 등 중 각 호의 결합(모두). -/
abbrev allItems26p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

end KoreanLaw.StrategicTechnology
