import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 자원의 절약과 재활용촉진에 관한 법률 -/

namespace KoreanLaw.Recycling

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제2호. 정의 선언. -/
def «정의».«재활용가능자원» : LegalTerm .recycling :=
  ⟨"재활용가능자원", "제2조제2호", "“재활용가능자원”이란 사용되었거나 사용되지 아니하고 버려진 후 수거(收去)된 물건과 부산물(副産物) 중 재사용ㆍ재생이용할 수 있는 것[회수할 수 있는 에너지와 폐열(廢熱)을 포함하되, 방사성물질과 방사성물질로 오염된 물질은 제외한다]을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«부산물» : LegalTerm .recycling :=
  ⟨"부산물", "제2조제3호", "“부산물”이란 제품의 제조ㆍ가공ㆍ수리ㆍ판매나 에너지의 공급 또는 토목ㆍ건축공사에서 부수적으로 생겨난 물건을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«지정부산물» : LegalTerm .recycling :=
  ⟨"지정부산물", "제2조제4호", "“지정부산물”이란 부산물 중 그 전부 또는 일부를 재활용하는 것이 그 자원을 효율적으로 이용하는데 특히 필요한 것으로서 대통령령으로 정하는 부산물을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«재활용» : LegalTerm .recycling :=
  ⟨"재활용", "제2조제5호", "“재활용”이란 「폐기물관리법」 제2조제7호에 따른 재활용을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«재사용» : LegalTerm .recycling :=
  ⟨"재사용", "제2조제6호", "“재사용”이란 재활용가능자원을 그대로 또는 고쳐서 다시 쓰거나 생산활동에 다시 사용할 수 있도록 하는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«재생이용» : LegalTerm .recycling :=
  ⟨"재생이용", "제2조제7호", "“재생이용”이란 재활용가능자원의 전부 또는 일부를 원료(原料)로 다시 사용하거나 다시 사용할 수 있도록 하는 것을 말한다."⟩

/-- 제2조제7호의2. 정의 선언. -/
def «정의».«재생원료» : LegalTerm .recycling :=
  ⟨"재생원료", "제2조제7호의2", "“재생원료”란 재활용가능자원의 전부 또는 일부를 재생이용한 원료로서 기후에너지환경부령으로 정하는 것을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«에너지회수» : LegalTerm .recycling :=
  ⟨"에너지회수", "제2조제8호", "“에너지회수”란 재활용가능자원으로부터 「폐기물관리법」 제2조제7호나목에 따른 기준(이하 “에너지회수기준”이라 한다)에 따라 에너지를 회수(回收)하거나 에너지를 회수할 수 있는 물질로 전환시키는 것을 말한다."⟩

/-- 제2조제8호의2. 정의 선언. -/
def «정의».«폐자원에너지» : LegalTerm .recycling :=
  ⟨"폐자원에너지", "제2조제8호의2", "“폐자원에너지”란 고형연료제품, 폐기물합성가스 등 폐기물로부터 회수된 에너지 또는 에너지를 회수할 수 있도록 전환된 물질로서 기후에너지환경부령으로 정하는 것을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«재활용제품» : LegalTerm .recycling :=
  ⟨"재활용제품", "제2조제9호", "“재활용제품”이란 재활용가능자원을 이용하여 만든 제품으로서 기후에너지환경부령으로 정하는 제품을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«재활용시설» : LegalTerm .recycling :=
  ⟨"재활용시설", "제2조제10호", "“재활용시설”이란 재활용가능자원이나 재활용제품을 제조, 가공, 조립, 정비, 수집, 운반, 보관하는 데에 사용되는 장치ㆍ장비ㆍ설비 등으로서 기후에너지환경부령으로 정하는 것을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«재활용산업» : LegalTerm .recycling :=
  ⟨"재활용산업", "제2조제11호", "“재활용산업”이란 재활용가능자원이나 재활용제품을 제조, 가공, 조립, 정비, 수집, 운반, 보관하거나 재활용기술을 연구ㆍ개발하는 산업으로서 대통령령으로 정하는 업종(業種)을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«폐기물» : LegalTerm .recycling :=
  ⟨"폐기물", "제2조제12호", "“폐기물”이란 「폐기물관리법」 제2조제1호에 따른 폐기물을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«대형폐기물» : LegalTerm .recycling :=
  ⟨"대형폐기물", "제2조제13호", "“대형폐기물”이란 가정이나 사업장 등에서 배출되는 가구ㆍ가전제품 등 개별적으로 계량(計量)을 할 수 있고 품명(品名)을 알아볼 수 있는 물질로서 대통령령으로 정하는 폐기물을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«포장재» : LegalTerm .recycling :=
  ⟨"포장재", "제2조제14호", "“포장재”란 제품의 수송, 보관, 취급, 사용 등의 과정에서 제품의 가치ㆍ상태를 보호하거나 품질을 보전하기 위한 목적으로 제품의 포장에 사용된 재료나 용기 등을 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«1회용품» : LegalTerm .recycling :=
  ⟨"1회용품", "제2조제15호", "“1회용품”이란 같은 용도에 한 번 사용하도록 만들어진 제품으로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«생분해성수지제품» : LegalTerm .recycling :=
  ⟨"생분해성수지제품", "제2조제16호", "“생분해성수지제품”이란 「환경기술 및 환경산업 지원법」 제17조에 따라 환경표지(環境標識) 인증을 받았거나 대상제품별 인증기준에 맞는 제품으로서 기후에너지환경부령으로 정하는 제품을 말한다."⟩

