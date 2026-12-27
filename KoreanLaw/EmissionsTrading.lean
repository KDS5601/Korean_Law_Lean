import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 온실가스 배출권의 할당 및 거래에 관한 법률 -/

namespace KoreanLaw.EmissionsTrading

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«온실가스» : LegalTerm .emissionsTrading :=
  ⟨"온실가스", "제2조제1호", "“온실가스”란 「기후위기 대응을 위한 탄소중립ㆍ녹색성장 기본법」(이하 “기본법”이라 한다) 제2조제5호에 따른 온실가스[삼불화질소(NF3)는 제외한다]를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«온실가스 배출» : LegalTerm .emissionsTrading :=
  ⟨"온실가스 배출", "제2조제2호", "“온실가스 배출”이란 기본법 제2조제6호에 따른 온실가스 배출을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«배출권» : LegalTerm .emissionsTrading :=
  ⟨"배출권", "제2조제3호", "“배출권”이란 기본법 제7조제1항에 따른 2050 탄소중립 국가비전(이하 “국가비전”이라 한다) 및 같은 법 제8조제1항에 따른 중장기 국가 온실가스 감축 목표(이하 “국가온실가스감축목표”라 한다)를 달성하기 위하여 제5조제1항제1호에 따라 설정된 온실가스 배출허용총량의 범위에서 개별 온실가스 배출업체에 할당되는 온실가스 배출허용량을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«계획기간» : LegalTerm .emissionsTrading :=
  ⟨"계획기간", "제2조제4호", "“계획기간”이란 국가온실가스감축목표를 달성하기 위하여 5년 단위로 온실가스 배출업체에 배출권을 할당하고 그 이행실적을 관리하기 위하여 설정되는 기간을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«이행연도» : LegalTerm .emissionsTrading :=
  ⟨"이행연도", "제2조제5호", "“이행연도”란 계획기간별 국가온실가스감축목표를 달성하기 위하여 1년 단위로 온실가스 배출업체에 배출권을 할당하고 그 이행실적을 관리하기 위하여 설정되는 계획기간 내의 각 연도를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«1 이산화탄소상당량톤(tCO₂-eq)» : LegalTerm .emissionsTrading :=
  ⟨"1 이산화탄소상당량톤(tCO₂-eq)", "제2조제6호", "“1 이산화탄소상당량톤(tCO₂-eq)”이란 이산화탄소 1톤 또는 기본법 제2조제5호에 따른 기타 온실가스의 지구 온난화 영향이 이산화탄소 1톤에 상당하는 양을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«총 무상할당비율» : LegalTerm .emissionsTrading :=
  ⟨"총 무상할당비율", "제2조제7호", "“총 무상할당비율”이란 제5조제1항제1호에 따라 설정된 온실가스 배출허용총량 중 무상으로 할당하는 배출권의 비율을 말한다."⟩

/-- 제6조. 설치 선언. -/
def «설치».«배출권 할당위원회» : Institution .emissionsTrading :=
  ⟨"배출권 할당위원회", "제6조", .required, "배출권거래제에 관한 다음 각 호의 사항을 심의ㆍ조정하기 위하여 기획예산처에 배출권 할당위원회(이하 “할당위원회”라 한다)를 둔다.\n1. 할당계획에 관한 사항\n2. 제23조에 따른 시장 안정화 조치에 관한 사항\n3. 제25조에 따른 배출량의 인증 및 제29조에 따른 상쇄와 관련된 정책의 조정 및 지원에 관한 사항\n4. 제36조에 따른 국제 탄소시장과의 연계 및 국제협력에 관한 사항\n5. 그 밖에 배출권거래제와 관련하여 위원장이 할당위원회의 심의ㆍ조정을 거칠 필요가 있다고 인정하는 사항"⟩

/-- 제24조의4제1항. 설치 선언. -/
def «설치».«온실가스검증협회» : Institution .emissionsTrading :=
  ⟨"온실가스검증협회", "제24조의4제1항", .optional, "검증기관 및 검증심사원 등과 관련된 업무에 종사하는 자는 온실가스 배출량 및 감축량 등의 검증에 관한 조사ㆍ연구ㆍ교육ㆍ홍보와 그 밖에 온실가스 배출량 및 감축량 등의 검증과 관련된 업무의 건전한 발전을 위하여 온실가스검증협회(이하 “협회”라 한다)를 설립할 수 있다."⟩

