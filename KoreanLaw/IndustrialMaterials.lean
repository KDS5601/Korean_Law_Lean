import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 소재ㆍ부품ㆍ장비산업 경쟁력 강화 및 공급망 안정화를 위한 특별조치법 -/

namespace KoreanLaw.IndustrialMaterials

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«소재ㆍ부품» : LegalTerm .industrialMaterials :=
  ⟨"소재ㆍ부품", "제2조제1호", "“소재ㆍ부품”이란 상품의 제조에 사용되는 원재료 또는 중간생산물로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«장비» : LegalTerm .industrialMaterials :=
  ⟨"장비", "제2조제2호", "“장비”란 소재ㆍ부품을 생산하거나 소재ㆍ부품을 사용하여 제품을 생산하는 장치 또는 설비로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«핵심전략기술» : LegalTerm .industrialMaterials :=
  ⟨"핵심전략기술", "제2조제3호", "“핵심전략기술”이란 소재ㆍ부품ㆍ장비 중 산업 가치사슬에서 원활한 생산과 투자 활동을 위하여 핵심적 기능을 하는 기술로서 제12조에 따라 선정된 기술을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«특화선도기업» : LegalTerm .industrialMaterials :=
  ⟨"특화선도기업", "제2조제4호", "“특화선도기업”이란 핵심전략기술과 관련한 기술적 역량과 생산능력을 갖춘 기업이거나 성장이 유망한 기업으로서 제13조에 따라 선정된 기업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«전문기업» : LegalTerm .industrialMaterials :=
  ⟨"전문기업", "제2조제5호", "“전문기업”이란 소재ㆍ부품 또는 장비의 개발ㆍ제조를 주된 사업으로 영위하는 기업으로서 제14조에 따라 확인을 받은 기업을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«전문투자조합» : LegalTerm .industrialMaterials :=
  ⟨"전문투자조합", "제2조제6호", "“전문투자조합”이란 특화선도기업 등에 투자하고 그 성과를 배분하는 것을 주된 목적으로 하는 조합으로서 제18조에 따라 등록한 조합을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«신뢰성» : LegalTerm .industrialMaterials :=
  ⟨"신뢰성", "제2조제7호", "“신뢰성”이란 소재ㆍ부품ㆍ장비의 품질ㆍ성능 등이 일정한 조건하에서 일정한 기간에 요구되는 수준을 갖추고 있는 것을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«실증기반» : LegalTerm .industrialMaterials :=
  ⟨"실증기반", "제2조제8호", "“실증기반”이란 소재ㆍ부품ㆍ장비의 실증시험, 신뢰성평가, 성능검증 등에 필요한 시설ㆍ설비 기반을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«협력모델» : LegalTerm .industrialMaterials :=
  ⟨"협력모델", "제2조제9호", "“협력모델”이란 소재ㆍ부품ㆍ장비분야에서 수요기업 사이 또는 공급기업 사이의 수평적 협력, 수요ㆍ공급기업 사이의 수직적 협력 등 참여하는 기업 간에 상호이익을 위하여 구축한 협력체계를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«상생모델» : LegalTerm .industrialMaterials :=
  ⟨"상생모델", "제2조제10호", "“상생모델”이란 제9호의 협력모델 중 대기업과 중소기업 간에 상호이익을 위하여 구축한 분업적 협력체계를 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«소재ㆍ부품ㆍ장비산업 공급망안정품목» : LegalTerm .industrialMaterials :=
  ⟨"소재ㆍ부품ㆍ장비산업 공급망안정품목", "제2조제11호", "“소재ㆍ부품ㆍ장비산업 공급망안정품목”(이하 “공급망안정품목”이라 한다)이란 소재ㆍ부품ㆍ장비 중 해외 특정국에 대한 수입 의존도가 높거나 국내경제에 미치는 영향이 큰 품목으로 제12조의2에 따라 선정된 품목을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«소재ㆍ부품ㆍ장비산업 공급망안정사업» : LegalTerm .industrialMaterials :=
  ⟨"소재ㆍ부품ㆍ장비산업 공급망안정사업", "제2조제12호", "“소재ㆍ부품ㆍ장비산업 공급망안정사업”(이하 “공급망안정사업”이라 한다)이란 기업이 공급망안정품목의 공급망 안정화를 목적으로 추진하는 사업을 말한다."⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«소재ㆍ부품ㆍ장비 경쟁력강화위원회» : Institution .industrialMaterials :=
  ⟨"소재ㆍ부품ㆍ장비 경쟁력강화위원회", "제8조제1항", .required, "소재ㆍ부품ㆍ장비산업의 경쟁력에 관한 다음 각 호의 사항을 심의ㆍ조정하기 위하여 대통령 소속으로 소재ㆍ부품ㆍ장비 경쟁력강화위원회(이하 “경쟁력위원회”라 한다)를 둔다.\n1. 제5조에 따른 기본계획 수립\n2. 제6조에 따른 시행계획 수립 및 추진실적의 평가\n3. 소재ㆍ부품ㆍ장비 관련 중장기 전망 분석 및 국가비전 수립\n4. 새로운 소재ㆍ부품ㆍ장비의 수요를 유발하는 대규모 사업의 실시에 따른 소재ㆍ부품ㆍ장비의 개발 및 공급대책\n5. 소재ㆍ부품ㆍ장비분야의 경쟁력 혁신과 관련된 제도의 도입ㆍ변경\n6. 소재ㆍ부품ㆍ장비분야 발전시책에 관한 관계 중앙행정기관간의 업무의 조정\n7. 소재ㆍ부품ㆍ장비 관련 기업 간 협력모델 검토 및 승인\n8. 소재ㆍ부품ㆍ장비 관련 수급안정 및 실증ㆍ성능검증ㆍ생산 지원\n9. 소재ㆍ부품ㆍ장비 관련 기술ㆍ예산ㆍ자금ㆍ인력ㆍ입지 등 규제ㆍ제도개선의 부처 간 조율 및 종합 전략 수립\n10. 소재ㆍ부품ㆍ장비 핵심전략기술의 선정ㆍ관리\n11. 소재ㆍ부품ㆍ장비산업 투자활성화를 위한 전략수립 및 관계 행정기관간의 조율\n11의2. 제23조의4제4항에 따른 규제개선 등의 검토\n11의3. 공급망안정품목의 선정에 관한 기본방향\n12. 그 밖에 소재ㆍ부품ㆍ장비산업의 경쟁력 강화와 관련된 사항으로서 위원장이 필요하다고 인정하는 사항"⟩

