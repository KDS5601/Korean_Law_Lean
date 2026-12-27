import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 장사 등에 관한 법률 -/

namespace KoreanLaw.FuneralServices

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«매장» : LegalTerm .funeralServices :=
  ⟨"매장", "제2조제1호", "“매장”이란 시신(임신 4개월 이후에 죽은 태아를 포함한다. 이하 같다)이나 유골을 땅에 묻어 장사(葬事)하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«화장» : LegalTerm .funeralServices :=
  ⟨"화장", "제2조제2호", "“화장”이란 시신이나 유골을 불에 태워 장사하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«자연장» : LegalTerm .funeralServices :=
  ⟨"자연장", "제2조제3호", "“자연장(自然葬)”이란 화장한 유골의 골분(骨粉)을 수목ㆍ화초ㆍ잔디 등의 밑이나 주변에 묻거나 해양 등 대통령령으로 정하는 구역에 뿌려 장사하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«개장» : LegalTerm .funeralServices :=
  ⟨"개장", "제2조제4호", "“개장”이란 매장한 시신이나 유골을 다른 분묘 또는 봉안시설에 옮기거나 화장 또는 자연장하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«봉안» : LegalTerm .funeralServices :=
  ⟨"봉안", "제2조제5호", "“봉안”이란 유골을 봉안시설에 안치하는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«분묘» : LegalTerm .funeralServices :=
  ⟨"분묘", "제2조제6호", "“분묘”란 시신이나 유골을 매장하는 시설을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«묘지» : LegalTerm .funeralServices :=
  ⟨"묘지", "제2조제7호", "“묘지”란 분묘를 설치하는 구역을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«화장시설» : LegalTerm .funeralServices :=
  ⟨"화장시설", "제2조제8호", "“화장시설”이란 시신이나 유골을 화장하기 위한 화장로 시설(대통령령으로 정하는 부대시설을 포함한다)을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«봉안시설» : LegalTerm .funeralServices :=
  ⟨"봉안시설", "제2조제9호", "“봉안시설”이란 유골을 안치(매장은 제외한다)하는 다음 각 목의 시설을 말한다.\n가. 분묘의 형태로 된 봉안묘\n나. 「건축법」 제2조제1항제2호의 건축물인 봉안당\n다. 탑의 형태로 된 봉안탑\n라. 벽과 담의 형태로 된 봉안담"⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«자연장지» : LegalTerm .funeralServices :=
  ⟨"자연장지", "제2조제13호", "“자연장지(自然葬地)”란 자연장으로 장사할 수 있는 구역을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«수목장림» : LegalTerm .funeralServices :=
  ⟨"수목장림", "제2조제14호", "“수목장림”이란 「산림자원의 조성 및 관리에 관한 법률」 제2조제1호에 따른 산림에 조성하는 자연장지를 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«장사시설» : LegalTerm .funeralServices :=
  ⟨"장사시설", "제2조제15호", "“장사시설”이란 묘지ㆍ화장시설ㆍ봉안시설ㆍ자연장지 및 제28조의2ㆍ제29조에 따른 장례식장을 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«연고자» : LegalTerm .funeralServices :=
  ⟨"연고자", "제2조제16호", "“연고자”란 사망한 자와 다음 각 목의 관계에 있는 자를 말하며, 연고자의 권리ㆍ의무는 다음 각 목의 순서로 행사한다. 다만, 순위가 같은 자녀 또는 직계비속이 2명 이상이면 최근친(最近親)의 연장자가 우선 순위를 갖는다.\n가. 배우자\n나. 자녀\n다. 부모\n라. 자녀 외의 직계비속\n마. 부모 외의 직계존속\n바. 형제ㆍ자매\n사. 사망하기 전에 치료ㆍ보호 또는 관리하고 있었던 행정기관 또는 치료ㆍ보호기관의 장으로서 대통령령으로 정하는 사람\n아. 가목부터 사목까지에 해당하지 아니하는 자로서 시신이나 유골을 사실상 관리하는 자"⟩

/-- 제33조의4제1항. 설치 선언. -/
def «설치».«지원센터» : Institution .funeralServices :=
  ⟨"지원센터", "제33조의4제1항", .optional, "보건복지부장관은 장사 등에 관한 다음 각 호의 업무를 수행하는 지원센터(이하 “장사지원센터”라 한다)를 설치ㆍ운영할 수 있다.\n1. 장사정보시스템의 운영\n2. 국내외 재해ㆍ재난 등의 발생 시 사망자 장례지원\n3. 무연고 사망자 장례지원\n4. 장사정책ㆍ장례문화의 연구 및 콘텐츠 개발\n5. 장사시설 종사인력에 대한 교육\n6. 친자연적 장례문화의 교육 및 홍보\n7. 장사 등 관련 상담서비스\n8. 그 밖에 보건복지부장관이 정하는 장사 등에 관한 업무"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조. 사망·사산 후 매장 또는 화장까지 대기시간과 법률 특칙·임신 7개월 전 사망 태아·대통령령상 예외. -/