/-- 제26조제1항. 설치 선언. -/
def «설치».«배출량 인증위원회» : Institution .emissionsTrading :=
  ⟨"배출량 인증위원회", "제26조제1항", .required, "제25조에 따른 적합성 평가 및 실제 온실가스 배출량의 인증, 제29조에 따른 상쇄에 관한 전문적인 사항을 심의ㆍ조정하기 위하여 주무관청에 배출량 인증위원회(이하 “인증위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 배출권거래제 기본계획의 수립 등. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 배출권거래제 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제2항. 배출권거래제 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item3s2 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item3s2 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제7조제1항. 할당위원회의 구성 및 운영 중 ‘20명 이내’. -/
abbrev bound7p1 (people : Nat) : Prop :=
  people ≤ 20

/-- 제8조제1항. 할당대상업체의 지정 및 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조제2항. 할당대상업체의 지정 및 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조의2제2항. 할당대상업체의 권리와 의무의 승계 중 ‘15일 이내’. -/
abbrev bound8s2p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제12조제5항. 배출권의 할당 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제1항. 배출권의 추가 할당 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제17조제1항. 배출권 할당의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제17조제2항. 배출권 할당의 취소 중 ‘1개월 이내’. -/
abbrev bound17p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제22조제4항. 배출권 거래소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조제5항. 배출권 거래소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p5 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제22조제5항. 배출권 거래소 등 중 ‘6개월 이내’. -/
abbrev bound22p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제22조의2제1항. 배출권시장 조성자 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조의3제3항. 배출권거래중개회사 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s3p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제22조의3제3항. 배출권거래중개회사 중 ‘6개월 이내’. -/
abbrev bound22s3p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제22조의3제4항. 배출권거래중개회사 중 ‘6개월 이내’. -/
abbrev bound22s3p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제22조의3제8항. 배출권거래중개회사 중 ‘매년’의 주기. -/
abbrev annual22s3p8 (years : Nat) : Prop :=
  years = 1

/-- 제22조의3제10항. 배출권거래중개회사 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s3p10 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제23조제1항. 배출권 거래시장의 안정화 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제1항. 배출량의 보고 및 검증 중 ‘3개월 이내’. -/
abbrev bound24p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제24조의2제4항. 검증기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s2p4 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제24조의2제5항. 검증기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s2p5 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제24조의2제5항. 검증기관 중 ‘1년 이내’. -/
abbrev bound24s2p5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제24조의3제3항. 검증심사원 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s3p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조의3제4항. 검증심사원 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s3p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제24조의3제4항. 검증심사원 중 ‘1년 이내’. -/
abbrev bound24s3p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제25조제4항. 배출량의 인증 등 중 ‘5개월 이내’. -/
abbrev bound25p4 (months : Nat) : Prop :=
  months ≤ 5

/-- 제27조제1항. 배출권의 제출 중 ‘8개월 이내’. -/
abbrev bound27p1 (months : Nat) : Prop :=
  months ≤ 8

/-- 제30조제1항. 외부사업 온실가스 감축량의 인증 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조제1항. 과징금 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조제1항. 과징금 중 ‘3배 이하’. -/
abbrev bound33p1 (multiple : Nat) : Prop :=
  multiple ≤ 3

/-- 제37조의2. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem37s2 (item1 item1s2 item1s3 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3

/-- 제38조제1항. 이의신청 특례 중 ‘30일 이내’. -/
abbrev bound38p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제38조제2항. 이의신청 특례 중 ‘30일 이내’. -/
abbrev bound38p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제39조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem39 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조의2. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem40s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제41조제1항. 벌칙 중 ‘1년 이상’. -/
abbrev bound41p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제41조제1항. 벌칙 중 ‘4배 이상 6배 이하’. -/
abbrev bound41p1n2 (multiple : Nat) : Prop :=
  multiple ≥ 4 ∧ multiple ≤ 6

/-- 제41조제1항. 벌칙 중 ‘5억원 이하’(원 단위). -/
abbrev amount41p1 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제41조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제41조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound41p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제41조제2항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount41p2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제41조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제41조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound41p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제41조제3항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount41p3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제41조제4항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제41조제4항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount41p4 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제42조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare42 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제43조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제43조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount43p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.EmissionsTrading