/-- 제2조제17호. 정의 선언. -/
def «정의».«재질ㆍ구조개선 대상제품» : LegalTerm .recycling :=
  ⟨"재질ㆍ구조개선 대상제품", "제2조제17호", "“재질ㆍ구조개선 대상제품”이란 사용되었거나 사용되지 아니하고 버려진 후 수거되어 그 전부 또는 일부를 재활용하는 것이 그 자원을 효율적으로 이용하는 데에 특히 필요하고, 쉽게 재활용할 수 있도록 제품의 구조나 재질을 개선할 필요가 있는 제품으로서 대통령령으로 정하는 제품을 말한다."⟩

/-- 제15조의5제1항. 설치 선언. -/
def «설치».«자원순환보증금관리위원회» : Institution .recycling :=
  ⟨"자원순환보증금관리위원회", "제15조의5제1항", .required, "자원순환보증금 및 취급수수료ㆍ처리지원금의 부과ㆍ지급, 미반환보증금의 운용 등 자원순환보증금관리에 관한 사항을 협의ㆍ조정하기 위하여 기후에너지환경부에 자원순환보증금관리위원회(이하 이 조에서 “위원회”라 한다)를 둔다."⟩

/-- 제25조의15제1항. 설치 선언. -/
def «설치».«폐자원에너지센터» : Institution .recycling :=
  ⟨"폐자원에너지센터", "제25조의15제1항", .optional, "기후에너지환경부장관은 폐자원에너지 이용 활성화 및 고형연료제품 품질관리 등을 위한 다음 각 호의 업무를 수행하기 위하여 폐자원에너지센터를 설치ㆍ운영할 수 있다.\n1. 품질검사 및 품질등급 관리\n2. 품질표시의 적정성 검사\n3. 제조시설ㆍ사용시설의 정기검사 및 운영실태 조사\n4. 고형연료제품의 이용실태 조사\n5. 고형연료제품 수입의 현황 및 동향 조사\n6. 폐자원에너지 관련 기술지원 및 제도 연구\n7. 폐자원에너지 관련 기술의 연구 및 개발\n8. 폐자원에너지 관련 선진사례의 조사 및 폐자원에너지 활성화에 관한 홍보\n9. 정보관리시스템 구축ㆍ운영\n10. 그 밖에 폐자원에너지 활성화에 필요한 업무"⟩

/-- 제26조제1항. 설치 선언. -/
def «설치».«한국폐자원에너지협회» : Institution .recycling :=
  ⟨"한국폐자원에너지협회", "제26조제1항", .optional, "제25조의14제2항에 해당하는 자는 대통령령으로 정하는 바에 따라 기후에너지환경부장관의 허가를 받아 폐자원의 에너지화 확대 및 관련 기술 향상을 위한 한국폐자원에너지협회(이하 “폐자원에너지협회”라 한다)를 설립할 수 있다."⟩

/-- 제29조. 설치 선언. -/
def «설치».«공동운영위원회» : Institution .recycling :=
  ⟨"공동운영위원회", "제29조", .required, "조합 및 유통지원센터는 제16조에 따른 분담금의 산정기준, 납부절차, 그 밖에 필요한 사항을 심의ㆍ결정하기 위하여 기후에너지환경부령으로 정하는 바에 따라 공동운영위원회를 구성ㆍ운영하여야 한다. 이 경우 분담금 산정기준은 재활용 용이성, 재활용 비용 등을 고려하여 정한다."⟩

/-- 제34조의10제1항. 설치 선언. -/
def «설치».«재활용시장관리센터» : Institution .recycling :=
  ⟨"재활용시장관리센터", "제34조의10제1항", .optional, "기후에너지환경부장관은 재활용시장의 안정을 도모하고 재활용을 촉진하기 위하여 재활용가능자원등의 시장정보를 수집ㆍ분석하고, 적정한 안정화 조치를 수행하는 재활용시장관리센터를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제26조제3항. 폐자원에너지협회의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제40조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제39조 또는 제39조의2 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제9조제1항. 포장폐기물의 발생억제 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조의2제2항. 포장재의 재질ㆍ구조 기준 등 중 ‘1년 이내’. -/
