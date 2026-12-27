import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 산업집적활성화 및 공장설립에 관한 법률 -/

namespace KoreanLaw.IndustrialClusters

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«공장» : LegalTerm .industrialClusters :=
  ⟨"공장", "제2조제1호", "“공장”이란 건축물 또는 공작물, 물품제조공정을 형성하는 기계ㆍ장치 등 제조시설과 그 부대시설(이하 “제조시설등”이라 한다)을 갖추고 대통령령으로 정하는 제조업을 하기 위한 사업장으로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«유치지역» : LegalTerm .industrialClusters :=
  ⟨"유치지역", "제2조제5호", "“유치지역(誘致地域)”이란 공장의 지방이전 촉진 등 국가정책상 필요한 산업단지를 조성하기 위하여 제23조에 따라 지정ㆍ고시된 지역을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«산업집적» : LegalTerm .industrialClusters :=
  ⟨"산업집적", "제2조제6호", "“산업집적”이란 기업, 연구소, 대학 및 기업지원시설이 일정 지역에 집중함으로써 상호연계를 통하여 상승효과를 만들어 내는 집합체를 형성하는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«지식기반산업집적지구» : LegalTerm .industrialClusters :=
  ⟨"지식기반산업집적지구", "제2조제7호", "“지식기반산업집적지구”란 지식기반산업의 집적을 촉진하기 위하여 제22조에 따라 지정ㆍ고시된 지역을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«지식기반산업» : LegalTerm .industrialClusters :=
  ⟨"지식기반산업", "제2조제8호", "“지식기반산업”이란 지식의 집약도가 높은 산업으로서 대통령령으로 정하는 산업을 말한다."⟩

/-- 제2조제8호의2. 정의 선언. -/
def «정의».«산학융합지구» : LegalTerm .industrialClusters :=
  ⟨"산학융합지구", "제2조제8호의2", "“산학융합지구”란 기업수요에 따라 교육과 연구ㆍ개발을 수행할 수 있는 대학과 기업, 연구소를 집적하기 위하여 제22조의4에 따라 지정ㆍ고시된 지역을 말한다."⟩

/-- 제2조제8호의3. 정의 선언. -/
def «정의».«첨단투자» : LegalTerm .industrialClusters :=
  ⟨"첨단투자", "제2조제8호의3", "“첨단투자”란 「산업발전법」 제5조제1항에 따라 고시된 첨단기술 및 첨단제품의 연구ㆍ생산을 목적으로 하거나 「조세특례제한법」 제121조의2제1항제1호에 따른 신성장동력산업기술을 수반하는 사업을 영위하기 위한 목적으로 하는 투자를 말한다."⟩

