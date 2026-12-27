import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 궤도운송법 -/

namespace KoreanLaw.Tramways

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«궤도» : LegalTerm .tramways :=
  ⟨"궤도", "제2조제1호", "“궤도”란 사람이나 화물을 운송하는 데에 필요한 궤도시설과 궤도차량 및 이와 관련된 운영ㆍ지원 체계가 유기적으로 구성된 케이블철도, 노면전차, 모노레일 및 자기부상열차 등 국토교통부령으로 정하는 운송 체계를 말하며, 삭도(索道)를 포함한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«궤도운송» : LegalTerm .tramways :=
  ⟨"궤도운송", "제2조제2호", "“궤도운송”이란 궤도를 이용하여 한 지점에서 다른 지점으로 사람이나 화물을 운송하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«궤도시설» : LegalTerm .tramways :=
  ⟨"궤도시설", "제2조제3호", "“궤도시설”이란 다음 각 목의 어느 하나에 해당하는 것(부지를 포함한다)을 말한다.\n가. 선로(線路), 정거장(환승시설 및 편의시설을 포함한다), 그 밖에 궤도운송에 필요한 건축물이나 건축설비\n나. 궤도차량\n다. 선로 및 궤도차량을 보수ㆍ정비하기 위한 보수기지, 정비기지 및 창고 등\n라. 전력설비, 정보통신설비, 피뢰장치, 신호설비 및 제어설비 등\n마. 동력장치 등 각종 기계장치"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«선로» : LegalTerm .tramways :=
  ⟨"선로", "제2조제4호", "“선로”란 와이어로프, 레일 또는 콘크리트 구조물 등으로 이루어진 주행로[선로를 받치는 노반(路盤)이나 지주(支柱), 그 밖의 인공 구조물 등의 부대시설을 포함한다]로서 궤도차량의 독립된 주행로를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«삭도» : LegalTerm .tramways :=
  ⟨"삭도", "제2조제5호", "“삭도”란 공중에 설치한 와이어로프에 궤도차량을 매달아 운행하여 사람이나 화물을 운송하는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«궤도차량» : LegalTerm .tramways :=
  ⟨"궤도차량", "제2조제6호", "“궤도차량”이란 선로에서 운행할 목적으로 선로의 특성에 맞게 제작된 여러 가지 탈 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«궤도사업» : LegalTerm .tramways :=
  ⟨"궤도사업", "제2조제7호", "“궤도사업”이란 궤도(전용궤도는 제외한다)를 이용하여 사람이나 화물을 운송하고, 그 대가로 수익을 얻는 사업을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«궤도사업자» : LegalTerm .tramways :=
  ⟨"궤도사업자", "제2조제8호", "“궤도사업자”란 제4조에 따라 궤도사업의 허가를 받은 자를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«전용궤도» : LegalTerm .tramways :=
  ⟨"전용궤도", "제2조제9호", "“전용궤도”란 다른 법령에 따라 면허ㆍ허가ㆍ등록ㆍ승인ㆍ신고의 대상이 되는 사업 등의 부대시설로 설치된 궤도로서, 해당 사업에 사용하기 위한 것을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«전용궤도운영자» : LegalTerm .tramways :=
  ⟨"전용궤도운영자", "제2조제10호", "“전용궤도운영자”란 제5조에 따라 전용궤도의 승인을 받거나 신고를 한 자를 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«궤도운송종사자» : LegalTerm .tramways :=
  ⟨"궤도운송종사자", "제2조제11호", "“궤도운송종사자”란 궤도차량의 운전자, 이용객 탑승 보조자, 안전관리 및 점검ㆍ정비자, 매표 업무 종사자 등 궤도운송과 관련하여 서비스를 제공하는 사람을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«궤도운송사고» : LegalTerm .tramways :=
  ⟨"궤도운송사고", "제2조제12호", "“궤도운송사고”란 궤도운송과 관련하여 사람의 사상(死傷) 또는 물건이나 시설의 손괴(損壞)를 초래하는 사고를 말한다."⟩

