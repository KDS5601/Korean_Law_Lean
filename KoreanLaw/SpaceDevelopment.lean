import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 우주개발 진흥법 -/

namespace KoreanLaw.SpaceDevelopment

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«우주개발» : LegalTerm .spaceDevelopment :=
  ⟨"우주개발", "제2조제1호", "“우주개발”이란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 인공우주물체의 설계ㆍ제작ㆍ발사ㆍ운용 등에 관한 연구활동 및 기술개발활동\n나. 우주공간의 이용ㆍ탐사 및 이를 촉진하기 위한 활동"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«우주개발사업» : LegalTerm .spaceDevelopment :=
  ⟨"우주개발사업", "제2조제2호", "“우주개발사업”이란 우주개발의 진흥을 위한 사업과 이와 관련되는 교육ㆍ기술ㆍ정보화ㆍ산업 등의 발전을 추진하기 위한 사업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«우주물체» : LegalTerm .spaceDevelopment :=
  ⟨"우주물체", "제2조제3호", "“우주물체”란 다음 각 목의 것을 말한다.\n가. “인공우주물체”란 우주공간에서 사용하는 것을 목적으로 설계ㆍ제작된 물체(우주발사체, 인공위성, 우주선 및 그 구성품을 포함한다)를 말한다.\n나. “자연우주물체”란 우주공간에서 자연적으로 만들어진 물체(운석을 포함한다)를 말한다.\n다. “운석”이란 지구 밖에서 유래한 암석이 지구 중력에 이끌려 낙하한 것을 말한다."⟩

/-- 제2조제3호가목. 정의 선언. -/
def «정의».«인공우주물체» : LegalTerm .spaceDevelopment :=
  ⟨"인공우주물체", "제2조제3호가목", "“인공우주물체”란 우주공간에서 사용하는 것을 목적으로 설계ㆍ제작된 물체(우주발사체, 인공위성, 우주선 및 그 구성품을 포함한다)를 말한다."⟩

/-- 제2조제3호나목. 정의 선언. -/
def «정의».«자연우주물체» : LegalTerm .spaceDevelopment :=
  ⟨"자연우주물체", "제2조제3호나목", "“자연우주물체”란 우주공간에서 자연적으로 만들어진 물체(운석을 포함한다)를 말한다."⟩

/-- 제2조제3호다목. 정의 선언. -/
def «정의».«운석» : LegalTerm .spaceDevelopment :=
  ⟨"운석", "제2조제3호다목", "“운석”이란 지구 밖에서 유래한 암석이 지구 중력에 이끌려 낙하한 것을 말한다."⟩

/-- 제2조제3호의2. 정의 선언. -/
def «정의».«우주발사체» : LegalTerm .spaceDevelopment :=
  ⟨"우주발사체", "제2조제3호의2", "“우주발사체”란 자체 추진기관에 의하여 인공위성이나 우주선 등을 우주공간에 진입시키는 인공우주물체(미사일 등 무기체계에 해당하지 아니하는 것으로서 대통령령으로 정하는 성능을 갖춘 준궤도발사체를 포함한다)를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«우주사고» : LegalTerm .spaceDevelopment :=
  ⟨"우주사고", "제2조제4호", "“우주사고”란 인공우주물체의 발사(발사준비ㆍ시험발사 및 성공하지 못한 발사를 포함한다) 및 운용 시의 고장ㆍ추락ㆍ충돌 및 폭발 등을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«위성정보» : LegalTerm .spaceDevelopment :=
  ⟨"위성정보", "제2조제5호", "“위성정보”란 인공위성을 이용하여 획득한 영상ㆍ음성ㆍ음향ㆍ데이터 또는 이들의 조합으로 처리된 정보(그것을 가공ㆍ활용한 것을 포함한다)를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«우주위험» : LegalTerm .spaceDevelopment :=
  ⟨"우주위험", "제2조제6호", "“우주위험”이란 우주공간에 있는 우주물체의 추락ㆍ충돌 등에 따른 위험을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«우주사업자» : LegalTerm .spaceDevelopment :=
  ⟨"우주사업자", "제2조제7호", "“우주사업자”란 다음 각 목에 해당하는 사항의 연구ㆍ개발ㆍ제작ㆍ생산ㆍ제공ㆍ유통 등과 관련된 경제활동을 하는 자를 말한다.\n가. 인공우주물체\n나. 인공우주물체 관련 기기나 장치 또는 소프트웨어 등\n다. 인공우주물체 관련 기반시설, 건축물, 공작물 등\n라. 인공우주물체 활용 관련 서비스"⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«우주산업클러스터» : LegalTerm .spaceDevelopment :=
  ⟨"우주산업클러스터", "제2조제8호", "“우주산업클러스터”란 우주산업의 융ㆍ복합 및 관련 산업과의 연계발전을 촉진하기 위하여 연구기관, 기업, 교육기관 및 과학기술 관련 기관ㆍ단체(이하 “연구기관등”이라 한다)와 그 지원시설을 상호 연계하여 조성하는 지역(인접하지 아니한 둘 이상의 지역을 연계하여 조성하는 경우를 포함한다)으로서 제22조제1항에 따라 지정된 지역을 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«국가우주위원회» : Institution .spaceDevelopment :=
  ⟨"국가우주위원회", "제6조제1항", .required, "기본계획의 수립 등 우주개발에 관한 사항을 심의하기 위하여 대통령 소속으로 국가우주위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제6조제7항. 설치 선언. -/