/-- 제2조제8호의4. 정의 선언. -/
def «정의».«첨단투자지구» : LegalTerm .industrialClusters :=
  ⟨"첨단투자지구", "제2조제8호의4", "“첨단투자지구”란 첨단투자를 촉진하기 위하여 제22조의6에 따라 지정ㆍ고시된 지역을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«산업집적기반시설» : LegalTerm .industrialClusters :=
  ⟨"산업집적기반시설", "제2조제9호", "“산업집적기반시설”이란 연구개발시설, 기업지원시설, 기술 인력의 교육ㆍ훈련시설 및 물류시설 등 산업의 집적을 활성화하기 위한 시설을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«산업기반시설» : LegalTerm .industrialClusters :=
  ⟨"산업기반시설", "제2조제10호", "“산업기반시설”이란 용수공급시설, 교통ㆍ통신시설, 에너지시설, 유통시설 등 기업의 생산 활동에 필요한 기초적인 시설을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«산업단지구조고도화사업» : LegalTerm .industrialClusters :=
  ⟨"산업단지구조고도화사업", "제2조제11호", "“산업단지구조고도화사업”이란 산업단지 입주업종의 고부가가치화, 기업지원서비스의 강화, 산업집적기반시설ㆍ산업기반시설 및 산업단지의 공공시설(대통령령으로 정하는 공공시설에 한정하며, 이하 “공공시설”이라 한다) 등의 유지ㆍ보수ㆍ개량 및 확충 등을 통하여 기업체 등의 유치를 촉진하고, 입주기업체의 경쟁력을 높이기 위한 사업을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«산업집적지경쟁력강화사업» : LegalTerm .industrialClusters :=
  ⟨"산업집적지경쟁력강화사업", "제2조제12호", "“산업집적지경쟁력강화사업”이란 기업ㆍ대학ㆍ연구소 및 제19호에 따른 지원기관이 산업단지를 중심으로 지식ㆍ정보 및 기술 등을 교류ㆍ연계하고 상호 협력하여 산업집적이 형성된 지역(이하 “산업집적지”라 한다)의 경쟁력을 높이는 사업을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«지식산업센터» : LegalTerm .industrialClusters :=
  ⟨"지식산업센터", "제2조제13호", "“지식산업센터”란 동일 건축물에 제조업, 지식산업 및 정보통신산업을 영위하는 자와 지원시설이 복합적으로 입주할 수 있는 다층형 집합건축물로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«산업단지» : LegalTerm .industrialClusters :=
  ⟨"산업단지", "제2조제14호", "“산업단지”란 「산업입지 및 개발에 관한 법률」 제6조ㆍ제7조ㆍ제7조의2 및 제8조에 따라 지정ㆍ개발된 국가산업단지, 일반산업단지, 도시첨단산업단지 및 농공단지를 말한다."⟩

/-- 제2조제14호의2. 정의 선언. -/
def «정의».«스마트그린산업단지» : LegalTerm .industrialClusters :=
  ⟨"스마트그린산업단지", "제2조제14호의2", "“스마트그린산업단지”란 입주기업체와 산업집적기반시설ㆍ산업기반시설 및 공공시설 등의 디지털화, 에너지 자립 및 친환경화를 추진하는 산업단지로서 제45조의11에 따라 지정된 것을 말한다."⟩

/-- 제2조제14호의3. 정의 선언. -/
def «정의».«스마트그린산업단지 촉진사업» : LegalTerm .industrialClusters :=
  ⟨"스마트그린산업단지 촉진사업", "제2조제14호의3", "“스마트그린산업단지 촉진사업”이란 「지능정보화 기본법」 제2조제4호에 따른 지능정보기술(이하 “지능정보기술”이라 한다)을 접목하여 제조공정을 혁신하는 등 주력산업의 생산성을 향상시키고, 에너지 효율의 증대 및 신ㆍ재생에너지 보급 등을 추진하며, 신산업 및 일자리 창출 촉진을 통하여 산업단지의 경쟁력을 높이기 위한 사업을 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«산업단지의 관리» : LegalTerm .industrialClusters :=
  ⟨"산업단지의 관리", "제2조제15호", "“산업단지의 관리”란 다음 각 목의 어느 하나에 해당하는 것으로서 대통령령으로 정하는 업무를 말한다.\n가. 산업단지의 용지 및 시설의 매각ㆍ임대 및 사후관리\n나. 산업단지에서의 대통령령으로 정하는 기반시설의 설치ㆍ유지ㆍ보수 및 개량\n다. 입주기업체 및 지원기관의 사업활동 지원"⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«관리권자» : LegalTerm .industrialClusters :=
  ⟨"관리권자", "제2조제16호", "“관리권자”란 제30조제1항 각 호에 따른 산업단지의 관리권한을 가진 자를 말한다."⟩

/-- 제2조제17호. 정의 선언. -/
def «정의».«관리기관» : LegalTerm .industrialClusters :=
  ⟨"관리기관", "제2조제17호", "“관리기관”이란 제30조제2항 각 호에 따른 산업단지의 관리업무를 수행하는 자를 말한다."⟩

/-- 제2조제18호. 정의 선언. -/
def «정의».«입주기업체» : LegalTerm .industrialClusters :=
  ⟨"입주기업체", "제2조제18호", "“입주기업체”란 산업단지에 입주하여 제조업, 지식산업, 정보통신산업, 자원비축시설, 그 밖에 대통령령으로 정하는 산업을 운영하려는 자 중 대통령령으로 정하는 자격을 가진 자로서 제38조제1항 또는 제3항에 따라 입주계약을 체결한 기업체를 말한다."⟩

