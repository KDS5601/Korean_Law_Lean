import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 감염병의 예방 및 관리에 관한 법률 -/

namespace KoreanLaw.InfectiousDiseases

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«감염병» : LegalTerm .infectiousDiseases :=
  ⟨"감염병", "제2조제1호", "“감염병”이란 제1급감염병, 제2급감염병, 제3급감염병, 제4급감염병, 기생충감염병, 세계보건기구 감시대상 감염병, 생물테러감염병, 성매개감염병, 인수(人獸)공통감염병 및 의료관련감염병을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«제1급감염병» : LegalTerm .infectiousDiseases :=
  ⟨"제1급감염병", "제2조제2호", "“제1급감염병”이란 생물테러감염병 또는 치명률이 높거나 집단 발생의 우려가 커서 발생 또는 유행 즉시 신고하여야 하고, 음압격리와 같은 높은 수준의 격리가 필요한 감염병으로서 다음 각 목의 감염병을 말한다. 다만, 갑작스러운 국내 유입 또는 유행이 예견되어 긴급한 예방ㆍ관리가 필요하여 질병관리청장이 보건복지부장관과 협의하여 지정하는 감염병을 포함한다.\n가. 에볼라바이러스병\n나. 마버그열\n다. 라싸열\n라. 크리미안콩고출혈열\n마. 남아메리카출혈열\n바. 리프트밸리열\n사. 두창\n아. 페스트\n자. 탄저\n차. 보툴리눔독소증\n카. 야토병\n타. 신종감염병증후군\n파. 중증급성호흡기증후군(SARS)\n하. 중동호흡기증후군(MERS)\n거. 동물인플루엔자 인체감염증\n너. 신종인플루엔자\n더. 디프테리아"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«제2급감염병» : LegalTerm .infectiousDiseases :=
  ⟨"제2급감염병", "제2조제3호", "“제2급감염병”이란 전파가능성을 고려하여 발생 또는 유행 시 24시간 이내에 신고하여야 하고, 격리가 필요한 다음 각 목의 감염병을 말한다. 다만, 갑작스러운 국내 유입 또는 유행이 예견되어 긴급한 예방ㆍ관리가 필요하여 질병관리청장이 보건복지부장관과 협의하여 지정하는 감염병을 포함한다.\n가. 결핵(結核)\n나. 수두(水痘)\n다. 홍역(紅疫)\n라. 콜레라\n마. 장티푸스\n바. 파라티푸스\n사. 세균성이질\n아. 장출혈성대장균감염증\n자. A형간염\n차. 백일해(百日咳)\n카. 유행성이하선염(流行性耳下腺炎)\n타. 풍진(風疹)\n파. 폴리오\n하. 수막구균 감염증\n거. b형헤모필루스인플루엔자\n너. 폐렴구균 감염증\n더. 한센병\n러. 성홍열\n머. 반코마이신내성황색포도알균(VRSA) 감염증\n버. 카바페넴내성장내세균목(CRE) 감염증\n서. E형간염"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«제3급감염병» : LegalTerm .infectiousDiseases :=
  ⟨"제3급감염병", "제2조제4호", "“제3급감염병”이란 그 발생을 계속 감시할 필요가 있어 발생 또는 유행 시 24시간 이내에 신고하여야 하는 다음 각 목의 감염병을 말한다. 다만, 갑작스러운 국내 유입 또는 유행이 예견되어 긴급한 예방ㆍ관리가 필요하여 질병관리청장이 보건복지부장관과 협의하여 지정하는 감염병을 포함한다.\n가. 파상풍(破傷風)\n나. B형간염\n다. 일본뇌염\n라. C형간염\n마. 말라리아\n바. 레지오넬라증\n사. 비브리오패혈증\n아. 발진티푸스\n자. 발진열(發疹熱)\n차. 쯔쯔가무시증\n카. 렙토스피라증\n타. 브루셀라증\n파. 공수병(恐水病)\n하. 신증후군출혈열(腎症侯群出血熱)\n거. 후천성면역결핍증(AIDS)\n너. 크로이츠펠트-야콥병(CJD) 및 변종크로이츠펠트-야콥병(vCJD)\n더. 황열\n러. 뎅기열\n머. 큐열(Q熱)\n버. 웨스트나일열\n서. 라임병\n어. 진드기매개뇌염\n저. 유비저(類鼻疽)\n처. 치쿤구니야열\n커. 중증열성혈소판감소증후군(SFTS)\n터. 지카바이러스 감염증\n퍼. 매독(梅毒)"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«제4급감염병» : LegalTerm .infectiousDiseases :=
  ⟨"제4급감염병", "제2조제5호", "“제4급감염병”이란 제1급감염병부터 제3급감염병까지의 감염병 외에 유행 여부를 조사하기 위하여 표본감시 활동이 필요한 다음 각 목의 감염병을 말한다. 다만, 질병관리청장이 지정하는 감염병을 포함한다.\n가. 인플루엔자\n나. 삭제\n다. 회충증\n라. 편충증\n마. 요충증\n바. 간흡충증\n사. 폐흡충증\n아. 장흡충증\n자. 수족구병\n차. 임질\n카. 클라미디아감염증\n타. 연성하감\n파. 성기단순포진\n하. 첨규콘딜롬\n거. 반코마이신내성장알균(VRE) 감염증\n너. 메티실린내성황색포도알균(MRSA) 감염증\n더. 다제내성녹농균(MRPA) 감염증\n러. 다제내성아시네토박터바우마니균(MRAB) 감염증\n머. 장관감염증\n버. 급성호흡기감염증\n서. 해외유입기생충감염증\n어. 엔테로바이러스감염증\n저. 사람유두종바이러스 감염증"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«기생충감염병» : LegalTerm .infectiousDiseases :=
  ⟨"기생충감염병", "제2조제6호", "“기생충감염병”이란 기생충에 감염되어 발생하는 감염병 중 질병관리청장이 고시하는 감염병을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«세계보건기구 감시대상 감염병» : LegalTerm .infectiousDiseases :=
  ⟨"세계보건기구 감시대상 감염병", "제2조제8호", "“세계보건기구 감시대상 감염병”이란 세계보건기구가 국제공중보건의 비상사태에 대비하기 위하여 감시대상으로 정한 질환으로서 질병관리청장이 고시하는 감염병을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«생물테러감염병» : LegalTerm .infectiousDiseases :=
  ⟨"생물테러감염병", "제2조제9호", "“생물테러감염병”이란 고의 또는 테러 등을 목적으로 이용된 병원체에 의하여 발생된 감염병 중 질병관리청장이 고시하는 감염병을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«성매개감염병» : LegalTerm .infectiousDiseases :=
  ⟨"성매개감염병", "제2조제10호", "“성매개감염병”이란 성 접촉을 통하여 전파되는 감염병 중 질병관리청장이 고시하는 감염병을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«인수공통감염병» : LegalTerm .infectiousDiseases :=
  ⟨"인수공통감염병", "제2조제11호", "“인수공통감염병”이란 동물과 사람 간에 서로 전파되는 병원체에 의하여 발생되는 감염병 중 질병관리청장이 고시하는 감염병을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«의료관련감염병» : LegalTerm .infectiousDiseases :=
  ⟨"의료관련감염병", "제2조제12호", "“의료관련감염병”이란 환자나 임산부 등이 의료행위를 적용받는 과정에서 발생한 감염병으로서 감시활동이 필요하여 질병관리청장이 고시하는 감염병을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«감염병환자» : LegalTerm .infectiousDiseases :=
  ⟨"감염병환자", "제2조제13호", "“감염병환자”란 감염병의 병원체가 인체에 침입하여 증상을 나타내는 사람으로서 제11조제6항의 진단 기준에 따른 의사, 치과의사 또는 한의사의 진단이나 제16조의2에 따른 감염병병원체 확인기관의 실험실 검사를 통하여 확인된 사람을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«감염병의사환자» : LegalTerm .infectiousDiseases :=
  ⟨"감염병의사환자", "제2조제14호", "“감염병의사환자”란 감염병병원체가 인체에 침입한 것으로 의심이 되나 감염병환자로 확인되기 전 단계에 있는 사람을 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«병원체보유자» : LegalTerm .infectiousDiseases :=
  ⟨"병원체보유자", "제2조제15호", "“병원체보유자”란 임상적인 증상은 없으나 감염병병원체를 보유하고 있는 사람을 말한다."⟩

