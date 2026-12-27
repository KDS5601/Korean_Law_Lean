import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 2018 평창 동계올림픽대회 및 동계패럴림픽대회 지원 등에 관한 특별법.
법문과 제정 부칙 제2조의 유효기간은 따로 표현한다. -/

namespace KoreanLaw.PyeongChang2018

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«대회관련시설» : LegalTerm .pyeongChang2018 :=
  ⟨"대회관련시설", "제2조제1호", "“대회관련시설”이란 대회직접관련시설 및 대회여건조성시설을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«대회직접관련시설» : LegalTerm .pyeongChang2018 :=
  ⟨"대회직접관련시설", "제2조제2호", "“대회직접관련시설”이란 다음 각 목의 어느 하나에 해당하는 시설을 말한다.\n가. 경기장 및 경기장에 부대되는 편의시설\n나. 선수훈련시설ㆍ선수촌ㆍ미디어촌 및 경기장 진입도로\n다. 약물검사시설\n라. 국제방송센터 및 메인프레스센터 시설\n마. 전기ㆍ전자통신시설\n바. 그 밖에 대회와 직접 관련된 시설로서 대통령령으로 정하는 시설"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«대회여건조성시설» : LegalTerm .pyeongChang2018 :=
  ⟨"대회여건조성시설", "제2조제3호", "“대회여건조성시설”이란 다음 각 목의 어느 하나에 해당하는 시설을 말한다.\n가. 대회운영 및 대회 접근망 구축을 위하여 개설ㆍ정비가 필요한 주요 간선도로와 철도, 공항 등 교통시설\n나. 경기장ㆍ연습장ㆍ선수촌과 관련된 도로표지판 및 홍보안내시설\n다. 용수공급을 위한 식수전용 저수지 개발 및 상수도 시설\n라. 그 밖에 대회 여건조성에 필요한 시설로서 대통령령으로 정하는 시설"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«동계올림픽 특별구역» : LegalTerm .pyeongChang2018 :=
  ⟨"동계올림픽 특별구역", "제2조제4호", "“동계올림픽 특별구역”(이하 “특구”라 한다)이란 대회를 성공적으로 개최하고 그 유산을 공고화하기 위하여 이 법에 따라 지정ㆍ고시되는 지역을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«외국인» : LegalTerm .pyeongChang2018 :=
  ⟨"외국인", "제2조제5호", "“외국인”이란 「외국인투자 촉진법」 제2조제1항제1호에 해당하는 자를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«외국인투자기업» : LegalTerm .pyeongChang2018 :=
  ⟨"외국인투자기업", "제2조제6호", "“외국인투자기업”이란 「외국인투자 촉진법」 제2조제1항제6호에 따른 기업을 말한다."⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«조직위원회» : Institution .pyeongChang2018 :=
  ⟨"조직위원회", "제5조제1항", .required, "대회의 준비 및 성공적인 개최를 위한 다음 각 호의 사업과 활동을 하기 위하여 문화체육관광부장관의 인가를 받아 2018 평창 동계올림픽대회 및 동계패럴림픽대회 조직위원회(이하 “조직위원회”라 한다)를 설립한다.\n1. 대회 종합계획 수립 및 세부 운영계획의 수립ㆍ시행\n2. 대회관련시설의 설치ㆍ이용에 관한 계획의 수립ㆍ시행\n3. 대회를 주최하는 국제스포츠기구와의 협력\n4. 그 밖에 대회의 원활한 준비 및 운영을 위하여 필요한 사업"⟩

/-- 제5조제3항. 설치 선언. -/
def «설치».«집행위원회» : Institution .pyeongChang2018 :=
  ⟨"집행위원회", "제5조제3항", .required, "조직위원회에 위원장, 부위원장, 집행위원 및 감사를 두고 이를 임원으로 하며, 최고의결기구인 위원총회 및 업무의 효율적인 추진을 위한 집행위원회를 둔다."⟩