/-- 제2조제19호. 정의 선언. -/
def «정의».«지원기관» : LegalTerm .industrialClusters :=
  ⟨"지원기관", "제2조제19호", "“지원기관”이란 산업단지에 입주하여 입주기업체의 사업을 지원하거나 지역경제를 활성화하기 위하여 필요한 금융, 보험, 의료, 교육, 그 밖에 대통령령으로 정하는 사업을 하려는 자 중 대통령령으로 정하는 자격을 가진 자로서 제38조제3항에 따라 입주계약을 체결한 자를 말한다."⟩

/-- 제2조제20호. 정의 선언. -/
def «정의».«공장의 설립» : LegalTerm .industrialClusters :=
  ⟨"공장의 설립", "제2조제20호", "“공장의 설립”이란 공장을 신설 또는 증설하는 것을 말한다."⟩

/-- 제2조제21호. 정의 선언. -/
def «정의».«공장의 신설» : LegalTerm .industrialClusters :=
  ⟨"공장의 신설", "제2조제21호", "“공장의 신설”이란 건축물을 신축(공작물을 축조하는 것을 포함한다)하거나 기존 건축물의 용도를 공장용도로 변경하여 제조시설등을 설치하는 것을 말한다."⟩

/-- 제2조제22호. 정의 선언. -/
def «정의».«공장의 증설» : LegalTerm .industrialClusters :=
  ⟨"공장의 증설", "제2조제22호", "“공장의 증설”이란 제16조제1항에 따라 등록된 공장의 공장건축면적 또는 공장부지면적을 넓히는 것을 말한다."⟩

/-- 제2조제23호. 정의 선언. -/
def «정의».«업종변경» : LegalTerm .industrialClusters :=
  ⟨"업종변경", "제2조제23호", "“업종변경”이란 제13조에 따라 공장설립등의 승인을 받은 공장 또는 제16조에 따라 등록된 공장의 업종을 다른 업종(제8조에 따른 공장입지의 기준에 따른 업종을 말한다)으로 변경하거나 해당 공장에 다른 업종을 추가하는 것을 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«산업입지연구센터» : Institution .industrialClusters :=
  ⟨"산업입지연구센터", "제7조제1항", .required, "국내외 산업입지 현황에 관한 정보의 제공 등 기업의 산업입지 관련 사업의 효율적인 지원ㆍ조사ㆍ연구 및 자문 등을 위하여 공단에 산업입지연구센터를 둔다."⟩

/-- 제7조의2제1항. 설치 선언. -/
def «설치».«공장설립지원센터» : Institution .industrialClusters :=
  ⟨"공장설립지원센터", "제7조의2제1항", .required, "공장설립과 관련한 입지 선정의 상담, 각종 자금 알선 및 세금 감면의 안내, 공장설립온라인지원시스템의 운영, 각종 공장설립에 관한 업무(공장의 건축허가 신청 등 관련 업무를 포함한다. 이하 이 조에서 같다)의 처리 및 대행, 그 밖에 공장설립에 관한 지원업무를 수행하기 위하여 공단에 공장설립지원센터를 둔다."⟩

/-- 제22조의9제1항. 설치 선언. -/
def «설치».«첨단투자지구위원회» : Institution .industrialClusters :=
  ⟨"첨단투자지구위원회", "제22조의9제1항", .required, "첨단투자지구계획의 승인, 첨단투자지구 지정 등 대통령령으로 정하는 사항을 심의하기 위하여 산업통상부에 첨단투자지구위원회를 둔다."⟩

/-- 제45조의17제1항. 설치 선언. -/
def «설치».«한국산업단지공단» : Institution .industrialClusters :=
  ⟨"한국산업단지공단", "제45조의17제1항", .required, "산업단지의 개발 및 관리와 기업체의 산업활동 지원과 산학협력 촉진을 위하여 한국산업단지공단을 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제22조의9제3항. 첨단투자지구위원회. 해당 자료요청을 받은 자의 이행 의무와 정당한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

