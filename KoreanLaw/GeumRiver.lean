import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 금강수계 물관리 및 주민지원 등에 관한 법률 -/

namespace KoreanLaw.GeumRiver

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«상수원» : LegalTerm .geumRiver :=
  ⟨"상수원", "제2조제1호", "“상수원”이란 「수도법」 제3조제2호에 따른 상수원을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«수도사업자» : LegalTerm .geumRiver :=
  ⟨"수도사업자", "제2조제2호", "“수도사업자”란 「수도법」 제3조제22호에 따른 수도사업자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«오염부하량» : LegalTerm .geumRiver :=
  ⟨"오염부하량", "제2조제3호", "“오염부하량(汚染負荷量)”이란 「물환경보전법」 제2조제7호 및 제8호에 따른 수질오염물질과 특정수질유해물질(이하 “오염물질”이라 한다)의 양을 무게로 나타낸 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«환경기초시설» : LegalTerm .geumRiver :=
  ⟨"환경기초시설", "제2조제4호", "“환경기초시설”이란 다음 각 목의 시설을 말한다.\n가. 「하수도법」 제2조제6호에 따른 하수관로\n나. 「하수도법」 제2조제9호에 따른 공공하수처리시설(이하 “공공하수처리시설”이라 한다)\n다. 「하수도법」 제2조제11호에 따른 분뇨처리시설\n라. 「가축분뇨의 관리 및 이용에 관한 법률」 제2조제9호에 따른 공공처리시설\n마. 「물환경보전법」 제2조제17호에 따른 공공폐수처리시설(이하 “공공폐수처리시설”이라 한다)\n바. 그 밖에 수질오염의 방지를 위한 시설로서 대통령령으로 정하는 시설"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«상수원관리지역» : LegalTerm .geumRiver :=
  ⟨"상수원관리지역", "제2조제5호", "“상수원관리지역”이란 다음 각 목의 구역이나 지역을 말한다.\n가. 「수도법」 제7조 또는 이 법 제7조에 따라 지정ㆍ공고된 상수원보호구역(이하 “상수원보호구역”이라 한다)\n나. 제4조에 따라 지정ㆍ고시된 수변구역(水邊區域)\n다. 「환경정책기본법」 제38조에 따라 지정ㆍ고시된 상수원 수질보전을 위한 특별대책지역(이하 “특별대책지역”이라 한다)"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«하천» : LegalTerm .geumRiver :=
  ⟨"하천", "제2조제6호", "“하천”이란 「하천법」 제2조제1호에 따른 하천을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«호소» : LegalTerm .geumRiver :=
  ⟨"호소", "제2조제7호", "“호소(湖沼)”란 「물환경보전법」 제2조제14호에 따른 호소를 말한다."⟩

/-- 제35조제1항. 설치 선언. -/
def «설치».«금강수계관리위원회» : Institution .geumRiver :=
  ⟨"금강수계관리위원회", "제35조제1항", .required, "금강수계 상수원의 수질관리를 위한 다음 각 호의 사항을 협의ㆍ조정하기 위하여 금강수계관리위원회(이하 “위원회”라 한다)를 설치한다.\n1. 금강수계의 수질개선을 위한 오염물질삭감 종합계획\n2. 수변구역관리기본계획의 수립에 관한 사항\n3. 물이용부담금의 부과ㆍ징수에 관한 사항\n4. 기금의 운용ㆍ관리에 관한 사항\n5. 하천유지용수(河川維持用水)에 관한 사항\n6. 그 밖에 대통령령으로 정하는 사항"⟩

/-- 제35조제5항. 설치 선언. -/
def «설치».«자문위원회» : Institution .geumRiver :=
  ⟨"자문위원회", "제35조제5항", .required, "위원회의 원활한 협의ㆍ조정과 전문적인 자문을 위하여 자문위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조의2제1항. 수변구역관리기본계획의 수립ㆍ시행. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

/-- 제42조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제41조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제2항. 수변구역의 지정ㆍ해제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제4조의2제1항. 수변구역관리기본계획의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle4s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제1항. 수변구역에서의 행위제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제5조제2항. 수변구역에서의 행위제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조제1항. 토지등의 매수 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제3항. 오염총량관리기본방침의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems9p3 (item1 item2 item3 item3s2 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item3s2 ∧ item4

/-- 제12조제8항. 사업장별 오염부하량의 할당 등 중 ‘6개월 이내’. -/
abbrev bound12p8 (months : Nat) : Prop :=
  months ≤ 6

/-- 제14조제1항. 과징금 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제1항. 과징금 중 ‘3억원 이하’(원 단위). -/
abbrev amount14p1 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제16조제1항. 오염총량관리의 불이행에 대한 제재 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조제2항. 오염총량관리의 불이행에 대한 제재 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조제1항. 주민지원사업 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item1s2 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3

/-- 제21조의3제1항. 자료 등의 요청 및 처리 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation21s3p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제25조제2항. 토지ㆍ물건 또는 권리의 수용 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조제2항. 물이용부담금의 부과ㆍ징수 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조제3항. 물이용부담금의 부과ㆍ징수 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조. 기금의 용도 중 각 호의 결합(어느 하나). -/
abbrev anyItem33 (item1 item2 item3 item4 item5 item6 item7 item7s2 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14

/-- 제34조제2항. 기금의 운용ㆍ관리 중 ‘5년마다’. -/
abbrev cycle34p2 (years : Nat) : Prop :=
  years = 5

/-- 제38조제1항. 개선 요청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제40조의2. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem40s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제41조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제41조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound41p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제41조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount41p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제41조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound41p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제41조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount41p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제42조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare42 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제43조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제43조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount43p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제43조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p2 (item1 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item4 ∨ item5 ∨ item6

/-- 제43조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount43p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.GeumRiver