def «설치».«위성정보활용실무위원회» : Institution .spaceDevelopment :=
  ⟨"위성정보활용실무위원회", "제6조제7항", .qualified, "위원회의 업무를 효율적으로 수행하기 위하여 위원회에 우주항공청장을 위원장으로 하는 우주개발진흥실무위원회 및 위성정보활용실무위원회를 둔다. 다만, 국가의 안전보장 목적상 보안이 불가피하다고 판단되는 사항을 심의하기 위하여 국방부차관 및 국가정보원 차장 1명을 공동위원장으로 하는 안보우주개발실무위원회를 둔다."⟩

/-- 제6조제7항. 설치 선언. -/
def «설치».«우주개발진흥실무위원회» : Institution .spaceDevelopment :=
  ⟨"우주개발진흥실무위원회", "제6조제7항", .qualified, "위원회의 업무를 효율적으로 수행하기 위하여 위원회에 우주항공청장을 위원장으로 하는 우주개발진흥실무위원회 및 위성정보활용실무위원회를 둔다. 다만, 국가의 안전보장 목적상 보안이 불가피하다고 판단되는 사항을 심의하기 위하여 국방부차관 및 국가정보원 차장 1명을 공동위원장으로 하는 안보우주개발실무위원회를 둔다."⟩

/-- 제6조제7항. 설치 선언. -/
def «설치».«안보우주개발실무위원회» : Institution .spaceDevelopment :=
  ⟨"안보우주개발실무위원회", "제6조제7항", .qualified, "위원회의 업무를 효율적으로 수행하기 위하여 위원회에 우주항공청장을 위원장으로 하는 우주개발진흥실무위원회 및 위성정보활용실무위원회를 둔다. 다만, 국가의 안전보장 목적상 보안이 불가피하다고 판단되는 사항을 심의하기 위하여 국방부차관 및 국가정보원 차장 1명을 공동위원장으로 하는 안보우주개발실무위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 우주개발진흥 기본계획의 수립. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

/-- 제26조의2. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
위원회의 위원 중 공무원이 아닌 사람. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

/-- 제28조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제27조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 우주개발진흥 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 우주개발진흥 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item9s2 item9s3 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item9s2 ∧ item9s3 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14

/-- 제5조의2제1항. 우주개발진흥 시행계획의 수립 중 ‘매년’의 주기. -/
abbrev annual5s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제5조의3제1항. 위성정보활용종합계획의 수립 중 ‘5년마다’. -/
abbrev cycle5s3p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조의3제2항. 위성정보활용종합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5s3p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제5조의4제1항. 위성정보활용시행계획의 수립 중 ‘매년’의 주기. -/
abbrev annual5s4p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제3항. 국가우주위원회 중 ‘30명 이내’. -/
abbrev bound6p3 (people : Nat) : Prop :=
  people ≤ 30

/-- 제6조제5항. 국가우주위원회 중 ‘2인 이상’. -/
abbrev bound6p5 (people : Nat) : Prop :=
  people ≥ 2

/-- 제8조제5항. 인공우주물체의 국내 등록 중 ‘90일 이내’. -/
abbrev bound8p5 (days : Nat) : Prop :=
  days ≤ 90

/-- 제8조제6항. 인공우주물체의 국내 등록 중 ‘15일 이내’. -/
abbrev bound8p6 (days : Nat) : Prop :=
  days ≤ 15

/-- 제11조제1항. 우주발사체의 발사허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제1항. 우주발사체의 발사허가 중 ‘30일 이내’. -/
abbrev bound11p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제12조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem12 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제13조제1항. 발사허가의 취소 및 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제13조제1항제1호. 발사허가의 취소 및 청문 중 ‘1년 이상’. -/
abbrev bound13p1i1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제13조제1항제6호. 발사허가의 취소 및 청문 중 ‘3개월 이내’. -/
abbrev bound13p1i6 (months : Nat) : Prop :=
  months ≤ 3

/-- 제15조제1항. 우주위험대비기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle15p1 (years : Nat) : Prop :=
  years = 5

/-- 제15조제2항. 우주위험대비기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems15p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제15조의2제1항. 우주위험대비시행계획의 수립 중 ‘매년’의 주기. -/
abbrev annual15s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제16조제2항. 우주사고조사단의 구성 등 중 ‘5명 이상 11명 이하’. -/
abbrev bound16p2 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 11

/-- 제16조제3항. 우주사고조사단의 구성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제4항. 우주사고조사단의 구성 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제18조의7제4항. 우주신기술의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s7p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제1항. 우주개발의 지원 및 협조 요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation20p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제22조제2항. 우주산업클러스터의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조의2제1항. 투자진흥지구 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조의3제1항. 투자진흥지구의 지정 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound27p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제27조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount27p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제27조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound27p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제27조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount27p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제28조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare28 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제29조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount29p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제29조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount29p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제29조제2항제1호. 과태료 중 ‘15일 이내’. -/
abbrev bound29p2i1 (days : Nat) : Prop :=
  days ≤ 15

end KoreanLaw.SpaceDevelopment
