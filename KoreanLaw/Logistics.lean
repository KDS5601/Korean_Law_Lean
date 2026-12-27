import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 물류정책기본법 -/

namespace KoreanLaw.Logistics

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«물류» : LegalTerm .logistics :=
  ⟨"물류", "제2조제1항제1호", "“물류(物流)”란 재화가 공급자로부터 조달ㆍ생산되어 수요자에게 전달되거나 소비자로부터 회수되어 폐기될 때까지 이루어지는 운송ㆍ보관ㆍ하역(荷役) 등과 이에 부가되어 가치를 창출하는 가공ㆍ조립ㆍ분류ㆍ수리ㆍ포장ㆍ상표부착ㆍ판매ㆍ정보통신 등을 말한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«물류사업» : LegalTerm .logistics :=
  ⟨"물류사업", "제2조제1항제2호", "“물류사업”이란 화주(貨主)의 수요에 따라 유상(有償)으로 물류활동을 영위하는 것을 업(業)으로 하는 것으로 다음 각 목의 사업을 말한다.\n가. 자동차ㆍ철도차량ㆍ선박ㆍ항공기 또는 파이프라인 등의 운송수단을 통하여 화물을 운송하는 화물운송업\n나. 물류터미널이나 창고 등의 물류시설을 운영하는 물류시설운영업\n다. 화물운송의 주선(周旋), 물류장비의 임대, 물류정보의 처리 또는 물류컨설팅 등의 업무를 하는 물류서비스업\n라. 가목부터 다목까지의 물류사업을 종합적ㆍ복합적으로 영위하는 종합물류서비스업"⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«물류체계» : LegalTerm .logistics :=
  ⟨"물류체계", "제2조제1항제3호", "“물류체계”란 효율적인 물류활동을 위하여 시설ㆍ장비ㆍ정보ㆍ조직 및 인력 등이 서로 유기적으로 기능을 발휘할 수 있도록 연계된 집합체를 말한다."⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«물류시설» : LegalTerm .logistics :=
  ⟨"물류시설", "제2조제1항제4호", "“물류시설”이란 물류에 필요한 다음 각 목의 시설을 말한다.\n가. 화물의 운송ㆍ보관ㆍ하역을 위한 시설\n나. 화물의 운송ㆍ보관ㆍ하역 등에 부가되는 가공ㆍ조립ㆍ분류ㆍ수리ㆍ포장ㆍ상표부착ㆍ판매ㆍ정보통신 등을 위한 시설\n다. 물류의 공동화ㆍ자동화 및 정보화를 위한 시설\n라. 가목부터 다목까지의 시설이 모여 있는 물류터미널 및 물류단지"⟩

/-- 제2조제1항제5호. 정의 선언. -/
def «정의».«물류공동화» : LegalTerm .logistics :=
  ⟨"물류공동화", "제2조제1항제5호", "“물류공동화”란 물류기업이나 화주기업(貨主企業)들이 물류활동의 효율성을 높이기 위하여 물류에 필요한 시설ㆍ장비ㆍ인력ㆍ조직ㆍ정보망 등을 공동으로 이용하는 것을 말한다. 다만, 「독점규제 및 공정거래에 관한 법률」 제40조제1항 각 호 및 같은 법 제51조제1항 각 호에 해당하는 경우(같은 법 제40조제2항에 따라 공정거래위원회의 인가를 받은 경우를 제외한다)를 제외한다."⟩

/-- 제2조제1항제6호. 정의 선언. -/
def «정의».«물류표준» : LegalTerm .logistics :=
  ⟨"물류표준", "제2조제1항제6호", "“물류표준”이란 「산업표준화법」 제12조에 따른 한국산업표준 중 물류활동과 관련된 것을 말한다."⟩

/-- 제2조제1항제7호. 정의 선언. -/
def «정의».«물류표준화» : LegalTerm .logistics :=
  ⟨"물류표준화", "제2조제1항제7호", "“물류표준화”란 원활한 물류를 위하여 다음 각 목의 사항을 물류표준으로 통일하고 단순화하는 것을 말한다.\n가. 시설 및 장비의 종류ㆍ형상ㆍ치수 및 구조\n나. 포장의 종류ㆍ형상ㆍ치수ㆍ구조 및 방법\n다. 물류용어, 물류회계 및 물류 관련 전자문서 등 물류체계의 효율화에 필요한 사항"⟩

/-- 제2조제1항제8호. 정의 선언. -/
def «정의».«단위물류정보망» : LegalTerm .logistics :=
  ⟨"단위물류정보망", "제2조제1항제8호", "“단위물류정보망”이란 기능별 또는 지역별로 관련 행정기관, 물류기업 및 그 거래처를 연결하는 일련의 물류정보체계를 말한다."⟩

/-- 제2조제1항제10호. 정의 선언. -/
def «정의».«제3자물류» : LegalTerm .logistics :=
  ⟨"제3자물류", "제2조제1항제10호", "“제3자물류”란 화주가 그와 대통령령으로 정하는 특수관계에 있지 아니한 물류기업에 물류활동의 일부 또는 전부를 위탁하는 것을 말한다."⟩