/-- 제2조제15호의2. 정의 선언. -/
def «정의».«감염병의심자» : LegalTerm .infectiousDiseases :=
  ⟨"감염병의심자", "제2조제15호의2", "“감염병의심자”란 다음 각 목의 어느 하나에 해당하는 사람을 말한다.\n가. 감염병환자, 감염병의사환자 및 병원체보유자(이하 “감염병환자등”이라 한다)와 전파가능 기간 내에 접촉하거나 역학적 연관성이 있어 감염이 우려되는 사람(이하 “접촉자”라 한다)\n나. 「검역법」 제2조제7호 및 제8호에 따른 검역관리지역 또는 중점검역관리지역에 체류하거나 그 지역을 경유한 사람으로서 감염이 우려되는 사람\n다. 감염병병원체 등 위험요인에 노출되어 감염이 우려되는 사람"⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«감시» : LegalTerm .infectiousDiseases :=
  ⟨"감시", "제2조제16호", "“감시”란 감염병 발생과 관련된 자료, 감염병병원체ㆍ매개체에 대한 자료를 체계적이고 지속적으로 수집, 분석 및 해석하고 그 결과를 제때에 필요한 사람에게 배포하여 감염병 예방 및 관리에 사용하도록 하는 일체의 과정을 말한다."⟩

