import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 야생생물 보호 및 관리에 관한 법률 -/

namespace KoreanLaw.Wildlife

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«야생생물» : LegalTerm .wildlife :=
  ⟨"야생생물", "제2조제1호", "“야생생물”이란 산ㆍ들 또는 강 등 자연상태에서 서식하거나 자생(自生)하는 동물, 식물, 균류ㆍ지의류(地衣類), 원생생물 및 원핵생물의 종(種)을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«멸종위기 야생생물» : LegalTerm .wildlife :=
  ⟨"멸종위기 야생생물", "제2조제2호", "“멸종위기 야생생물”이란 다음 각 목의 어느 하나에 해당하는 생물의 종으로서 관계 중앙행정기관의 장과 협의하여 기후에너지환경부령으로 정하는 종을 말한다.\n가. 멸종위기 야생생물 Ⅰ급: 자연적 또는 인위적 위협요인으로 개체수가 크게 줄어들어 멸종위기에 처한 야생생물로서 대통령령으로 정하는 기준에 해당하는 종\n나. 멸종위기 야생생물 Ⅱ급: 자연적 또는 인위적 위협요인으로 개체수가 크게 줄어들고 있어 현재의 위협요인이 제거되거나 완화되지 아니할 경우 가까운 장래에 멸종위기에 처할 우려가 있는 야생생물로서 대통령령으로 정하는 기준에 해당하는 종"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«국제적 멸종위기종» : LegalTerm .wildlife :=
  ⟨"국제적 멸종위기종", "제2조제3호", "“국제적 멸종위기종”이란 「멸종위기에 처한 야생동식물종의 국제거래에 관한 협약」(이하 “멸종위기종국제거래협약”이라 한다)에 따라 국제거래가 규제되는 다음 각 목의 어느 하나에 해당하는 생물로서 기후에너지환경부장관이 고시하는 종을 말한다.\n가. 멸종위기에 처한 종 중 국제거래로 영향을 받거나 받을 수 있는 종으로서 멸종위기종국제거래협약의 부속서 Ⅰ에서 정한 것\n나. 현재 멸종위기에 처하여 있지는 아니하나 국제거래를 엄격하게 규제하지 아니할 경우 멸종위기에 처할 수 있는 종과 멸종위기에 처한 종의 거래를 효과적으로 통제하기 위하여 규제를 하여야 하는 그 밖의 종으로서 멸종위기종국제거래협약의 부속서 Ⅱ에서 정한 것\n다. 멸종위기종국제거래협약의 당사국이 이용을 제한할 목적으로 자기 나라의 관할권에서 규제를 받아야 하는 것으로 확인하고 국제거래 규제를 위하여 다른 당사국의 협력이 필요하다고 판단한 종으로서 멸종위기종국제거래협약의 부속서 Ⅲ에서 정한 것"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«지정관리 야생동물» : LegalTerm .wildlife :=
  ⟨"지정관리 야생동물", "제2조제4호", "“지정관리 야생동물”이란 야생생물 중 다음 각 목에 해당하지 아니하는 살아있거나 알 상태인 포유류ㆍ조류ㆍ파충류ㆍ양서류를 말한다.\n가. 멸종위기 야생생물\n나. 국제적 멸종위기종\n다. 제21조제1항에 따라 기후에너지환경부령으로 정하는 종\n라. 「생물다양성 보전 및 이용에 관한 법률」 제2조제6호의2에 따른 유입주의 생물, 같은 조 제8호에 따른 생태계교란 생물 및 같은 조 제8호의2에 따른 생태계위해우려 생물\n마. 「축산법」 제2조제1호에 따른 가축\n바. 「동물보호법」 제2조제7호에 따른 반려동물\n사. 「해양생태계의 보전 및 관리에 관한 법률」 제2조제8호에 따른 해양생물 중 해양만을 서식지로 하는 동물 및 같은 조 제11호에 따른 해양보호생물\n아. 「문화재보호법」 제25조에 따라 천연기념물로 지정된 동물"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«유해야생동물» : LegalTerm .wildlife :=
  ⟨"유해야생동물", "제2조제5호", "“유해야생동물”이란 사람의 생명이나 재산에 피해를 주는 야생동물로서 기후에너지환경부령으로 정하는 종을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«인공증식» : LegalTerm .wildlife :=
  ⟨"인공증식", "제2조제6호", "“인공증식”이란 야생생물을 일정한 장소 또는 시설에서 사육ㆍ양식 또는 증식하는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«생물자원» : LegalTerm .wildlife :=
  ⟨"생물자원", "제2조제7호", "“생물자원”이란 「생물다양성 보전 및 이용에 관한 법률」 제2조제3호에 따른 생물자원을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«야생동물 질병» : LegalTerm .wildlife :=
  ⟨"야생동물 질병", "제2조제8호", "“야생동물 질병”이란 야생동물이 병원체에 감염되거나 그 밖의 원인으로 이상이 발생한 상태로서 기후에너지환경부령으로 정하는 질병을 말한다."⟩