/-- 제2조제1항제11호. 정의 선언. -/
def «정의».«국제물류주선업» : LegalTerm .logistics :=
  ⟨"국제물류주선업", "제2조제1항제11호", "“국제물류주선업”이란 타인의 수요에 따라 자기의 명의와 계산으로 타인의 물류시설ㆍ장비 등을 이용하여 수출입화물의 물류를 주선하는 사업을 말한다."⟩

/-- 제2조제1항제12호. 정의 선언. -/
def «정의».«물류관리사» : LegalTerm .logistics :=
  ⟨"물류관리사", "제2조제1항제12호", "“물류관리사”란 물류관리에 관한 전문지식을 가진 자로서 제51조에 따른 자격을 취득한 자를 말한다."⟩

/-- 제2조제1항제13호. 정의 선언. -/
def «정의».«물류보안» : LegalTerm .logistics :=
  ⟨"물류보안", "제2조제1항제13호", "“물류보안”이란 공항ㆍ항만과 물류시설에 폭발물, 무기류 등 위해물품을 은닉ㆍ반입하는 행위와 물류에 필요한 시설ㆍ장비ㆍ인력ㆍ조직ㆍ정보망 및 화물 등에 위해를 가할 목적으로 행하여지는 불법행위를 사전에 방지하기 위한 조치를 말한다."⟩

/-- 제2조제1항제14호. 정의 선언. -/
def «정의».«국가물류정보화사업» : LegalTerm .logistics :=
  ⟨"국가물류정보화사업", "제2조제1항제14호", "“국가물류정보화사업”이란 국가, 지방자치단체 및 제22조에 따른 물류관련기관이 정보통신기술과 정보가공기술을 이용하여 물류관련 정보를 생산ㆍ수집ㆍ가공ㆍ축적ㆍ연계ㆍ활용하는 물류정보화사업을 말한다."⟩

/-- 제17조제1항. 설치 선언. -/
def «설치».«국가물류정책위원회» : Institution .logistics :=
  ⟨"국가물류정책위원회", "제17조제1항", .required, "국가물류정책에 관한 주요 사항을 심의하기 위하여 국토교통부장관 소속으로 국가물류정책위원회를 둔다."⟩

/-- 제19조제1항. 설치 선언. -/
def «설치».«분과위원회» : Institution .logistics :=
  ⟨"분과위원회", "제19조제1항", .optional, "국가물류정책위원회의 업무를 효율적으로 추진하기 위하여 다음 각 호의 분과위원회를 둘 수 있다.\n1. 물류정책분과위원회\n2. 물류시설분과위원회\n3. 국제물류분과위원회"⟩

/-- 제19조의2제1항. 설치 선언. -/
def «설치».«전문위원회» : Institution .logistics :=
  ⟨"전문위원회", "제19조의2제1항", .optional, "국가물류정책위원회의 업무를 효율적으로 수행하기 위하여 국가물류정책위원회에 다음 각 호의 전문위원회를 둘 수 있다.\n1. 녹색물류전문위원회\n2. 생활물류전문위원회"⟩

/-- 제20조제1항. 설치 선언. -/
def «설치».«지역물류정책위원회» : Institution .logistics :=
  ⟨"지역물류정책위원회", "제20조제1항", .required, "지역물류정책에 관한 주요 사항을 심의하기 위하여 시ㆍ도지사 소속으로 지역물류정책위원회를 둔다."⟩

/-- 제30조의2제1항. 설치 선언. -/
def «설치».«국가물류통합정보센터» : Institution .logistics :=
  ⟨"국가물류통합정보센터", "제30조의2제1항", .optional, "국토교통부장관은 국가물류통합데이터베이스를 구축하고 물류정보를 가공ㆍ축적ㆍ제공하기 위한 통합정보체계를 갖추기 위하여 국가물류통합정보센터를 설치ㆍ운영할 수 있다."⟩

/-- 제37조의2제1항. 설치 선언. -/
def «설치».«물류신고센터» : Institution .logistics :=
  ⟨"물류신고센터", "제37조의2제1항", .optional, "국토교통부장관 또는 해양수산부장관은 물류시장의 건전한 거래질서를 조성하기 위하여 물류신고센터를 설치ㆍ운영할 수 있다."⟩

/-- 제56조제1항. 설치 선언. -/
def «설치».«물류지원센터» : Institution .logistics :=
  ⟨"물류지원센터", "제56조제1항", .optional, "국토교통부장관ㆍ해양수산부장관ㆍ산업통상부장관 및 대통령령으로 정하는 물류관련협회 및 물류관련 전문기관ㆍ단체는 공동으로 물류체계 효율화를 통한 국가경쟁력을 강화하고 국제물류사업을 효과적으로 추진하기 위하여 물류지원센터를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제11조제1항. 국가물류기본계획의 수립. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

/-- 제70조. 이 조항이 열거한 대상자를 형법 제129조부터 제132조까지 적용할 때의 공무원 의제에 한정한다. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