/-- 제2조제16호의2. 정의 선언. -/
def «정의».«표본감시» : LegalTerm .infectiousDiseases :=
  ⟨"표본감시", "제2조제16호의2", "“표본감시”란 감염병 중 감염병환자의 발생빈도가 높아 전수조사가 어렵고 중증도가 비교적 낮은 감염병의 발생에 대하여 감시기관을 지정하여 정기적이고 지속적인 의과학적 감시를 실시하는 것을 말한다."⟩

/-- 제2조제17호. 정의 선언. -/
def «정의».«역학조사» : LegalTerm .infectiousDiseases :=
  ⟨"역학조사", "제2조제17호", "“역학조사”란 감염병환자등이 발생한 경우 감염병의 차단과 확산 방지 등을 위하여 감염병환자등의 발생 규모를 파악하고 감염원을 추적하는 등의 활동과 감염병 예방접종 후 이상반응 사례가 발생한 경우나 감염병 여부가 불분명하나 그 발병원인을 조사할 필요가 있는 사례가 발생한 경우 그 원인을 규명하기 위하여 하는 활동을 말한다."⟩

/-- 제2조제18호. 정의 선언. -/
def «정의».«예방접종 후 이상반응» : LegalTerm .infectiousDiseases :=
  ⟨"예방접종 후 이상반응", "제2조제18호", "“예방접종 후 이상반응”이란 예방접종 후 그 접종으로 인하여 발생할 수 있는 모든 증상 또는 질병으로서 해당 예방접종과 시간적 관련성이 있는 것을 말한다."⟩

/-- 제2조제19호. 정의 선언. -/
def «정의».«고위험병원체» : LegalTerm .infectiousDiseases :=
  ⟨"고위험병원체", "제2조제19호", "“고위험병원체”란 생물테러의 목적으로 이용되거나 사고 등에 의하여 외부에 유출될 경우 국민 건강에 심각한 위험을 초래할 수 있는 감염병병원체로서 보건복지부령으로 정하는 것을 말한다."⟩

/-- 제2조제20호. 정의 선언. -/
def «정의».«관리대상 해외 신종감염병» : LegalTerm .infectiousDiseases :=
  ⟨"관리대상 해외 신종감염병", "제2조제20호", "“관리대상 해외 신종감염병”이란 기존 감염병의 변이 및 변종 또는 기존에 알려지지 아니한 새로운 병원체에 의해 발생하여 국제적으로 보건문제를 야기하고 국내 유입에 대비하여야 하는 감염병으로서 질병관리청장이 보건복지부장관과 협의하여 지정하는 것을 말한다."⟩