/-- 제31조제4항. 관리공단 및 입주기업체협의회(이하 "관리공단등"이라 한다)의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제45조의17제3항. 공단 이외의 자가 한국산업단지공단 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

/-- 제54조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제52조 또는 제53조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 산업집적활성화 기본계획 중 각 호의 결합(모두). -/
abbrev allItems3p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제3조의3제1항. 산업단지의 날 중 ‘매년’의 주기. -/
abbrev annual3s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 산업입지에 관한 조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조의2제4항. 공장설립온라인지원시스템의 설치ㆍ운영 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6s2p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조의3제2항. 공장설립옴부즈만사무소의 설치 등 중 ‘10일 이내’. -/
abbrev bound7s3p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제9조제1항. 공장입지기준의 확인 등 중 ‘10일 이내’. -/
abbrev bound9p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제9조제2항. 공장입지기준의 확인 등 중 ‘매년’의 주기. -/
abbrev annual9p2 (years : Nat) : Prop :=
  years = 1

/-- 제10조. 권리ㆍ의무의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem10 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제2항. 산업시설구역등에서 제조업 외 업종에 대한 기준건축면적률 적용 중 ‘2배 이내’. -/
abbrev bound12p2 (multiple : Nat) : Prop :=
  multiple ≤ 2

/-- 제13조제2항. 공장설립등의 승인 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제5항. 공장설립등의 승인 중 ‘10일 이내’. -/
abbrev bound13p5 (days : Nat) : Prop :=
  days ≤ 10

/-- 제13조의5. 공장설립등의 승인의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제13조의5제3호. 공장설립등의 승인의 취소 중 ‘1년 이상’. -/
abbrev bound13s5i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제14조의3제1항. 제조시설설치승인 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제3항. 공장설립등의 완료신고 등 중 ‘10일 이내’. -/
abbrev bound15p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제16조제4항. 공장의 등록 중 ‘2개월 이내’. -/
abbrev bound16p4 (months : Nat) : Prop :=
  months ≤ 2