/-- 제2조제8호의2. 정의 선언. -/
def «정의».«야생동물 검역대상질병» : LegalTerm .wildlife :=
  ⟨"야생동물 검역대상질병", "제2조제8호의2", "“야생동물 검역대상질병”이란 야생동물 질병의 유입을 방지하기 위하여 제34조의18에 따라 수입검역을 실시하는 야생동물 질병으로서 기후에너지환경부령으로 정하는 것을 말한다. 이 경우 「가축전염병 예방법」 제2조제2호에 따른 가축전염병 및 「수산생물질병 관리법」 제2조제6호에 따른 수산동물전염병은 제외한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«질병진단» : LegalTerm .wildlife :=
  ⟨"질병진단", "제2조제9호", "“질병진단”이란 죽은 야생동물 또는 질병에 걸린 것으로 확인되거나 걸릴 우려가 있는 야생동물에 대하여 부검, 임상검사, 혈청검사, 그 밖의 실험 등을 통하여 야생동물 질병의 감염 여부를 확인하는 것을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«사육곰» : LegalTerm .wildlife :=
  ⟨"사육곰", "제2조제10호", "“사육곰”이란 1981년부터 1985년까지 증식 또는 재수출을 목적으로 수입 또는 반입한 곰과 그 곰으로부터 증식되어 사육되고 있는 곰(제16조제3항 단서에 따라 용도를 변경하고 기후에너지환경부령으로 정하는 시설에서 관람 또는 학술 연구 목적으로 기르고 있는 곰은 제외한다)을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«곰 사육농가» : LegalTerm .wildlife :=
  ⟨"곰 사육농가", "제2조제11호", "“곰 사육농가”란 사육곰을 소유하거나 사육하는 자를 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«대발생 곤충» : LegalTerm .wildlife :=
  ⟨"대발생 곤충", "제2조제12호", "“대발생 곤충”이란 기후 또는 환경 변화 등으로 특정 지역에 군집을 이루어 대량으로 출현하고, 생활환경, 공공시설물, 교통안전 등에 피해를 유발할 우려가 있는 곤충으로서 기후에너지환경부령으로 정하는 종을 말한다."⟩

/-- 제58조의2제1항. 설치 선언. -/
def «설치».«야생생물관리협회» : Institution .wildlife :=
  ⟨"야생생물관리협회", "제58조의2제1항", .optional, "야생생물의 보호ㆍ관리를 위한 다음 각 호의 사업을 하기 위하여 야생생물관리협회(이하 “협회”라 한다)를 설립할 수 있다.\n1. 야생동물, 멸종위기식물의 밀렵ㆍ밀거래 단속 등 보호업무 지원\n2. 유해야생동물 및 「생물다양성 보전 및 이용에 관한 법률」 제2조제8호에 따른 생태계교란 생물의 관리업무 지원\n3. 수렵장 운영 지원 등 수렵 관리\n4. 수렵 강습 등 야생생물 보호ㆍ관리에 관한 교육과 홍보"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 야생생물 보호 기본계획의 수립 등. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

/-- 제8조의2제3항. 인공구조물로 인한 야생동물의 피해방지. 해당 요청을 받은 자의 이행 의무와 특별한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