/-- 제2조제21호. 정의 선언. -/
def «정의».«의료ㆍ방역 물품» : LegalTerm .infectiousDiseases :=
  ⟨"의료ㆍ방역 물품", "제2조제21호", "“의료ㆍ방역 물품”이란 「약사법」 제2조에 따른 의약품ㆍ의약외품, 「의료기기법」 제2조에 따른 의료기기 등 의료 및 방역에 필요한 물품 및 장비로서 질병관리청장이 지정하는 것을 말한다."⟩

/-- 제8조의2제5항. 설치 선언. -/
def «설치».«감염병임상위원회» : Institution .infectiousDiseases :=
  ⟨"감염병임상위원회", "제8조의2제5항", .optional, "국가는 제1항에 따른 중앙감염병전문병원의 업무에 관한 자문 등을 수행하기 위하여 중앙감염병전문병원에 감염병임상위원회를 설치할 수 있다."⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«감염병관리위원회» : Institution .infectiousDiseases :=
  ⟨"감염병관리위원회", "제9조제1항", .required, "감염병의 예방 및 관리에 관한 주요 시책을 심의하기 위하여 질병관리청에 감염병관리위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제10조제3항. 설치 선언. -/
def «설치».«전문위원회» : Institution .infectiousDiseases :=
  ⟨"전문위원회", "제10조제3항", .optional, "위원회의 업무를 효율적으로 수행하기 위하여 위원회의 위원과 외부 전문가로 구성되는 분야별 전문위원회를 둘 수 있다."⟩

/-- 제63조제1항. 설치 선언. -/
def «설치».«한국건강관리협회» : Institution .infectiousDiseases :=
  ⟨"한국건강관리협회", "제63조제1항", .required, "제2조제6호에 따른 기생충감염병에 관한 조사ㆍ연구 등 예방사업을 수행하기 위하여 한국건강관리협회(이하 “협회”라 한다)를 둔다."⟩

/-- 제63조의2제1항. 설치 선언. -/
def «설치».«국가첨단백신개발센터» : Institution .infectiousDiseases :=
  ⟨"국가첨단백신개발센터", "제63조의2제1항", .required, "감염병을 치료하고 예방하기 위한 치료제 및 백신의 연구개발 촉진에 관한 업무를 수행하기 위하여 국가첨단백신개발센터(이하 “첨단백신센터”라 한다)를 둔다."⟩

/-- 제70조의2제1항. 설치 선언. -/
def «설치».«손실보상심의위원회» : Institution .infectiousDiseases :=
  ⟨"손실보상심의위원회", "제70조의2제1항", .required, "제70조에 따른 손실보상에 관한 사항을 심의ㆍ의결하기 위하여 보건복지부 및 시ㆍ도에 손실보상심의위원회(이하 “심의위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제27조제1항. 필수ㆍ임시 예방접종 후 본인이나 법정대리인에 대한 증명서 발급 의무. -/
abbrev certificate (mandatory temporary issuedToRecipient issuedToRepresentative : Prop) : Prop :=
  mandatory ∨ temporary → issuedToRecipient ∨ issuedToRepresentative

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제3호. ‘제2급감염병’의 정의 중 ‘24시간 이내’. -/
abbrev bound2i3 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제2조제4호. ‘제3급감염병’의 정의 중 ‘24시간 이내’. -/
abbrev bound2i4 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제3조. 다른 법률과의 관계 중 다른 법률의 특별 규정이 없는 경우. -/
abbrev application3 (withinScope specialRule applies : Prop) : Prop :=
  withinScope ∧ ¬specialRule → applies

/-- 제7조제1항. 감염병 예방 및 관리 계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제2항. 감염병 예방 및 관리 계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item2s2 item2s3 item3 item3s2 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item2s2 ∧ item2s3 ∧ item3 ∧ item3s2 ∧ item4 ∧ item5 ∧ item6

/-- 제7조제5항. 감염병 예방 및 관리 계획의 수립 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조의3제1항. 내성균 관리대책 중 ‘5년마다’. -/
abbrev cycle8s3p1 (years : Nat) : Prop :=
  years = 5