abbrev bound9s2p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제9조의2제3항. 포장재의 재질ㆍ구조 기준 등 중 ‘1년 이내’. -/
abbrev bound9s2p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제9조의3제1항. 중단명령을 갈음한 과징금 중 ‘10억원 이하’(원 단위). -/
abbrev amount9s3p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제10조제1항. 1회용품의 사용 억제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제10조제2항. 1회용품의 사용 억제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조의2. 1회용 봉투ㆍ쇼핑백 판매대금의 용도 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제10조의3. 재정적 지원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제1항. 폐기물부담금 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제1항. 폐기물부담금 중 ‘매년’의 주기. -/
abbrev annual12p1 (years : Nat) : Prop :=
  years = 1

/-- 제12조제2항. 폐기물부담금 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제4항. 폐기물부담금 중 ‘30일 이상’. -/
abbrev bound12p4 (days : Nat) : Prop :=
  days ≥ 30

/-- 제12조의2제1항. 폐기물부담금의 징수유예ㆍ분할납부 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조의2제3항. 폐기물부담금의 징수유예ㆍ분할납부 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s2p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제13조제2항. 재활용가능자원의 분리수거 중 ‘매년’의 주기. -/
abbrev annual13p2 (years : Nat) : Prop :=
  years = 1

/-- 제15조의3제1항. 자원순환보증금 잔액의 용도 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s3p1 (item1 item2 item3 item4 item4s2 item4s3 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item4s3 ∨ item5

/-- 제15조의5제2항. 자원순환보증금관리위원회 중 ‘7명 이내’. -/
abbrev bound15s5p2 (people : Nat) : Prop :=
  people ≤ 7

/-- 제17조의2제6항. 재활용의무이행 인증 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s2p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제1항. 재활용부과금의 징수 등 중 ‘100분의 30 이하’. -/
abbrev ratio19p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 30 * base

/-- 제19조제3항. 재활용부과금의 징수 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제19조제5항. 재활용부과금의 징수 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제6항. 재활용부과금의 징수 등 중 ‘30일 이상’. -/
abbrev bound19p6 (days : Nat) : Prop :=
  days ≥ 30

/-- 제23조제2항. 재활용지정사업자의 준수 사항 중 각 호의 결합(모두). -/
abbrev allItems23p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제25조제2항. 지정부산물배출사업자의 준수 사항 중 각 호의 결합(모두). -/
abbrev allItems25p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제25조의4제2항. 고형연료제품의 수입ㆍ제조 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s4p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조의4제5항. 고형연료제품의 수입ㆍ제조 신고 등 중 ‘7일 이내’. -/
abbrev bound25s4p5 (days : Nat) : Prop :=
  days ≤ 7

/-- 제25조의7제4항. 고형연료제품의 사용허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s7p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조의11제1항. 금지명령을 갈음한 과징금 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s11p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조의11제1항. 금지명령을 갈음한 과징금 중 ‘10억원 이하’(원 단위). -/
abbrev amount25s11p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제25조의14제2항. 폐자원에너지 종합정보관리시스템의 구축ㆍ운영 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s14p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조의5. 인가의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem28s5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조의8. 조합 및 유통지원센터의 정관 기재사항 중 각 호의 결합(모두). -/
abbrev allItems28s8 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제28조의9제4항. 조합 및 유통지원센터의 사업예산 및 결산 등 중 ‘2개월 이내’. -/
abbrev bound28s9p4 (months : Nat) : Prop :=
  months ≤ 2

/-- 제33조의2제3항. 재생원료 사용비율의 확인 및 표시 중 ‘2회 이상’. -/
abbrev bound33s2p3 (times : Nat) : Prop :=
  times ≥ 2

/-- 제34조의7제3항. 자원의 절약과 재활용촉진 정보의 제공 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation34s7p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제36조제1항. 보고 및 검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item3 item4 item5 item5s2 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16

/-- 제37조제2항. 관계 기관의 협조 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조제2항. 관계 기관의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation37p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제38조의2. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s2 (item1 item1s2 item2 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2

/-- 제39조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem39 (item1 item2 item3 item3s2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4

/-- 제39조. 벌칙 중 ‘3년 이하’. -/
abbrev bound39 (years : Nat) : Prop :=
  years ≤ 3

/-- 제39조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount39 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제39조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem39s2 (item1 item1s2 item2 item3 item3s2 item3s3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item4 ∨ item5 ∨ item6

/-- 제39조의2. 벌칙 중 ‘1년 이하’. -/
abbrev bound39s2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제39조의2. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount39s2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제40조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare40 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제41조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제41조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount41p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제41조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p2 (item1 item2 item2s2 item2s3 item3 item4 item5 item6 item6s2 item6s3 item7 item7s2 item8 item9 item10 item11 item12 item13 item14 item15 item16 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item6s3 ∨ item7 ∨ item7s2 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16

/-- 제41조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount41p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제41조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제41조제3항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount41p3 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.Recycling