/-- 제8조제4항. 설치 선언. -/
def «설치».«특별위원회» : Institution .industrialMaterials :=
  ⟨"특별위원회", "제8조제4항", .optional, "경쟁력위원회는 위원회의 업무를 전문적으로 수행하기 위하여 필요한 경우 경쟁력위원회의 위원 또는 외부 전문가로 구성되는 분야별 전문위원회를 둘 수 있으며, 소재ㆍ부품ㆍ장비의 경쟁력 강화 정책과 관련한 특정한 현안사항을 논의하기 위하여 필요한 경우 경쟁력위원회의 위원 또는 외부 전문가로 구성되는 다음 각 호의 특별위원회를 둘 수 있다.\n1. 공급망 위기대응 특별위원회\n2. 그 밖에 위원장이 필요하다고 인정하는 특별위원회"⟩

/-- 제9조제2항. 설치 선언. -/
def «설치».«수급대응지원센터» : Institution .industrialMaterials :=
  ⟨"수급대응지원센터", "제9조제2항", .optional, "추진단은 소재ㆍ부품ㆍ장비의 수급에 대한 긴급한 지원이 필요한 경우 수급대응지원센터를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제2항. 경쟁력위원회 위원장ㆍ부위원장 포함 구성. -/
abbrev composition (members chairs viceChairs : Nat) : Prop :=
  chairs = 1 ∧ viceChairs = 1 ∧ 2 ≤ members ∧ members ≤ 30