/-- 제8조의3제2항. 내성균 관리대책 중 각 호의 결합(모두). -/
abbrev allItems8s3p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제8조의4제3항. 업무의 협조 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8s4p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조의7제2항. 감염병통합관리협의기구 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8s7p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제1항. 위원회의 구성 중 ‘30명 이내’. -/
abbrev bound10p1 (people : Nat) : Prop :=
  people ≤ 30

/-- 제10조제2항. 위원회의 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제11조제1항. 의사 등의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제3항. 의사 등의 신고 중 ‘24시간 이내’. -/
abbrev bound11p3 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제11조제3항. 의사 등의 신고 중 ‘7일 이내’. -/
abbrev bound11p3n2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제11조제4항. 의사 등의 신고 중 ‘24시간 이내’. -/
abbrev bound11p4 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제12조제1항. 그 밖의 신고의무자 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제1항. 인수공통감염병의 통보 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조제5항. 감염병 표본감시 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제7항. 감염병 표본감시 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16p7 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조제2항. 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation17p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제18조의5제1항. 감염병 교육의 실시 중 ‘1회 이상’. -/
abbrev bound18s5p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제21조제6항. 고위험병원체의 분리, 분양ㆍ이동 및 이동신고 중 ‘매년’의 주기. -/
abbrev annual21p6 (years : Nat) : Prop :=
  years = 1

/-- 제22조제4항. 고위험병원체의 반입 허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제4항제2호. 고위험병원체의 반입 허가 등 중 ‘1년 이내’. -/
abbrev bound22p4i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제23조의2제1항. 고위험병원체 취급시설의 허가취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조의2제1항. 고위험병원체 취급시설의 허가취소 등 중 ‘1년 이내’. -/
abbrev bound23s2p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제23조의2제2항. 고위험병원체 취급시설의 허가취소 등 중 ‘90일 이내’. -/
abbrev bound23s2p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제23조의4제1항. 고위험병원체의 취급 기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조의4제1항제2호. 고위험병원체의 취급 기준 중 ‘2년 이상’. -/
abbrev bound23s4p1i2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제23조의4제1항제3호. 고위험병원체의 취급 기준 중 ‘4년 이상’. -/
abbrev bound23s4p1i3 (years : Nat) : Prop :=
  years ≥ 4

/-- 제23조의5제1항. 고위험병원체 취급 교육 중 ‘매년’의 주기. -/
abbrev annual23s5p1 (years : Nat) : Prop :=
  years = 1