/-- 제17조제1항. 공장의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조의2제7항. 지식기반산업집적지구에 대한 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s2p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조의2제9항. 지식기반산업집적지구에 대한 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s2p9 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조의3제2항. 산업집적지경쟁력강화사업추진계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems22s3p2 (item1 item2 item3 item3s2 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item3s2 ∧ item4 ∧ item5

/-- 제22조의4제2항. 산학융합지구의 지정 등 중 각 호의 결합(모두). -/
abbrev allItems22s4p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제22조의6제1항. 첨단투자지구의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s6p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조의6제3항. 첨단투자지구의 지정 등 중 각 호의 결합(모두). -/
abbrev allItems22s6p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제22조의8제1항. 첨단투자지구에 대한 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s8p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제22조의8제8항. 첨단투자지구에 대한 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s8p8 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조의9제3항. 첨단투자지구위원회 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation22s9p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제22조의10제2항. 규제개선의 신청 등 중 ‘15일 이내’. -/
abbrev bound22s10p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제22조의10제3항. 규제개선의 신청 등 중 ‘45일 이내’. -/
abbrev bound22s10p3 (days : Nat) : Prop :=
  days ≤ 45

/-- 제22조의10제3항. 규제개선의 신청 등 중 ‘30일 이내’. -/
abbrev bound22s10p3n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제23조제3항. 유치지역의 지정 중 각 호의 결합(모두). -/
abbrev allItems23p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제28조의2제3항. 지식산업센터의 설립 등 중 ‘10일 이내’. -/
abbrev bound28s2p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제28조의4제2항. 지식산업센터의 분양 중 각 호의 결합(어느 하나). -/
abbrev anyItem28s4p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조의6제1항. 지식산업센터의 관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem28s6p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제3항. 산업단지관리공단 등 중 ‘30일 이내’. -/
abbrev bound31p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제31조제6항. 산업단지관리공단 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p6 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제31조제6항제3호. 산업단지관리공단 등 중 ‘6개월 이내’. -/
abbrev bound31p6i3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제31조제6항제3호. 산업단지관리공단 등 중 ‘1년 이상’. -/
abbrev bound31p6i3n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제33조제7항. 산업단지관리기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems33p7 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제33조의2제3항. 다른 법률에 따른 인가ㆍ허가 등의 의제 중 ‘15일 이내’. -/
abbrev bound33s2p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제38조의2제2항. 산업단지에서의 임대사업 등 중 ‘5년 이상’. -/
abbrev bound38s2p2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제38조의2제2항. 산업단지에서의 임대사업 등 중 ‘1년 이상’. -/
abbrev bound38s2p2n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제38조의3제1항. 산업용지 임대에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조제1항. 산업용지 등의 처분제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조제1항제1호. 산업용지 등의 처분제한 등 중 ‘10년 이내’. -/
abbrev bound39p1i1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제39조의2제4항. 산업용지의 분할 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem39s2p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조의2제5항. 산업용지의 분할 등 중 각 호의 결합(모두). -/
abbrev allItems39s2p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제42조제1항. 입주계약의 해지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제42조제1항제3호. 입주계약의 해지 등 중 ‘1년 이내’. -/
abbrev bound42p1i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제42조제1항제3호. 입주계약의 해지 등 중 ‘1년 이상’. -/
abbrev bound42p1i3n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제43조의2제1항. 양도의무 불이행자에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem43s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제43조의3제2항. 이행강제금 중 ‘매년’의 주기. -/
abbrev annual43s3p2 (years : Nat) : Prop :=
  years = 1

/-- 제45조의2제1항. 산업단지구조고도화사업계획의 수립 중 각 호의 결합(어느 하나). -/
abbrev anyItem45s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제45조의2제2항. 산업단지구조고도화사업계획의 수립 중 ‘1년 이내’. -/
abbrev bound45s2p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제45조의2제5항. 산업단지구조고도화사업계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems45s2p5 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제45조의3제2항. 산업단지구조고도화사업의 시행자 중 각 호의 결합(어느 하나). -/
abbrev anyItem45s3p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제45조의5제2항. 비용부담 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem45s5p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제45조의5제2항. 비용부담 등 중 ‘30년 이상’. -/
abbrev bound45s5p2 (years : Nat) : Prop :=
  years ≥ 30

/-- 제45조의7제4항. 준공인가 중 ‘30일 이내’. -/
abbrev bound45s7p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제45조의11제3항. 스마트그린산업단지의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem45s11p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제45조의13제2항. 사업단의 구성 등 중 ‘15명 이내’. -/
abbrev bound45s13p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제45조의18제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems45s18p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제45조의19제1항제3호. 임원 등 중 ‘13명 이내’. -/
abbrev bound45s19p1i3 (people : Nat) : Prop :=
  people ≤ 13

/-- 제45조의19제1항제3호. 임원 등 중 ‘3분의 2 미만’. -/
abbrev ratio45s19p1i3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part < 2 * base

/-- 제45조의20제2항. 이사회 중 ‘15명 이내’. -/
abbrev bound45s20p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제45조의24제3항. 예산과 결산 중 ‘2개월 이내’. -/
abbrev bound45s24p3 (months : Nat) : Prop :=
  months ≤ 2

/-- 제51조의2. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem51s2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제51조의4. 규제의 재검토 중 ‘2년마다’. -/
abbrev cycle51s4 (years : Nat) : Prop :=
  years = 2

/-- 제52조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제52조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound52p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제52조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount52p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제52조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제52조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound52p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제52조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount52p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제52조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound52p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제52조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount52p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제53조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem53 (item1 item3 item4 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4

/-- 제54조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare54 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제55조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제55조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount55p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제55조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p2 (item1 item2 item3 item4 item5 item6 item7 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item9 ∨ item10 ∨ item11

/-- 제55조제2항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount55p2 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.IndustrialClusters