/-- 제72조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제71조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제9조제2항. 지역물류현황조사 등 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation9p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제11조제1항. 국가물류기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle11p1 (years : Nat) : Prop :=
  years = 5

/-- 제11조제2항. 국가물류기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems11p2 (item1 item2 item2s2 item3 item4 item5 item6 item6s2 item7 item8 item9 item9s2 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item2s2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item6s2 ∧ item7 ∧ item8 ∧ item9 ∧ item9s2 ∧ item10

/-- 제11조제3항. 국가물류기본계획의 수립 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation11p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제13조제1항. 연도별시행계획의 수립 중 ‘매년’의 주기. -/
abbrev annual13p1 (years : Nat) : Prop :=
  years = 1

/-- 제14조제1항. 지역물류기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle14p1 (years : Nat) : Prop :=
  years = 5

/-- 제14조제3항. 지역물류기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems14p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item9s2 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item9s2 ∧ item10

/-- 제15조제1항. 지역물류기본계획의 수립절차 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation15p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조제1항. 지역물류기본계획의 연도별 시행계획의 수립 중 ‘매년’의 주기. -/
abbrev annual16p1 (years : Nat) : Prop :=
  years = 1

/-- 제18조제1항. 국가물류정책위원회의 구성 등 중 ‘23명 이내’. -/
abbrev bound18p1 (people : Nat) : Prop :=
  people ≤ 23

/-- 제18조제2항제2호. 국가물류정책위원회의 구성 등 중 ‘10명 이내’. -/
abbrev bound18p2i2 (people : Nat) : Prop :=
  people ≤ 10

/-- 제23조제3항. 물류 공동화ㆍ자동화 촉진 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제8항. 단위물류정보망의 구축 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p8 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조제6항. 위험물질운송안전관리센터의 설치ㆍ운영 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation29p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제30조의2제2항. 국가물류통합정보센터의 설치ㆍ운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s2p2 (item1 item2 item3 item3s2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4

/-- 제30조의2제2항제4호. 국가물류통합정보센터의 설치ㆍ운영 중 ‘2억원 이상’(원 단위). -/
abbrev amount30s2p2i4 (won : Nat) : Prop :=
  won ≥ 200000000

/-- 제31조. 지정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조의2제2항. 국가 물류보안 시책의 수립 및 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem35s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제37조제2항. 제3자물류의 촉진 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조제1항. 인증우수물류기업 인증의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제39조제1항제3호. 인증우수물류기업 인증의 취소 등 중 ‘3회 이상’. -/
abbrev bound39p1i3 (times : Nat) : Prop :=
  times ≥ 3

/-- 제40조제2항. 인증심사대행기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조의2. 심사대행기관의 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem40s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제43조제3항. 국제물류주선업의 등록 중 ‘3억원 이상’(원 단위). -/
abbrev amount43p3 (won : Nat) : Prop :=
  won ≥ 300000000

/-- 제43조제3항. 국제물류주선업의 등록 중 ‘6억원 이상’(원 단위). -/
abbrev amount43p3n2 (won : Nat) : Prop :=
  won ≥ 600000000

/-- 제44조. 등록의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem44 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제46조. 사업의 휴업ㆍ폐업 관련 정보의 제공 요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation46 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제47조제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제47조제1항. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound47p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제47조제1항제4호. 등록의 취소 등 중 ‘3개월 이내’. -/
abbrev bound47p1i4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제47조제1항제4호. 등록의 취소 등 중 ‘3개월 이내’. -/
abbrev bound47p1i4n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제50조제2항. 물류인력의 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제53조. 물류관리사 자격의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem53 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제60조의6제1항. 우수녹색물류실천기업의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem60s6p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제60조의6제1항제3호. 우수녹색물류실천기업의 지정취소 등 중 ‘3회 이상’. -/
abbrev bound60s6p1i3 (times : Nat) : Prop :=
  times ≥ 3

/-- 제60조의7제2항. 우수녹색물류실천기업 지정심사대행기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem60s7p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제60조의8. 지정심사대행기관의 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem60s8 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제67조제1항. 과징금 중 ‘1천만원 이하’(원 단위). -/
abbrev amount67p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제68조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem68 (item1 item2 item3 item4 item5 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item7 ∨ item8 ∨ item9

/-- 제69조제1항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem69p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제71조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound71p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제71조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount71p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제71조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound71p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제71조제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount71p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제71조제3항. 벌칙 중 ‘3년 이하’. -/
abbrev bound71p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제71조제3항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount71p3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제71조제4항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem71p4 (item1 item1s2 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4

/-- 제71조제4항. 벌칙 중 ‘1년 이하’. -/
abbrev bound71p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제71조제4항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount71p4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제71조제6항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem71p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제71조제6항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount71p6 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제71조제7항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem71p7 (item1 item1s2 item1s3 item1s4 item2 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item1s4 ∨ item2

/-- 제71조제7항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount71p7 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제72조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare72 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제73조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem73p1 (item1 item1s2 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제73조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount73p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.Logistics