/-- 제25조제1항. 임시예방접종 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조의4제2항. 예방접종통합관리시스템의 구축ㆍ운영 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation33s4p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제34조제2항. 감염병 위기관리대책의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems34p2 (item1 item2 item3 item4 item5 item5s2 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item5s2 ∧ item6

/-- 제34조의2제3항. 감염병위기 시 정보공개 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조의2. 감염병 대비 의료ㆍ방역 물품 공급의 우선순위 등 분배기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem40s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조의5제2항. 감염병관리통합정보시스템 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation40s5p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제41조제2항. 감염병환자등의 관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제41조제3항. 감염병환자등의 관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조제1항. 감염병에 관한 강제처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p1 (item1 item2 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4 ∨ item5

/-- 제42조제6항. 감염병에 관한 강제처분 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation42p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제46조. 건강진단 및 예방접종 등의 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem46 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제49조제3항. 감염병의 예방 조치 중 ‘3개월 이내’. -/
abbrev bound49p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제52조제3항. 소독업의 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제52조제3항제3호. 소독업의 신고 등 중 ‘6개월 이상’. -/
abbrev bound52p3i3 (months : Nat) : Prop :=
  months ≥ 6

/-- 제52조의2제1항. 소독업자의 지위승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem52s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제52조의2제2항. 소독업자의 지위승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem52s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제52조의2제3항. 소독업자의 지위승계 중 ‘1개월 이내’. -/
abbrev bound52s2p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제53조제1항. 소독업의 휴업 등의 신고 중 ‘30일 이상’. -/
abbrev bound53p1 (days : Nat) : Prop :=
  days ≥ 30

/-- 제58조. 시정명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem58 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제58조. 시정명령 중 ‘1개월 이상’. -/
abbrev bound58 (months : Nat) : Prop :=
  months ≥ 1

/-- 제59조제1항. 영업정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem59p1 (item1 item1s2 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제59조제1항. 영업정지 등 중 ‘6개월 이내’. -/
abbrev bound59p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제60조의2제1항. 역학조사관 중 ‘100명 이상’. -/
abbrev bound60s2p1 (people : Nat) : Prop :=
  people ≥ 100

/-- 제60조의2제1항. 역학조사관 중 ‘2명 이상’. -/
abbrev bound60s2p1n2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제60조의2제1항. 역학조사관 중 ‘1명 이상’. -/
abbrev bound60s2p1n3 (people : Nat) : Prop :=
  people ≥ 1

/-- 제60조의2제2항. 역학조사관 중 ‘1명 이상’. -/
abbrev bound60s2p2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제60조의2제3항. 역학조사관 중 각 호의 결합(어느 하나). -/
abbrev anyItem60s2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제68조제2호. 국가가 보조할 경비 중 ‘2분의 1 이상’. -/
abbrev ratio68i2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제70조제1항. 손실보상 중 각 호의 결합(어느 하나). -/
abbrev anyItem70p1 (item1 item1s2 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제70조의2제2항. 손실보상심의위원회 중 ‘20인 이내’. -/
abbrev bound70s2p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제71조제3항. 예방접종 등에 따른 피해의 국가보상 중 ‘120일 이내’. -/
abbrev bound71p3 (days : Nat) : Prop :=
  days ≤ 120

/-- 제75조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem75 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제76조의2제2항. 정보 제공 요청 및 정보 확인 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation76s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제76조의3제1항. 개인정보처리 보고서 작성 및 공개 중 ‘매년’의 주기. -/
abbrev annual76s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제76조의6. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem76s6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제77조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem77 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제77조. 벌칙 중 ‘5년 이하’. -/
abbrev bound77 (years : Nat) : Prop :=
  years ≤ 5

/-- 제77조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount77 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제78조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem78 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제78조. 벌칙 중 ‘3년 이하’. -/
abbrev bound78 (years : Nat) : Prop :=
  years ≤ 3

/-- 제78조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount78 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제79조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem79 (item1 item2 item2s2 item2s3 item3 item3s2 item3s3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item4 ∨ item5

/-- 제79조. 벌칙 중 ‘2년 이하’. -/
abbrev bound79 (years : Nat) : Prop :=
  years ≤ 2

/-- 제79조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount79 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제79조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem79s2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제79조의2. 벌칙 중 ‘1년 이하’. -/
abbrev bound79s2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제79조의2. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount79s2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제79조의3. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem79s3 (item1 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5

/-- 제79조의3. 벌칙 중 ‘1년 이하’. -/
abbrev bound79s3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제79조의3. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount79s3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제79조의4. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem79s4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제79조의4. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount79s4 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제80조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem80 (item1 item2 item2s2 item3 item5 item6 item7 item8 item8s2 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item8s2 ∨ item9

/-- 제80조. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount80 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제81조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem81 (item3 item4 item6 item7 item8 item8s2 item9 item10 item11 : Prop) : Prop :=
  item3 ∨ item4 ∨ item6 ∨ item7 ∨ item8 ∨ item8s2 ∨ item9 ∨ item10 ∨ item11

/-- 제81조. 벌칙 중 ‘200만원 이하’(원 단위). -/
abbrev amount81 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제82조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare82 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제83조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem83p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제83조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount83p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제83조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount83p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제83조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem83p3 (item1 item2 item2s2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5

/-- 제83조제3항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount83p3 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제83조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem83p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제83조제4항. 과태료 중 ‘10만원 이하’(원 단위). -/
abbrev amount83p4 (won : Nat) : Prop :=
  won ≤ 100000

end KoreanLaw.InfectiousDiseases