/-- 제26조제1항. 설치 선언. -/
def «설치».«대회 지원위원회» : Institution .pyeongChang2018 :=
  ⟨"대회 지원위원회", "제26조제1항", .required, "대회와 관련된 주요 정책을 심의ㆍ조정하기 위하여 국무총리 소속으로 2018 평창 동계올림픽대회 및 동계패럴림픽대회 지원위원회(이하 “지원위원회”라 한다)를 둔다."⟩

/-- 제26조제4항. 설치 선언. -/
def «설치».«지원실무위원회» : Institution .pyeongChang2018 :=
  ⟨"지원실무위원회", "제26조제4항", .required, "지원위원회에서 심의ㆍ의결할 안건을 검토하고 지원위원회가 위임한 사항을 처리하기 위하여 지원위원회에 2018 평창 동계올림픽대회 및 동계패럴림픽대회 지원실무위원회(이하 “지원실무위원회”라 한다)를 둔다. 이 경우 지원실무위원회의 위원장은 문화체육관광부차관이 된다."⟩

/-- 제39조제2항. 설치 선언. -/
def «설치».«동계올림픽특별교통대책본부» : Institution .pyeongChang2018 :=
  ⟨"동계올림픽특별교통대책본부", "제39조제2항", .required, "도지사는 동계올림픽특별교통대책본부를 구성ㆍ운영한다."⟩

/-- 제42조제1항. 설치 선언. -/
def «설치».«동계올림픽특구위원회» : Institution .pyeongChang2018 :=
  ⟨"동계올림픽특구위원회", "제42조제1항", .required, "다음 각 호의 특구에 관한 주요 정책을 심의ㆍ조정하기 위하여 문화체육관광부장관 소속으로 동계올림픽특구위원회(이하 “특구위원회”라 한다)를 둔다.\n1. 특구에 관한 기본정책과 제도에 관한 사항\n2. 특구종합계획의 승인 및 변경에 관한 사항\n3. 특구의 육성에 필요한 재정지원 및 인력양성에 관한 사항\n4. 특구와 관련한 관계 중앙행정기관의 장 및 도지사와의 의견조정에 관한 사항\n5. 그 밖에 특구의 육성에 관한 사항"⟩

/-- 제42조제3항. 설치 선언. -/
def «설치».«동계올림픽특구기획단» : Institution .pyeongChang2018 :=
  ⟨"동계올림픽특구기획단", "제42조제3항", .required, "특구위원회의 사무를 처리하기 위하여 문화체육관광부 소속으로 동계올림픽특구기획단(이하 “특구기획단”이라 한다)을 둔다. 이 경우 특구기획단의 단장은 문화체육관광부차관이 된다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조. 대회관련시설 사업·특구의 규제완화 특례 및 더 완화된 다른 법률에 대한 단서. -/
abbrev priority (coveredRegulatoryRelief otherLawMoreRelaxed thisActFirst followOtherLaw : Prop) :=
  coveredRegulatoryRelief →
    (¬ otherLawMoreRelaxed → thisActFirst) ∧ (otherLawMoreRelaxed → followOtherLaw)

/-- 제4조제2항. 장애인에 대한 차별 없는 안전하고 편리한 운영을 위한 조치. -/
abbrev accessibility (withoutDiscrimination safe convenient : Prop) :=
  withoutDiscrimination ∧ safe ∧ convenient

/-- 제5조제1항. 조직위원회 설립 인가. -/
abbrev organization (established ministerApproval : Prop) := established → ministerApproval

/-- 제21조. 사업계획서와 예산서의 다음 연도 개시 전 승인 기한(개월). -/
abbrev budget (planApproved budgetApproved : Prop) (monthsBefore : Nat) :=
  planApproved ∧ budgetApproved ∧ 1 ≤ monthsBefore

/-- 제22조. 다음 연도 3월 말까지 결산보고서 및 사업실적 제출. -/
abbrev settlement (report resultsAttached toMinister byEndOfMarchNextYear : Prop) :=
  report ∧ resultsAttached ∧ toMinister ∧ byEndOfMarchNextYear

