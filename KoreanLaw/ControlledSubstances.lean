import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 마약류 관리에 관한 법률 -/

namespace KoreanLaw.ControlledSubstances

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«마약류» : LegalTerm .controlledSubstances :=
  ⟨"마약류", "제2조제1호", "“마약류”란 마약ㆍ향정신성의약품 및 대마를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«마약» : LegalTerm .controlledSubstances :=
  ⟨"마약", "제2조제2호", "“마약”이란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 양귀비: 양귀비과(科)의 파파베르 솜니페룸 엘(Papaver somniferum L.), 파파베르 세티게룸 디시(Papaver setigerum DC.) 또는 파파베르 브락테아툼(Papaver bracteatum)\n나. 아편: 양귀비의 액즙(液汁)이 응결(凝結)된 것과 이를 가공한 것. 다만, 의약품으로 가공한 것은 제외한다.\n다. 코카 잎[엽]: 코카 관목[(灌木): 에리드록시론속(屬)의 모든 식물을 말한다]의 잎. 다만, 엑고닌ㆍ코카인 및 엑고닌 알칼로이드 성분이 모두 제거된 잎은 제외한다.\n라. 양귀비, 아편 또는 코카 잎에서 추출되는 모든 알카로이드 및 그와 동일한 화학적 합성품으로서 대통령령으로 정하는 것\n마. 가목부터 라목까지에 규정된 것 외에 그와 동일하게 남용되거나 해독(害毒) 작용을 일으킬 우려가 있는 화학적 합성품으로서 대통령령으로 정하는 것\n바. 가목부터 마목까지에 열거된 것을 함유하는 혼합물질 또는 혼합제제. 다만, 다른 약물이나 물질과 혼합되어 가목부터 마목까지에 열거된 것으로 다시 제조하거나 제제(製劑)할 수 없고, 그것에 의하여 신체적 또는 정신적 의존성을 일으키지 아니하는 것으로서 총리령으로 정하는 것[이하 “한외마약”(限外麻藥)이라 한다]은 제외한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«향정신성의약품» : LegalTerm .controlledSubstances :=
  ⟨"향정신성의약품", "제2조제3호", "“향정신성의약품”이란 인간의 중추신경계에 작용하는 것으로서 이를 오용하거나 남용할 경우 인체에 심각한 위해가 있다고 인정되는 다음 각 목의 어느 하나에 해당하는 것으로서 대통령령으로 정하는 것을 말한다.\n가. 오용하거나 남용할 우려가 심하고 의료용으로 쓰이지 아니하며 안전성이 결여되어 있는 것으로서 이를 오용하거나 남용할 경우 심한 신체적 또는 정신적 의존성을 일으키는 약물 또는 이를 함유하는 물질\n나. 오용하거나 남용할 우려가 심하고 매우 제한된 의료용으로만 쓰이는 것으로서 이를 오용하거나 남용할 경우 심한 신체적 또는 정신적 의존성을 일으키는 약물 또는 이를 함유하는 물질\n다. 가목과 나목에 규정된 것보다 오용하거나 남용할 우려가 상대적으로 적고 의료용으로 쓰이는 것으로서 이를 오용하거나 남용할 경우 그리 심하지 아니한 신체적 의존성을 일으키거나 심한 정신적 의존성을 일으키는 약물 또는 이를 함유하는 물질\n라. 다목에 규정된 것보다 오용하거나 남용할 우려가 상대적으로 적고 의료용으로 쓰이는 것으로서 이를 오용하거나 남용할 경우 다목에 규정된 것보다 신체적 또는 정신적 의존성을 일으킬 우려가 적은 약물 또는 이를 함유하는 물질\n마. 가목부터 라목까지에 열거된 것을 함유하는 혼합물질 또는 혼합제제. 다만, 다른 약물 또는 물질과 혼합되어 가목부터 라목까지에 열거된 것으로 다시 제조하거나 제제할 수 없고, 그것에 의하여 신체적 또는 정신적 의존성을 일으키지 아니하는 것으로서 총리령으로 정하는 것은 제외한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«대마» : LegalTerm .controlledSubstances :=
  ⟨"대마", "제2조제4호", "“대마”란 다음 각 목의 어느 하나에 해당하는 것을 말한다. 다만, 대마초[칸나비스 사티바 엘(Cannabis sativa L)을 말한다. 이하 같다]의 종자(種子)ㆍ뿌리 및 성숙한 대마초의 줄기와 그 제품은 제외한다.\n가. 대마초와 그 수지(樹脂)\n나. 대마초 또는 그 수지를 원료로 하여 제조된 모든 제품\n다. 가목 또는 나목에 규정된 것과 동일한 화학적 합성품으로서 대통령령으로 정하는 것\n라. 가목부터 다목까지에 규정된 것을 함유하는 혼합물질 또는 혼합제제"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«마약류취급자» : LegalTerm .controlledSubstances :=
  ⟨"마약류취급자", "제2조제5호", "“마약류취급자”란 다음 가목부터 사목까지의 어느 하나에 해당하는 자로서 이 법에 따라 허가 또는 지정을 받은 자와 아목 및 자목에 해당하는 자를 말한다.\n가. 마약류수출입업자: 마약 또는 향정신성의약품의 수출입을 업(業)으로 하는 자\n나. 마약류제조업자: 마약 또는 향정신성의약품의 제조[제제 및 소분(小分)을 포함한다. 이하 같다]를 업으로 하는 자\n다. 마약류원료사용자: 한외마약 또는 의약품을 제조할 때 마약 또는 향정신성의약품을 원료로 사용하는 자\n라. 대마재배자: 섬유 또는 종자를 채취할 목적으로 대마초를 재배하는 자\n마. 마약류도매업자: 마약류소매업자, 마약류취급의료업자, 마약류관리자 또는 마약류취급학술연구자에게 마약 또는 향정신성의약품을 판매하는 것을 업으로 하는 자\n바. 마약류관리자: 「의료법」에 따른 의료기관(이하 “의료기관”이라 한다)에 종사하는 약사로서 그 의료기관에서 환자에게 투약하거나 투약하기 위하여 제공하는 마약 또는 향정신성의약품을 조제ㆍ수수(授受)하고 관리하는 책임을 진 자\n사. 마약류취급학술연구자: 학술연구를 위하여 마약 또는 향정신성의약품을 사용하거나, 대마초를 재배하거나 대마를 수입하여 사용하는 자\n아. 마약류소매업자: 「약사법」에 따라 등록한 약국개설자로서 마약류취급의료업자의 처방전에 따라 마약 또는 향정신성의약품을 조제하여 판매하는 것을 업으로 하는 자\n자. 마약류취급의료업자: 의료기관에서 의료에 종사하는 의사ㆍ치과의사ㆍ한의사 또는 「수의사법」에 따라 동물 진료에 종사하는 수의사로서 의료나 동물 진료를 목적으로 마약 또는 향정신성의약품을 투약하거나 투약하기 위하여 제공하거나 마약 또는 향정신성의약품을 기재한 처방전을 발급하는 자"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«원료물질» : LegalTerm .controlledSubstances :=
  ⟨"원료물질", "제2조제6호", "“원료물질”이란 마약류가 아닌 물질 중 마약 또는 향정신성의약품의 제조에 사용되는 물질로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«원료물질취급자» : LegalTerm .controlledSubstances :=
  ⟨"원료물질취급자", "제2조제7호", "“원료물질취급자”란 원료물질의 제조ㆍ수출입ㆍ매매에 종사하거나 이를 사용하는 자를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«군수용마약류» : LegalTerm .controlledSubstances :=
  ⟨"군수용마약류", "제2조제8호", "“군수용마약류”란 국방부 및 그 직할 기관과 육군ㆍ해군ㆍ공군에서 관리하는 마약류를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«치료보호» : LegalTerm .controlledSubstances :=
  ⟨"치료보호", "제2조제9호", "“치료보호”란 마약류 중독자의 마약류에 대한 정신적ㆍ신체적 의존성을 극복시키고 재발을 예방하여 건강한 사회인으로 복귀시키기 위한 입원 치료와 통원(通院) 치료를 말한다."⟩

