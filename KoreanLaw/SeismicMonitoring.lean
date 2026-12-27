import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지진ㆍ지진해일ㆍ화산의 관측 및 경보에 관한 법률 -/

namespace KoreanLaw.SeismicMonitoring

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«지진» : LegalTerm .seismicMonitoring :=
  ⟨"지진", "제2조제1호", "“지진”이란 지구내부의 급격한 운동으로 지진파가 지표면까지 도달하여 지반이 흔들리는 자연지진과 핵실험이나 대규모 폭발 등으로 지반이 흔들리는 인공지진을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«지진해일» : LegalTerm .seismicMonitoring :=
  ⟨"지진해일", "제2조제2호", "“지진해일”이란 해저에서 발생한 지진ㆍ화산폭발 등의 급격한 지각변동으로 발생된 해수의 긴 파동이 비정상적으로 높아져 해안가에 도달하는 현상을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«화산» : LegalTerm .seismicMonitoring :=
  ⟨"화산", "제2조제3호", "“화산”이란 땅속 깊은 곳에 있는 마그마가 지표 또는 지표 가까이에서 분화하여 화산재ㆍ화산가스 등이 발생하는 현상을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«지진ㆍ지진해일ㆍ화산의 관측» : LegalTerm .seismicMonitoring :=
  ⟨"지진ㆍ지진해일ㆍ화산의 관측", "제2조제4호", "“지진ㆍ지진해일ㆍ화산의 관측”이란 지진ㆍ지진해일ㆍ화산을 과학적 방법으로 관찰ㆍ측정하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«지진ㆍ지진해일ㆍ화산의 경보» : LegalTerm .seismicMonitoring :=
  ⟨"지진ㆍ지진해일ㆍ화산의 경보", "제2조제5호", "“지진ㆍ지진해일ㆍ화산의 경보”란 지진ㆍ지진해일ㆍ화산으로 인하여 재해가 발생될 것이 예상될 때 관련 정보를 신속하게 알리는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«관측소» : LegalTerm .seismicMonitoring :=
  ⟨"관측소", "제2조제6호", "“관측소”란 지진ㆍ지진해일ㆍ화산 관측업무를 수행하는 데에 필요한 관측 장비가 설치된 장소를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«관측망» : LegalTerm .seismicMonitoring :=
  ⟨"관측망", "제2조제7호", "“관측망”이란 여러 관측소의 조합으로서 지진ㆍ지진해일ㆍ화산의 정보를 관측ㆍ수집ㆍ송신ㆍ수신 또는 분석하는 지진ㆍ지진해일ㆍ화산 관측체제를 말한다."⟩

/-- 제4조의2제1항. 설치 선언. -/
def «설치».«지진관측경보협의회» : Institution .seismicMonitoring :=
  ⟨"지진관측경보협의회", "제4조의2제1항", .required, "지진ㆍ지진해일ㆍ화산의 관측 및 경보에 관한 다음 각 호의 사항을 심의하기 위하여 기상청장 소속으로 지진관측경보협의회를 둔다.\n1. 기본계획의 수립 및 변경\n2. 지진ㆍ지진해일ㆍ화산 관측망의 구축ㆍ운영 및 조정 기준 마련\n3. 지진경보체제의 구축ㆍ운영 기준 마련\n4. 그 밖에 지진ㆍ지진해일ㆍ화산의 관측 및 경보에 관한 사항으로서 기상청장이 필요하다고 인정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 지진ㆍ지진해일ㆍ화산의 관측 및 경보에 관한 기본계획 수립 등. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

/-- 제15조제2항. 지진ㆍ지진해일ㆍ화산에 관한 긴급방송의 요청. 해당 요청을 받은 자의 이행 의무와 특별한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

/-- 제27조의3. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제11조의2에 따라 검정업무에 종사하는 검정대행기관의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

/-- 제29조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제28조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 지진ㆍ지진해일ㆍ화산의 관측 및 경보에 관한 기본계획 수립 등 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제2항. 지진ㆍ지진해일ㆍ화산의 관측 및 경보에 관한 기본계획 수립 등 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제4조제4항. 지진ㆍ지진해일ㆍ화산의 관측 및 경보에 관한 기본계획 수립 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제11조의2제5항. 검정대행기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s2p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조의2제5항. 검정대행기관의 지정 등 중 ‘3개월 이내’. -/
abbrev bound11s2p5 (months : Nat) : Prop :=
  months ≤ 3

/-- 제11조의3제1항. 검정대행기관의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조의3제1항. 검정대행기관의 지정 취소 등 중 ‘6개월 이내’. -/
abbrev bound11s3p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제15조제2항. 지진ㆍ지진해일ㆍ화산에 관한 긴급방송의 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조의2제3항. 지진 관측자료의 공동 활용 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation17s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제21조제1항. 지진ㆍ지진해일ㆍ화산의 관측 및 경보에 관한 연구개발사업의 추진 중 ‘매년’의 주기. -/
abbrev annual21p1 (years : Nat) : Prop :=
  years = 1

/-- 제26조제3항. 손실보상 중 ‘1개월 이내’. -/
abbrev bound26p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제28조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound28p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제28조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제28조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound28p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제28조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount28p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제29조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare29 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제30조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount30p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제30조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount30p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.SeismicMonitoring