abbrev waitingPeriod (specialLaw fetalDeathBeforeSevenMonths prescribedBody burial cremation : Prop)
    (elapsedHours : Nat) : Prop :=
  (burial ∨ cremation) ∧ ¬specialLaw ∧ ¬fetalDeathBeforeSevenMonths ∧ ¬prescribedBody →
    elapsedHours ≥ 24

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제16호. ‘연고자’의 정의 중 ‘2명 이상’. -/
abbrev bound2i16 (people : Nat) : Prop :=
  people ≥ 2

/-- 제4조제2항. 국가와 지방자치단체의 책무 중 ‘매년’의 주기. -/
abbrev annual4p2 (years : Nat) : Prop :=
  years = 1

/-- 제5조제1항. 묘지 등의 수급계획 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제8조제1항. 매장ㆍ화장 및 개장의 신고 중 ‘30일 이내’. -/
abbrev bound8p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제14조제2항. 사설묘지의 설치 등 중 ‘30일 이내’. -/
abbrev bound14p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제16조제2항. 자연장지의 조성 등 중 ‘30일 이내’. -/
abbrev bound16p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제16조제6항. 자연장지의 조성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조. 묘지 등의 설치 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제19조제4항. 분묘의 설치기간 중 ‘5년 이상 30년 미만’. -/
abbrev bound19p4 (years : Nat) : Prop :=
  years ≥ 5 ∧ years < 30

/-- 제20조제1항. 설치기간이 종료된 분묘의 처리 중 ‘1년 이내’. -/
abbrev bound20p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제21조. 묘지의 사전 매매 등의 금지 중 ‘70세 이상’. -/
abbrev bound21 (age : Nat) : Prop :=
  age ≥ 70

/-- 제23조의2. 공설화장시설의 사용료에 대한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제3항. 법인묘지 등의 사용료ㆍ관리비의 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제1항. 장사시설의 폐지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제3항. 장사시설의 폐지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제26조제3항. 장사시설의 폐지 등 중 ‘3개월 이상’. -/
abbrev bound26p3 (months : Nat) : Prop :=
  months ≥ 3

/-- 제27조제1항. 타인의 토지 등에 설치된 분묘 등의 처리 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제2항. 타인의 토지 등에 설치된 분묘 등의 처리 등 중 ‘3개월 이상’. -/
abbrev bound27p2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제29조제5항. 장례식장영업의 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조제6항. 장례식장영업의 신고 등 중 ‘20일 이내’. -/
abbrev bound29p6 (days : Nat) : Prop :=
  days ≤ 20

/-- 제29조의4. 장례지도사의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem29s4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제29조의5제1항. 장례지도사의 자격취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem29s5p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조. 장사시설 등의 정비 및 제한명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조. 사설묘지 설치자 등에 대한 처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem31 (item1 item2 item3 item4 item4s2 item4s3 item4s4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item4s3 ∨ item4s4 ∨ item5

/-- 제32조제1항. 장례식장영업자에 대한 시정명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item1s2 item2 item3 item4 item4s2 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5

/-- 제32조제3항. 장례식장영업자에 대한 시정명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조의2제2항. 장사정보시스템의 구축ㆍ운영 등 중 각 호의 결합(모두). -/
abbrev allItems33s2p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제34조제2항. 역사적 보존가치가 있는 묘지 등에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제35조제1항. 과징금 처분 중 ‘2억원 이하’(원 단위). -/
abbrev amount35p1 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제39조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem39 (item1 item2 item2s2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3

/-- 제39조. 벌칙 중 ‘2년 이하’. -/
abbrev bound39 (years : Nat) : Prop :=
  years ≤ 2

/-- 제39조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount39 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제40조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem40 (item1 item2 item3 item4 item5 item6 item7 item7s2 item8 item8s2 item8s3 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8 ∨ item8s2 ∨ item8s3 ∨ item9 ∨ item10

/-- 제40조. 벌칙 중 ‘1년 이하’. -/
abbrev bound40 (years : Nat) : Prop :=
  years ≤ 1

/-- 제40조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount40 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제40조제1호. 벌칙 중 ‘24시간 이내’. -/
abbrev bound40i1 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제41조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare41 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제42조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount42p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제43조제1항. 이행강제금 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.FuneralServices