/-- 제2조의4제1항. 설치 선언. -/
def «설치».«마약류대책협의회» : Institution .controlledSubstances :=
  ⟨"마약류대책협의회", "제2조의4제1항", .required, "마약류의 오남용을 방지하고 마약류 문제에 대응하기 위하여 국무총리 소속으로 마약류대책협의회(이하 “협의회”라 한다)를 둔다."⟩

/-- 제2조의4제6항. 설치 선언. -/
def «설치».«실무협의회» : Institution .controlledSubstances :=
  ⟨"실무협의회", "제2조의4제6항", .optional, "협의회의 업무를 효율적으로 지원하기 위하여 협의회에 분과위원회 및 실무협의회를 둘 수 있다."⟩

/-- 제2조의4제6항. 설치 선언. -/
def «설치».«분과위원회» : Institution .controlledSubstances :=
  ⟨"분과위원회", "제2조의4제6항", .optional, "협의회의 업무를 효율적으로 지원하기 위하여 협의회에 분과위원회 및 실무협의회를 둘 수 있다."⟩

/-- 제5조의3제1항. 설치 선언. -/
def «설치».«마약류안전관리심의위원회» : Institution .controlledSubstances :=
  ⟨"마약류안전관리심의위원회", "제5조의3제1항", .required, "다음 각 호의 사항을 심의하기 위하여 식품의약품안전처에 마약류안전관리심의위원회(이하 “심의위원회”라 한다)를 둔다.\n1. 마약류의 오남용 방지를 위한 조치기준에 관한 사항\n2. 마약류의 안전사용 기준에 관한 사항\n3. 제11조의2제1항에 따른 마약류 통합정보의 제공 및 활용에 관한 사항\n4. 그 밖에 식품의약품안전처장이 필요하다고 인정하는 사항"⟩