/-- 제66조의2. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제66조제3항에 따라 위탁받은 업무에 종사하는 협회 또는 관계 전문기관의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 야생생물 보호 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조의2제1항. 서식지외보전기관의 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s2p1 (item1 item2 item3 item4 item5 item6 item7 item8 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14

/-- 제7조의2제1항제13호. 서식지외보전기관의 지정취소 중 ‘3년 이상’. -/
abbrev bound7s2p1i13 (years : Nat) : Prop :=
  years ≥ 3

/-- 제7조의2제1항제14호. 서식지외보전기관의 지정취소 중 ‘3회 이상’. -/
abbrev bound7s2p1i14 (times : Nat) : Prop :=
  times ≥ 3

/-- 제7조의2제2항. 서식지외보전기관의 지정취소 중 ‘7일 이내’. -/
abbrev bound7s2p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제8조의2제2항. 인공구조물로 인한 야생동물의 피해방지 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조의2제3항. 인공구조물로 인한 야생동물의 피해방지 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조제2항. 야생동물로 인한 피해의 예방 및 보상 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제13조제1항. 멸종위기 야생생물에 대한 보전대책의 수립 등 중 ‘5년마다’. -/
abbrev cycle13p1 (years : Nat) : Prop :=
  years = 5

/-- 제13조의2제1항. 멸종위기 야생생물의 지정 주기 등 중 ‘5년마다’. -/
abbrev cycle13s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제14조제2항. 멸종위기 야생생물의 포획ㆍ채취등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제14조제4항. 멸종위기 야생생물의 포획ㆍ채취등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제6항. 멸종위기 야생생물의 포획ㆍ채취등의 금지 중 ‘1년 이내’. -/
abbrev bound14p6 (years : Nat) : Prop :=
  years ≤ 1

/-- 제15조제1항. 멸종위기 야생생물의 포획ㆍ채취등의 허가취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제2항. 멸종위기 야생생물의 포획ㆍ채취등의 허가취소 중 ‘7일 이내’. -/
abbrev bound15p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제16조의2제5항. 국제적 멸종위기종의 사육시설 등록 등 중 ‘5년마다’. -/
abbrev cycle16s2p5 (years : Nat) : Prop :=
  years = 5

/-- 제16조의3. 사육시설등록자의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조의5. 개선명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조의8제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s8p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조의8제2항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s8p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제16조의8제2항. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound16s8p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제16조의8제2항제2호. 등록의 취소 등 중 ‘3회 이상’. -/
abbrev bound16s8p2i2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제16조의8제2항제4호. 등록의 취소 등 중 ‘2년 이내’. -/
abbrev bound16s8p2i4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제16조의8제2항제4호. 등록의 취소 등 중 ‘2년 이상’. -/
abbrev bound16s8p2i4n2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제16조의9제1항. 권리ㆍ의무의 승계 등 중 ‘90일 이내’. -/
abbrev bound16s9p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제16조의9제2항. 권리ㆍ의무의 승계 등 중 ‘30일 이내’. -/
abbrev bound16s9p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제17조제1항. 국제적 멸종위기종의 수출ㆍ수입 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제2항. 국제적 멸종위기종의 수출ㆍ수입 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제3항. 야생생물의 포획ㆍ채취 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제4항. 야생생물의 포획ㆍ채취 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p4 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제19조제4항제7호. 야생생물의 포획ㆍ채취 금지 등 중 ‘3개월 이내’. -/
abbrev bound19p4i7 (months : Nat) : Prop :=
  months ≤ 3

/-- 제20조제1항. 야생생물의 포획ㆍ채취 허가 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조제2항. 야생생물의 포획ㆍ채취 허가 취소 등 중 ‘7일 이내’. -/
abbrev bound20p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제21조제2항. 야생생물의 수출ㆍ수입ㆍ양도ㆍ양수ㆍ보관 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조. 야생생물의 수출ㆍ수입 등 허가의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem22 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조의2제2항. 지정관리 야생동물 수입ㆍ수출 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조의3. 지정관리 야생동물의 수입ㆍ반입 허가의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조의5제1항. 야생동물 영업 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s5p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조의6. 영업 허가의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s6 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제22조의7제2항. 영업의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s7p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조의7제3항. 영업의 승계 중 ‘30일 이내’. -/
abbrev bound22s7p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제22조의9제1항. 야생동물 영업 허가 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s9p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제22조의9제1항제3호. 야생동물 영업 허가 취소 등 중 ‘3회 이상’. -/
abbrev bound22s9p1i3 (times : Nat) : Prop :=
  times ≥ 3

/-- 제22조의9제1항제5호. 야생동물 영업 허가 취소 등 중 ‘3개월 이내’. -/
abbrev bound22s9p1i5 (months : Nat) : Prop :=
  months ≤ 3

/-- 제22조의9제2항. 야생동물 영업 허가 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s9p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제22조의9제2항. 야생동물 영업 허가 취소 등 중 ‘6개월 이내’. -/
abbrev bound22s9p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제22조의9제3항. 야생동물 영업 허가 취소 등 중 ‘7일 이내’. -/
abbrev bound22s9p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제22조의10제1항. 영업정지 처분을 갈음하여 부과하는 과징금 처분 중 ‘1억원 이하’(원 단위). -/
abbrev amount22s10p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제23조의2제1항. 유해야생동물의 포획허가 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조의2제2항. 유해야생동물의 포획허가 취소 중 ‘7일 이내’. -/
abbrev bound23s2p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제28조제1항. 특별보호구역에서의 행위 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조제1항제1호. 특별보호구역에서의 행위 제한 중 ‘2배 이상’. -/
abbrev bound28p1i1 (multiple : Nat) : Prop :=
  multiple ≥ 2

/-- 제28조제2항. 특별보호구역에서의 행위 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조제3항. 특별보호구역에서의 행위 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제34조의3제1항. 야생동물 질병관리 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle34s3p1 (years : Nat) : Prop :=
  years = 5

/-- 제34조의3제2항. 야생동물 질병관리 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems34s3p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제34조의5제1항. 야생동물 치료기관의 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s5p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제34조의5제1항제2호. 야생동물 치료기관의 지정취소 중 ‘3회 이상’. -/
abbrev bound34s5p1i2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제34조의5제2항. 야생동물 치료기관의 지정취소 중 ‘7일 이내’. -/
abbrev bound34s5p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제34조의7제7항. 질병진단 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s7p7 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제34조의9제1항. 역학조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s9p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조의10제2항. 예방접종ㆍ격리ㆍ출입제한ㆍ살처분 및 사체의 처분 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s10p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조의11제1항. 발굴의 금지 중 ‘3년 이내’. -/
abbrev bound34s11p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제34조의14. 지정검역물 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s14 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조의15제1항. 수입금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s15p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조의16제1항. 수입금지물건 등에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s16p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제34조의21제5항. 검역시행장 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s21p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조의21제6항. 검역시행장 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s21p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조의21제6항. 검역시행장 중 ‘6개월 이내’. -/
abbrev bound34s21p6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제34조의22제2항. 보관관리인 등의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s22p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조의22제3항. 보관관리인 등의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s22p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제34조의22제4항. 보관관리인 등의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s22p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제34조의23제1항. 불합격품 등의 처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s23p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제36조제1항. 등록취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제36조제2항. 등록취소 중 ‘7일 이내’. -/
abbrev bound36p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제40조제5항. 박제업자의 등록 등 중 ‘6개월 이내’. -/
abbrev bound40p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제40조제6항. 박제업자의 등록 등 중 ‘7일 이내’. -/
abbrev bound40p6 (days : Nat) : Prop :=
  days ≤ 7

/-- 제44조제3항. 수렵면허 중 ‘5년마다’. -/
abbrev cycle44p3 (years : Nat) : Prop :=
  years = 5

/-- 제46조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem46 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제47조의2제1항. 수렵강습기관의 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem47s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제47조의2제2항. 수렵강습기관의 지정취소 중 ‘7일 이내’. -/
abbrev bound47s2p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제49조제1항. 수렵면허의 취소ㆍ정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제49조제1항. 수렵면허의 취소ㆍ정지 중 ‘1년 이내’. -/
abbrev bound49p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제49조제2항. 수렵면허의 취소ㆍ정지 중 ‘7일 이내’. -/
abbrev bound49p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제50조제3항. 수렵승인 등 중 ‘100분의 40 이내’. -/
abbrev ratio50p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 40 * base

/-- 제50조제3항. 수렵승인 등 중 ‘100분의 10 이내’. -/
abbrev ratio50p3n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 10 * base

/-- 제54조. 수렵장의 설정 제한지역 중 각 호의 결합(어느 하나). -/
abbrev anyItem54 (item1 item2 item3 item4 item5 item6 item7 item7s2 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제55조. 수렵 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem55 (item1 item2 item3 item4 item5 item5s2 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7

/-- 제56조제1항. 보고 및 검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p1 (item1 item2 item3 item4 item4s2 item6 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item6 ∨ item8 ∨ item9

/-- 제57조. 포상금 중 각 호의 결합(어느 하나). -/
abbrev anyItem57 (item1 item2 item3 item4 item5 item6 item7 item7s2 item7s3 item7s4 item8 item8s2 item9 item10 item11 item12 item13 item14 item15 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item7s3 ∨ item7s4 ∨ item8 ∨ item8s2 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15

/-- 제57조의2제1항. 보상금 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem57s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제57조의2제2항. 보상금 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem57s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제58조. 재정 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem58 (item1 item2 item4 item4s2 item5 item6 item6s2 item6s3 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item6s2 ∨ item6s3 ∨ item7 ∨ item8

/-- 제58조의3. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem58s3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제60조. 야생생물 보호원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem60 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제62조. 야생생물 보호원 등의 해임 또는 위촉해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem62 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제67조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제67조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound67p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제67조제1항. 벌칙 중 ‘500만원 이상’(원 단위). -/
abbrev amount67p1 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제67조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount67p1n2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제67조제2항. 벌칙 중 ‘7년 이하’. -/
abbrev bound67p2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제67조제2항. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount67p2 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제68조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem68p1 (item1 item2 item3 item4 item5 item5s2 item6 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14

/-- 제68조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound68p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제68조제1항. 벌칙 중 ‘300만원 이상’(원 단위). -/
abbrev amount68p1 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제68조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount68p1n2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제68조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound68p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제68조제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount68p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제69조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem69p1 (item1 item2 item3 item4 item5 item6 item7 item8 item10 item10s2 item10s3 item12 item13 item14 item15 item16 item17 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item10 ∨ item10s2 ∨ item10s3 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17

/-- 제69조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound69p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제69조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount69p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제69조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound69p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제69조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount69p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제70조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem70 (item2 item3 item4 item5 item5s3 item5s4 item6 item7 item8 item8s2 item8s3 item8s4 item9 item10 item10s2 item10s3 item11 item12 item13 item14 item15 item16 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s3 ∨ item5s4 ∨ item6 ∨ item7 ∨ item8 ∨ item8s2 ∨ item8s3 ∨ item8s4 ∨ item9 ∨ item10 ∨ item10s2 ∨ item10s3 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16

/-- 제70조. 벌칙 중 ‘1년 이하’. -/
abbrev bound70 (years : Nat) : Prop :=
  years ≤ 1

/-- 제70조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount70 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제71조제1항. 몰수 중 각 호의 결합(어느 하나). -/
abbrev anyItem71p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제71조제2항. 몰수 중 각 호의 결합(어느 하나). -/
abbrev anyItem71p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제72조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare72 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제73조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem73p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제73조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount73p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제73조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem73p2 (item1 item2 item2s2 item3 item4 item5 item6 item6s2 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7 ∨ item8 ∨ item9

/-- 제73조제2항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount73p2 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제73조제2항제6호. 과태료 중 ‘3년 이내’. -/
abbrev bound73p2i6 (years : Nat) : Prop :=
  years ≤ 3

/-- 제73조제3항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount73p3 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.Wildlife