/-- 제39조제3항. 소재ㆍ부품ㆍ장비 기술인력의 수급동향조사. 해당 자료요청을 받은 자의 이행 의무와 특별한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제3항. 소재ㆍ부품ㆍ장비산업 경쟁력강화 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제6조제1항. 소재ㆍ부품ㆍ장비산업 경쟁력강화 시행계획의 수립 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제8조제2항. 소재ㆍ부품ㆍ장비 경쟁력강화위원회 중 ‘30명 이내’. -/
abbrev bound8p2 (people : Nat) : Prop :=
  people ≤ 30

/-- 제10조제1항. 긴급수급안정화를 위한 조정 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제11조제4항. 소재ㆍ부품ㆍ장비 관련 자료 제출 등의 요구 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제12조제4항. 핵심전략기술의 선정 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation12p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제14조제1항. 전문기업 여부에 대한 확인 중 각 호의 결합(모두). -/
abbrev allItems14p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제17조제1항. 특화선도기업등 선정 또는 확인의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제18조제1항. 소재ㆍ부품ㆍ장비 전문투자조합 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제19조제1항. 특화선도기업등에 대한 기금의 투자 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조의2제2항. 소재ㆍ부품ㆍ장비 공급망 조기경보시스템의 운영 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation23s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제23조의3제1항. 소재ㆍ부품ㆍ장비산업 공급망센터의 지정 등 중 각 호의 결합(모두). -/
abbrev allItems23s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제23조의3제4항. 소재ㆍ부품ㆍ장비산업 공급망센터의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s3p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제2항. 소재ㆍ부품ㆍ장비 기술개발사업의 실시 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제29조제4항. 융합혁신지원단의 지원사업 중 ‘매년’의 주기. -/
abbrev annual29p4 (years : Nat) : Prop :=
  years = 1

/-- 제34조제2항. 신뢰성인증기관의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조제2항. 소재개발 촉진을 위한 조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제37조의2제1항. 희소금속산업 경쟁력 강화시책의 마련 등 중 ‘5년마다’. -/
abbrev cycle37s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제37조의2제2항. 희소금속산업 경쟁력 강화시책의 마련 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation37s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제37조의3제4항. 국가희소금속센터의 지정ㆍ운영 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem37s3p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조제3항. 소재ㆍ부품ㆍ장비 기술인력의 수급동향조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation39p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제41조제2항. 계약에 의한 직업교육훈련과정 등의 설치 지원 중 ‘매년’의 주기. -/
abbrev annual41p2 (years : Nat) : Prop :=
  years = 1

/-- 제43조제1항. 전문인력 양성기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제46조. 특화단지의 지정 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem46 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제47조제2항. 특화단지육성시책 중 각 호의 결합(모두). -/
abbrev allItems47p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13

/-- 제51조제2항. 규제개선의 신청 등 중 ‘15일 이내’. -/
abbrev bound51p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제51조제3항. 규제개선의 신청 등 중 ‘45일 이내’. -/
abbrev bound51p3 (days : Nat) : Prop :=
  days ≤ 45

/-- 제51조제3항. 규제개선의 신청 등 중 ‘30일 이내’. -/
abbrev bound51p3n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제52조제3항. 규제개선 관리 및 감독 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제56조. 주식매수선택권에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem56 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제57조제1항. 교육공무원 등의 휴직에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제57조제2항. 교육공무원 등의 휴직에 관한 특례 중 ‘3년 이내’. -/
abbrev bound57p2 (years : Nat) : Prop :=
  years ≤ 3

end KoreanLaw.IndustrialMaterials