/-- 제40조제9항. 설치 선언. -/
def «설치».«중앙치료보호심사위원회» : Institution .controlledSubstances :=
  ⟨"중앙치료보호심사위원회", "제40조제9항", .required, "제8항에 따른 판별검사 및 치료보호에 관한 사항을 심의하기 위하여 보건복지부에 중앙치료보호심사위원회를 두고, 특별시, 광역시, 특별자치시, 도 및 특별자치도에 지방치료보호심사위원회를 둔다."⟩

/-- 제40조제9항. 설치 선언. -/
def «설치».«지방치료보호심사위원회» : Institution .controlledSubstances :=
  ⟨"지방치료보호심사위원회", "제40조제9항", .required, "제8항에 따른 판별검사 및 치료보호에 관한 사항을 심의하기 위하여 보건복지부에 중앙치료보호심사위원회를 두고, 특별시, 광역시, 특별자치시, 도 및 특별자치도에 지방치료보호심사위원회를 둔다."⟩

/-- 제51조의6제1항. 설치 선언. -/
def «설치».«한국마약퇴치운동본부» : Institution .controlledSubstances :=
  ⟨"한국마약퇴치운동본부", "제51조의6제1항", .required, "마약류에 대한 다음 각 호의 사업을 수행하기 위하여 한국마약퇴치운동본부를 둔다.\n1. 마약류의 폐해에 대한 대국민 홍보ㆍ계몽 및 교육 사업\n2. 마약류 중독자의 사회복귀를 위한 사회복지 사업\n3. 마약류 관련 예방교육을 위한 자료의 개발 및 보급\n4. 마약류 중독자 재활 및 예방 관련 전문인력의 양성 지원\n5. 그 밖에 식품의약품안전처장이 필요하다고 인정하는 불법 마약류 및 약물 오용ㆍ남용 퇴치와 관련된 사업"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제33조제1항. 마약류취급의료업자 수에 따른 마약류관리자 배치와 향정신성의약품 전용 기관 예외. -/