/-- 제2조제12호의2. 정의 선언. -/
def «정의».«운행장애» : LegalTerm .tramways :=
  ⟨"운행장애", "제2조제12호의2", "“운행장애”란 궤도운송사고 외에 기계의 결함ㆍ고장 또는 천재지변 등의 사유로 궤도의 운행에 지장을 주는 것으로서 국토교통부령으로 정하는 것을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«산악벽지형 궤도» : LegalTerm .tramways :=
  ⟨"산악벽지형 궤도", "제2조제13호", "“산악벽지형 궤도”란 산악벽지(산악지역에 위치하고 있으면서 지리적ㆍ경제적ㆍ문화적ㆍ사회적 혜택을 받지 못하는 국토교통부령으로 정하는 지역을 말한다)의 급경사에서 운행이 가능한 궤도로서 교통편의 및 관광 증진을 위하여 친환경 동력원의 사용, 기존 도로의 활용 등 국토교통부령으로 정하는 요건에 따라 환경 친화적으로 건설ㆍ운영되는 궤도를 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«시험운행» : LegalTerm .tramways :=
  ⟨"시험운행", "제2조제14호", "“시험운행”이란 궤도사업자 또는 전용궤도운영자가 준공검사 전까지 궤도시설의 안전성 및 운영관리체계 등을 점검하기 위하여 승객을 탑승시키지 않고 궤도를 운행하는 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제29조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제8조제2항 및 제20조에 따라 준공검사나 안전검사 업무에 종사하는 안전검사전문기관의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

/-- 제33조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제32조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 적용 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제4조제7항. 궤도사업의 허가 중 ‘20년 이내’. -/
abbrev bound4p7 (years : Nat) : Prop :=
  years ≤ 20

/-- 제6조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem6 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제7조제1항. 공사의 시행 중 ‘2년 이내’. -/
abbrev bound7p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제9조제1항. 궤도사업자의 지위 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제2항. 궤도사업자의 지위 승계 중 ‘1개월 이내’. -/
abbrev bound9p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제9조제2항. 궤도사업자의 지위 승계 중 ‘60일 이내’. -/
abbrev bound9p2n2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제11조제1항. 휴지 또는 폐지 중 ‘10일 이내’. -/
abbrev bound11p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제12조제1항. 허가ㆍ승인의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item12s2 item12s3 item13 item14 item15 item16 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item12s2 ∨ item12s3 ∨ item13 ∨ item14 ∨ item15 ∨ item16

/-- 제12조제1항. 허가ㆍ승인의 취소 등 중 ‘6개월 이내’. -/
abbrev bound12p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제12조제1항제2호. 허가ㆍ승인의 취소 등 중 ‘3개월 이내’. -/
abbrev bound12p1i2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제12조제1항제6호. 허가ㆍ승인의 취소 등 중 ‘3개월 이내’. -/
abbrev bound12p1i6 (months : Nat) : Prop :=
  months ≤ 3

/-- 제12조제2항. 허가ㆍ승인의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 item3 item4 item5 item6 item6s2 item6s3 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item6s3 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제12조제2항. 허가ㆍ승인의 취소 등 중 ‘6개월 이내’. -/
abbrev bound12p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제13조제1항. 과징금 중 ‘1천만원 이하’(원 단위). -/
abbrev amount13p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제19조제1항제1호. 안전검사 중 ‘1년 이내’. -/
abbrev bound19p1i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제19조제1항제1호. 안전검사 중 ‘매년’의 주기. -/
abbrev annual19p1i1 (years : Nat) : Prop :=
  years = 1

/-- 제23조제1항. 시설개선명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조의2제3항. 궤도시설종합정보관리시스템의 구축ㆍ운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem26s2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조의2제3항. 궤도시설종합정보관리시스템의 구축ㆍ운영 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation26s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제32조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제32조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound32p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제32조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount32p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제32조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p2 (item1 item2 item3 item4 item5 item6 item7 item8 item8s2 item8s3 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item8s2 ∨ item8s3 ∨ item9

/-- 제32조제2항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount32p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제33조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare33 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제34조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount34p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제34조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제34조제2항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount34p2 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.Tramways