/-- 제24조. 조직위원회 외의 자의 명칭 사용 제한. -/
abbrev nameBar (organizingCommittee sameName similarName : Prop) :=
  ¬ organizingCommittee ∧ (sameName ∨ similarName)

/-- 제25조의2. 조직위원회 발행 입장권의 부정판매 금지 요건. -/
abbrev ticketResaleBar (committee entrusted habitual commercial : Prop) (purchase resale : Nat) :=
  ¬ committee ∧ ¬ entrusted ∧ (habitual ∨ commercial) ∧ purchase < resale

/-- 제26조제2항. 대회지원위원회 정원과 위원장. -/
abbrev supportCommittee (total : Nat) (primeMinisterChairs : Prop) :=
  1 ≤ total ∧ total ≤ 30 ∧ primeMinisterChairs

/-- 제44조. 특구 지정 고시에 따른 종합계획상 지정 등의 의제. -/
abbrev deemedDesignation (notice coveredByPlan listed deemed : Prop) :=
  notice ∧ coveredByPlan ∧ listed → deemed

/-- 제45조제1항. 특구 내 허가 대상과 대통령령상 제외. -/
abbrev permit (inZone prescribedActOrChange excludedByDecree : Prop) :=
  inZone ∧ prescribedActOrChange ∧ ¬ excludedByDecree

/-- 제46조. 특구 지정 해제의 의견 청취, 협의, 심의·의결. -/
abbrev revocation (localViewsHeard consultedCentralAuthorities deliberated resolved : Prop) :=
  localViewsHeard ∧ consultedCentralAuthorities ∧ deliberated ∧ resolved

/-- 제47조. 필요시 도지사 소속 전담기구 설치 권한. -/
abbrev organizationInProvince (necessary governorMayEstablish : Prop) :=
  necessary → governorMayEstablish

/-- 제60조제1항. 비용 부담 원칙과 지방자치단체 시행 사업의 일부 보조. -/
abbrev developmentCost (developerBearsCost localProject subsidyUnderDecreePermitted : Prop) :=
  developerBearsCost ∧ (localProject → subsidyUnderDecreePermitted)

/-- 제65조. 사업시행에 따른 이주자 및 특구 내 주민의 우선고용. -/
abbrev employmentPreference (displacedByProject zoneResident : Prop) :=
  displacedByProject ∨ zoneResident

/-- 제76조제1항. 중기·장기 지역문화예술진흥계획. -/
abbrev artsPlan (mediumTerm longTerm adopted implemented : Prop) :=
  mediumTerm ∧ longTerm ∧ adopted ∧ implemented

/-- 제81조. 특구 내 일정 규모 이하 경상거래에 대한 직접 지급 허용 요건. -/
abbrev directPayment (zoneCurrentTransaction statutoryExternalMeans : Prop) (amount limit : Nat) :=
  zoneCurrentTransaction ∧ amount ≤ limit ∧ statutoryExternalMeans

/-- 제91조. 업무 관련 행위의 양벌규정과 상당한 주의·감독의 단서. -/
abbrev additionalFine (listedActor inBusiness offence89 offence90 dueCareAndSupervision : Prop) :=
  listedActor ∧ inBusiness ∧ (offence89 ∨ offence90) ∧ ¬ dueCareAndSupervision

/-- 부칙(법률 제11226호) 제2조에 열거된 번호와 명시된 기한.
가지조문에 관한 확장 해석 없이 열거된 본조와 제6조의2만 적는다. -/
abbrev sunsetListed (n : Number) :=
  (n.sub = 0 ∧ (n.main = 5 ∨ n.main = 6 ∨ (7 ≤ n.main ∧ n.main ≤ 39) ∨
    (83 ≤ n.main ∧ n.main ≤ 85) ∨ n.main = 88 ∨ n.main = 90 ∨ n.main = 92)) ∨
  (n.main = 6 ∧ n.sub = 2)
def sunsetDate : Nat × Nat × Nat := (2019, 3, 31)

end KoreanLaw.PyeongChang2018