abbrev manager (psychotropicsOnly managerAppointed : Prop) (practitioners : Nat) : Prop :=
  practitioners ≥ 4 ∧ ¬psychotropicsOnly → managerAppointed

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조의3제1항. 마약류관리기본계획 중 ‘5년마다’. -/
abbrev cycle2s3p1 (years : Nat) : Prop :=
  years = 5

/-- 제2조의3제3항. 마약류관리기본계획 중 각 호의 결합(모두). -/
abbrev allItems2s3p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제2조의3제4항. 마약류관리기본계획 중 ‘매년’의 주기. -/
abbrev annual2s3p4 (years : Nat) : Prop :=
  years = 1

/-- 제2조의4제3항. 마약류대책협의회 중 ‘20인 이내’. -/
abbrev bound2s4p3 (people : Nat) : Prop :=
  people ≤ 20

/-- 제2조의6제3항. 청소년 마약중독예방교육과 학교교육의 연계 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation2s6p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제3조. 일반 행위의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem3 (item1 item2 item3 item4 item5 item6 item7 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제4조제1항. 마약류취급자가 아닌 자의 마약류 취급 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제4조제2항. 마약류취급자가 아닌 자의 마약류 취급 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제5조제3항. 마약류 등의 취급 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제5조의2제2항. 임시마약류 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제5조의2제3항. 임시마약류 지정 등 중 ‘14일 이상’. -/
abbrev bound5s2p3 (days : Nat) : Prop :=
  days ≥ 14

/-- 제5조의2제5항. 임시마약류 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s2p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제5조의2제6항. 임시마약류 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s2p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제5조의2제7항. 임시마약류 지정 등 중 ‘14일 이상’. -/
abbrev bound5s2p7 (days : Nat) : Prop :=
  days ≥ 14

/-- 제5조의3제2항. 마약류안전관리심의위원회 중 ‘30명 이내’. -/
abbrev bound5s3p2 (people : Nat) : Prop :=
  people ≤ 30

/-- 제5조의3제3항. 마약류안전관리심의위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s3p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제6조제1항. 마약류취급자의 허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제6조제3항. 마약류취급자의 허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조제4항. 허가증 등의 양도 금지와 폐업 등의 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제4항. 마약류 취급의 보고 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조의5. 마약류 통합정보의 가공 및 활용 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제1항. 사고 마약류 등의 처리 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제2항. 사고 마약류 등의 처리 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제1항. 봉함 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제28조제4항. 마약류의 소매 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조제1항. 마약류관리자 중 ‘4명 이상’. -/
abbrev bound33p1 (people : Nat) : Prop :=
  people ≥ 4

/-- 제33조제2항. 마약류관리자 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조. 마약 사용의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem39 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조제4항. 마약류 중독자의 치료보호 중 ‘3년마다’. -/
abbrev cycle40p4 (years : Nat) : Prop :=
  years = 3

/-- 제40조제5항. 마약류 중독자의 치료보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조제7항. 마약류 중독자의 치료보호 중 ‘1개월 이내’. -/
abbrev bound40p7 (months : Nat) : Prop :=
  months ≤ 1

/-- 제40조제7항. 마약류 중독자의 치료보호 중 ‘12개월 이내’. -/
abbrev bound40p7n2 (months : Nat) : Prop :=
  months ≤ 12

/-- 제40조의2제5항. 형벌과 수강명령 등의 병과 중 ‘6개월 이내’. -/
abbrev bound40s2p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제42조제2항. 폐기 명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제44조제1항. 허가 등의 취소와 업무정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제46조제1항. 과징금처분 중 ‘2억원 이하’(원 단위). -/
abbrev amount46p1 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제46조제5항. 과징금처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제46조제5항. 과징금처분 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation46p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제51조제3항. 원료물질의 관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제51조의2제3항. 마약류 오남용 예방 및 사회재활사업 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation51s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제51조의3제1항. 마약퇴치의 날 중 ‘매년’의 주기. -/
abbrev annual51s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제51조의4제1항. 실태조사 중 ‘3년마다’. -/
abbrev cycle51s4p1 (years : Nat) : Prop :=
  years = 3

/-- 제51조의7제1항. 하수역학 마약류 사용 행태조사 중 ‘매년’의 주기. -/
abbrev annual51s7p1 (years : Nat) : Prop :=
  years = 1

/-- 제51조의7제2항. 하수역학 마약류 사용 행태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation51s7p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제55조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem55 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제57조의2. 적용의 일부 제외 중 각 호의 결합(어느 하나). -/
abbrev anyItem57s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제58조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem58p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제58조제1항. 벌칙 중 ‘5년 이상’. -/
abbrev bound58p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제58조제2항. 벌칙 중 ‘10년 이상’. -/
abbrev bound58p2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제58조제4항. 벌칙 중 ‘10년 이하’. -/
abbrev bound58p4 (years : Nat) : Prop :=
  years ≤ 10

/-- 제58조의2제1항. 벌칙 중 ‘2년 이상’. -/
abbrev bound58s2p1 (years : Nat) : Prop :=
  years ≥ 2

/-- 제58조의2제2항. 벌칙 중 ‘3년 이상’. -/
abbrev bound58s2p2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제59조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem59p1 (item1 item2 item3 item4 item5 item6 item7 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14

/-- 제59조제1항. 벌칙 중 ‘1년 이상’. -/
abbrev bound59p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제59조제2항. 벌칙 중 ‘3년 이상’. -/
abbrev bound59p2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제59조제4항. 벌칙 중 ‘10년 이하’. -/
abbrev bound59p4 (years : Nat) : Prop :=
  years ≤ 10

/-- 제60조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제60조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound60p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제60조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount60p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제61조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem61p1 (item1 item2 item2s2 item3 item4 item5 item6 item7 item8 item8s2 item9 item10 item10s2 item10s3 item10s4 item10s5 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item8s2 ∨ item9 ∨ item10 ∨ item10s2 ∨ item10s3 ∨ item10s4 ∨ item10s5 ∨ item11 ∨ item12

/-- 제61조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound61p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제61조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount61p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제62조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem62p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제62조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound62p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제62조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount62p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제63조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p1 (item1 item2 item3 item4 item5 item6 item7 item8 item8s2 item9 item10 item10s2 item11 item12 item13 item14 item15 item16 item17 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item8s2 ∨ item9 ∨ item10 ∨ item10s2 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17

/-- 제63조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound63p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제63조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount63p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제63조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제64조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem64 (item1 item2 item3 item3s2 item4 item5 item6 item7 item8 item9 item10 item11 item12 item12s2 item13 item14 item15 item16 item17 item18 item19 item20 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item12s2 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18 ∨ item19 ∨ item20

/-- 제64조. 벌칙 중 ‘1년 이하’. -/
abbrev bound64 (years : Nat) : Prop :=
  years ≤ 1

/-- 제64조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount64 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제65조의2제1호. 벌칙 중 ‘1년 이하’. -/
abbrev bound65s2i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제65조의2제1호. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount65s2i1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제65조의2제2호. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount65s2i2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제66조제1항. 자격정지 또는 벌금의 병과 중 ‘10년 이하’. -/
abbrev bound66p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제66조제1항. 자격정지 또는 벌금의 병과 중 ‘1억원 이하’(원 단위). -/
abbrev amount66p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제66조제2항. 자격정지 또는 벌금의 병과 중 ‘5년 이하’. -/
abbrev bound66p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제68조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare68 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제69조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem69p1 (item1 item3 item5 item6 item6s2 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item3 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제69조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount69p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.ControlledSubstances
