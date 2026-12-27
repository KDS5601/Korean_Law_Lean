import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 화물자동차 운수사업법 -/

namespace KoreanLaw.Trucking

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«화물자동차» : LegalTerm .trucking :=
  ⟨"화물자동차", "제2조제1호", "“화물자동차”란 「자동차관리법」 제3조에 따른 화물자동차 및 특수자동차로서 국토교통부령으로 정하는 자동차를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«화물자동차 운수사업» : LegalTerm .trucking :=
  ⟨"화물자동차 운수사업", "제2조제2호", "“화물자동차 운수사업”이란 화물자동차 운송사업, 화물자동차 운송주선사업 및 화물자동차 운송가맹사업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«화물자동차 운송사업» : LegalTerm .trucking :=
  ⟨"화물자동차 운송사업", "제2조제3호", "“화물자동차 운송사업”이란 다른 사람의 요구에 응하여 화물자동차를 사용하여 화물을 유상으로 운송하는 사업을 말한다. 이 경우 화주(貨主)가 화물자동차에 함께 탈 때의 화물은 중량, 용적, 형상 등이 여객자동차 운송사업용 자동차에 싣기 부적합한 것으로서 그 기준과 대상차량 등은 국토교통부령으로 정한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«화물자동차 운송주선사업» : LegalTerm .trucking :=
  ⟨"화물자동차 운송주선사업", "제2조제4호", "“화물자동차 운송주선사업”이란 다른 사람의 요구에 응하여 유상으로 화물운송계약을 중개ㆍ대리하거나 화물자동차 운송사업 또는 화물자동차 운송가맹사업을 경영하는 자의 화물 운송수단을 이용하여 자기 명의와 계산으로 화물을 운송하는 사업(화물이 이사화물인 경우에는 포장 및 보관 등 부대서비스를 함께 제공하는 사업을 포함한다)을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«화물자동차 운송가맹사업» : LegalTerm .trucking :=
  ⟨"화물자동차 운송가맹사업", "제2조제5호", "“화물자동차 운송가맹사업”이란 다른 사람의 요구에 응하여 자기 화물자동차를 사용하여 유상으로 화물을 운송하거나 화물정보망(인터넷 홈페이지 및 이동통신단말장치에서 사용되는 응용프로그램을 포함한다. 이하 같다)을 통하여 소속 화물자동차 운송가맹점(제3조제3항에 따른 운송사업자 및 제40조제1항에 따라 화물자동차 운송사업의 경영의 일부를 위탁받은 사람인 운송가맹점만을 말한다)에 의뢰하여 화물을 운송하게 하는 사업을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«화물자동차 운송가맹사업자» : LegalTerm .trucking :=
  ⟨"화물자동차 운송가맹사업자", "제2조제6호", "“화물자동차 운송가맹사업자”란 제29조제1항에 따라 화물자동차 운송가맹사업의 허가를 받은 자를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«화물자동차 운송가맹점» : LegalTerm .trucking :=
  ⟨"화물자동차 운송가맹점", "제2조제7호", "“화물자동차 운송가맹점”이란 화물자동차 운송가맹사업자(이하 “운송가맹사업자”라 한다)의 운송가맹점으로 가입한 자로서 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 운송가맹사업자의 화물정보망을 이용하여 운송 화물을 배정받아 화물을 운송하는 제3조제3항에 따른 운송사업자\n나. 운송가맹사업자의 화물운송계약을 중개ㆍ대리하는 제24조제2항에 따른 운송주선사업자\n다. 운송가맹사업자의 화물정보망을 이용하여 운송 화물을 배정받아 화물을 운송하는 자로서 제40조제1항에 따라 화물자동차 운송사업의 경영의 일부를 위탁받은 사람. 다만, 경영의 일부를 위탁한 운송사업자가 화물자동차 운송가맹점으로 가입한 경우는 제외한다."⟩

/-- 제2조제7호의2. 정의 선언. -/
def «정의».«영업소» : LegalTerm .trucking :=
  ⟨"영업소", "제2조제7호의2", "“영업소”란 주사무소 외의 장소에서 다음 각 목의 어느 하나에 해당하는 사업을 영위하는 곳을 말한다.\n가. 제3조제1항에 따라 화물자동차 운송사업의 허가를 받은 자 또는 화물자동차 운송가맹사업자가 화물자동차를 배치하여 그 지역의 화물을 운송하는 사업\n나. 제24조제1항에 따라 화물자동차 운송주선사업의 허가를 받은 자가 화물 운송을 주선하는 사업"⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«운수종사자» : LegalTerm .trucking :=
  ⟨"운수종사자", "제2조제8호", "“운수종사자”란 화물자동차의 운전자, 화물의 운송 또는 운송주선에 관한 사무를 취급하는 사무원 및 이를 보조하는 보조원, 그 밖에 화물자동차 운수사업에 종사하는 자를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«공영차고지» : LegalTerm .trucking :=
  ⟨"공영차고지", "제2조제9호", "“공영차고지”란 화물자동차 운수사업에 제공되는 차고지로서 다음 각 목의 어느 하나에 해당하는 자가 설치한 것을 말한다.\n가. 특별시장ㆍ통합특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사ㆍ특별자치도지사(이하 “시ㆍ도지사”라 한다)\n나. 시장ㆍ군수ㆍ구청장(자치구의 구청장을 말한다. 이하 같다)\n다. 「공공기관의 운영에 관한 법률」에 따른 공공기관 중 대통령령으로 정하는 공공기관\n라. 「지방공기업법」에 따른 지방공사"⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«화물자동차 휴게소» : LegalTerm .trucking :=
  ⟨"화물자동차 휴게소", "제2조제10호", "“화물자동차 휴게소”란 화물자동차의 운전자가 화물의 운송 중 휴식을 취하거나 화물의 하역(荷役)을 위하여 대기할 수 있도록 「도로법」에 따른 도로 등 화물의 운송경로나 「물류시설의 개발 및 운영에 관한 법률」에 따른 물류시설 등 물류거점에 휴게시설과 차량의 주차ㆍ정비ㆍ주유(注油) 등 화물운송에 필요한 기능을 제공하기 위하여 건설하는 시설물을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«화물차주» : LegalTerm .trucking :=
  ⟨"화물차주", "제2조제11호", "“화물차주”란 화물을 직접 운송하는 자로서 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 제3조제1항제2호에 따라 개인화물자동차 운송사업의 허가를 받은 자(이하 “개인 운송사업자”라 한다)\n나. 제40조제1항에 따라 경영의 일부를 위탁받은 사람(이하 “위ㆍ수탁차주”라 한다)"⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«화물자동차 안전운송원가» : LegalTerm .trucking :=
  ⟨"화물자동차 안전운송원가", "제2조제12호", "“화물자동차 안전운송원가”란 화물차주에 대한 적정한 운임의 보장을 통하여 과로, 과속, 과적 운행을 방지하는 등 교통안전을 확보하기 위하여 화주, 운송사업자, 운송주선사업자 등이 화물운송의 운임을 산정할 때에 참고할 수 있는 운송원가로서 제5조의9에 따른 화물자동차 안전운임위원회의 심의ㆍ의결을 거쳐 제5조의11에 따라 국토교통부장관이 공표한 원가를 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«화물자동차 안전운임» : LegalTerm .trucking :=
  ⟨"화물자동차 안전운임", "제2조제13호", "“화물자동차 안전운임”이란 화물차주에 대한 적정한 운임의 보장을 통하여 과로, 과속, 과적 운행을 방지하는 등 교통안전을 확보하기 위하여 필요한 최소한의 운임으로서 제12호에 따른 화물자동차 안전운송원가에 적정 이윤을 더하여 제5조의9에 따른 화물자동차 안전운임위원회의 심의ㆍ의결을 거쳐 제5조의11에 따라 국토교통부장관이 공표한 운임을 말하며 다음 각 목으로 구분한다.\n가. 화물자동차 안전운송운임: 화주가 제3조제3항에 따른 운송사업자, 제24조제2항에 따른 운송주선사업자 및 운송가맹사업자(이하 “운수사업자”라 한다) 또는 화물차주에게 지급하여야 하는 최소한의 운임\n나. 화물자동차 안전위탁운임: 운수사업자가 화물차주에게 지급하여야 하는 최소한의 운임"⟩

/-- 제5조의9제1항. 설치 선언. -/
def «설치».«화물자동차 안전운임위원회» : Institution .trucking :=
  ⟨"화물자동차 안전운임위원회", "제5조의9제1항", .required, "다음 각 호의 사항을 심의ㆍ의결하기 위하여 국토교통부장관 소속으로 화물자동차 안전운임위원회(이하 “위원회”라 한다)를 둔다.\n1. 화물자동차 안전운송원가 및 화물자동차 안전운임의 결정 및 조정에 관한 사항\n2. 화물자동차 안전운송원가 및 화물자동차 안전운임이 적용되는 운송품목 및 차량의 종류 등에 관한 사항\n3. 화물자동차 안전운임제도의 발전을 위한 연구 및 건의에 관한 사항\n4. 그 밖에 화물자동차 안전운임에 관한 중요 사항으로서 국토교통부장관이 회의에 부치는 사항"⟩

/-- 제5조의9제4항. 설치 선언. -/
def «설치».«전문위원회» : Institution .trucking :=
  ⟨"전문위원회", "제5조의9제4항", .required, "화물자동차 안전운송원가 산정 등 위원회 업무에 관한 자문이나 위원회 심의ㆍ의결사항에 관한 사전검토 등을 위하여 위원회에 해당 분야 전문가로 구성된 전문위원회를 둔다. 이 경우 위원회는 전문위원회에 위원회 사무 중 일부를 위임할 수 있다."⟩

/-- 제5조의14제1항. 설치 선언. -/
def «설치».«화물자동차 안전운임신고센터» : Institution .trucking :=
  ⟨"화물자동차 안전운임신고센터", "제5조의14제1항", .required, "국토교통부장관은 화물자동차 안전운임에 미치지 못하는 운임의 지급에 대한 신고를 위하여 화물자동차 안전운임신고센터를 설치ㆍ운영하여야 한다."⟩

/-- 제40조제6항. 설치 선언. -/
def «설치».«화물운송사업분쟁조정협의회» : Institution .trucking :=
  ⟨"화물운송사업분쟁조정협의회", "제40조제6항", .optional, "시ㆍ도지사는 제3항에 따른 위ㆍ수탁계약의 체결ㆍ이행으로 발생하는 분쟁의 해결을 지원하기 위하여 대통령령으로 정하는 바에 따라 화물운송사업분쟁조정협의회를 설치ㆍ운영할 수 있다."⟩

/-- 제51조의2제1항. 설치 선언. -/
def «설치».«공제조합» : Institution .trucking :=
  ⟨"공제조합", "제51조의2제1항", .optional, "운수사업자는 상호간의 협동조직을 통하여 조합원이 자주적인 경제 활동을 영위할 수 있도록 지원하고 조합원의 자동차 사고로 인한 손해배상책임의 보장사업 및 적재물배상 공제사업을 하기 위하여 대통령령으로 정하는 바에 따라 국토교통부장관의 인가를 받아 공제조합(이하 “공제조합”이라 한다)을 설립할 수 있다."⟩

/-- 제51조의4제1항. 설치 선언. -/
def «설치».«운영위원회» : Institution .trucking :=
  ⟨"운영위원회", "제51조의4제1항", .required, "공제조합은 제51조의6에 따른 공제사업에 관한 사항을 심의ㆍ의결하고 그 업무집행을 감독하기 위하여 운영위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제48조제3항. 협회의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제64조제2항. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제1항에 따라 위탁받은 업무에 종사하는 협회ㆍ연합회, 「한국교통안전공단법」에 따른 한국교통안전공단, 「자동차손해배상 보장법」에 따른 자동차손해배상진흥원 또는 전문기관의 임원과 직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제4항. 화물자동차 운송사업의 허가 등 중 ‘3일 이내’. -/
abbrev bound3p4 (days : Nat) : Prop :=
  days ≤ 3

/-- 제3조제8항. 화물자동차 운송사업의 허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p8 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제3조제12항. 화물자동차 운송사업의 허가 등 중 ‘6개월 이내’. -/
abbrev bound3p12 (months : Nat) : Prop :=
  months ≤ 6

/-- 제4조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem4 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제5조제3항. 운임 및 요금 등 중 ‘14일 이내’. -/
abbrev bound5p3 (days : Nat) : Prop :=
  days ≤ 14

/-- 제5조의9제2항. 화물자동차 안전운임위원회의 설치 등 중 ‘15명 이내’. -/
abbrev bound5s9p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제5조의9제3항. 화물자동차 안전운임위원회의 설치 등 중 ‘3명 이내’. -/
abbrev bound5s9p3 (people : Nat) : Prop :=
  people ≤ 3

/-- 제5조의11제1항. 화물자동차 안전운송원가 및 화물자동차 안전운임의 공표 중 ‘매년’의 주기. -/
abbrev annual5s11p1 (years : Nat) : Prop :=
  years = 1

/-- 제5조의11제2항. 화물자동차 안전운송원가 및 화물자동차 안전운임의 공표 중 ‘매년’의 주기. -/
abbrev annual5s11p2 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 운송약관 중 ‘3일 이내’. -/
abbrev bound6p2 (days : Nat) : Prop :=
  days ≤ 3

/-- 제7조제2항. 운송사업자의 책임 중 ‘3개월 이내’. -/
abbrev bound7p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제9조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem9 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조의2제1항. 화물자동차 운수사업의 운전업무 종사의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조의2제2항. 화물자동차 운전자의 교통안전 기록ㆍ관리 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation10s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제11조제17항. 운송사업자의 준수사항 중 ‘1년 이상’. -/
abbrev bound11p17 (years : Nat) : Prop :=
  years ≥ 1

/-- 제12조제1항. 운수종사자의 준수사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제16조제3항. 화물자동차 운송사업의 양도와 양수 등 중 ‘5일 이내’. -/
abbrev bound16p3 (days : Nat) : Prop :=
  days ≤ 5

/-- 제16조제9항. 화물자동차 운송사업의 양도와 양수 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p9 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제1항. 화물자동차 운송사업의 상속 중 ‘90일 이내’. -/
abbrev bound17p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제17조제2항. 화물자동차 운송사업의 상속 중 ‘5일 이내’. -/
abbrev bound17p2 (days : Nat) : Prop :=
  days ≤ 5

/-- 제17조제6항. 화물자동차 운송사업의 상속 중 ‘3개월 이내’. -/
abbrev bound17p6 (months : Nat) : Prop :=
  months ≤ 3

/-- 제19조제1항. 화물자동차 운송사업의 허가취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item1s2 item2 item3 item4 item4s2 item4s3 item5 item6 item7 item7s2 item7s4 item8 item9 item9s2 item10 item11 item12 item12s2 item12s3 item13 item14 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item4s3 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item7s4 ∨ item8 ∨ item9 ∨ item9s2 ∨ item10 ∨ item11 ∨ item12 ∨ item12s2 ∨ item12s3 ∨ item13 ∨ item14

/-- 제19조제1항. 화물자동차 운송사업의 허가취소 등 중 ‘6개월 이내’. -/
abbrev bound19p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제19조제1항제5호. 화물자동차 운송사업의 허가취소 등 중 ‘3개월 이내’. -/
abbrev bound19p1i5 (months : Nat) : Prop :=
  months ≤ 3

/-- 제19조제1항제7호의4. 화물자동차 운송사업의 허가취소 등 중 ‘3회 이상’. -/
abbrev bound19p1i7s4 (times : Nat) : Prop :=
  times ≥ 3

/-- 제19조제1항제11호. 화물자동차 운송사업의 허가취소 등 중 ‘1명 이상’. -/
abbrev bound19p1i11 (people : Nat) : Prop :=
  people ≥ 1

/-- 제19조제1항제12호. 화물자동차 운송사업의 허가취소 등 중 ‘5년 이내’. -/
abbrev bound19p1i12 (years : Nat) : Prop :=
  years ≤ 5

/-- 제20조제1항. 자동차 사용의 정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조제2항. 자동차 사용의 정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조제1항. 과징금의 부과 중 ‘2천만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제22조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem22 (item2 item3 item4 item5 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4 ∨ item5

/-- 제23조제1항. 화물운송 종사자격의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 item5 item6 item7s2 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7s2 ∨ item8 ∨ item9 ∨ item10

/-- 제23조제1항. 화물운송 종사자격의 취소 등 중 ‘6개월 이내’. -/
abbrev bound23p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제24조제3항. 화물자동차 운송주선사업의 허가 등 중 ‘5일 이내’. -/
abbrev bound24p3 (days : Nat) : Prop :=
  days ≤ 5

/-- 제27조제1항. 화물자동차 운송주선사업의 허가취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 item4 item4s2 item5 item6 item7 item8 item8s2 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item8s2 ∨ item9

/-- 제27조제1항. 화물자동차 운송주선사업의 허가취소 등 중 ‘6개월 이내’. -/
abbrev bound27p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제27조제1항제1호. 화물자동차 운송주선사업의 허가취소 등 중 ‘3개월 이내’. -/
abbrev bound27p1i1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제29조제6항. 화물자동차 운송가맹사업의 허가 등 중 ‘20일 이내’. -/
abbrev bound29p6 (days : Nat) : Prop :=
  days ≤ 20

/-- 제32조제1항. 화물자동차 운송가맹사업의 허가취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 item4 item5 item6 item7 item7s2 item8 item9 item10 item11 item12 item13 item13s2 item14 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item13s2 ∨ item14

/-- 제32조제1항. 화물자동차 운송가맹사업의 허가취소 등 중 ‘6개월 이내’. -/
abbrev bound32p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제32조제1항제1호. 화물자동차 운송가맹사업의 허가취소 등 중 ‘3개월 이내’. -/
abbrev bound32p1i1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제32조제1항제12호. 화물자동차 운송가맹사업의 허가취소 등 중 ‘1명 이상’. -/
abbrev bound32p1i12 (people : Nat) : Prop :=
  people ≥ 1

/-- 제32조제1항제13호. 화물자동차 운송가맹사업의 허가취소 등 중 ‘5년 이내’. -/
abbrev bound32p1i13 (years : Nat) : Prop :=
  years ≤ 5

/-- 제35조. 적재물배상보험등의 의무 가입 중 각 호의 결합(어느 하나). -/
abbrev anyItem35 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제37조. 책임보험계약등의 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem37 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제40조제5항. 경영의 위탁 중 ‘2년 이상’. -/
abbrev bound40p5 (years : Nat) : Prop :=
  years ≥ 2

/-- 제40조제7항. 경영의 위탁 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p7 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제40조의2제1항. 위ㆍ수탁계약의 갱신 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem40s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조의2제1항제1호. 위ㆍ수탁계약의 갱신 등 중 ‘6년 이하’. -/
abbrev bound40s2p1i1 (years : Nat) : Prop :=
  years ≤ 6

/-- 제40조의2제2항. 위ㆍ수탁계약의 갱신 등 중 ‘15일 이내’. -/
abbrev bound40s2p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제40조의3제1항. 위ㆍ수탁계약의 해지 등 중 ‘2개월 이상’. -/
abbrev bound40s3p1 (months : Nat) : Prop :=
  months ≥ 2

/-- 제40조의3제1항. 위ㆍ수탁계약의 해지 등 중 ‘2회 이상’. -/
abbrev bound40s3p1n2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제40조의3제3항. 위ㆍ수탁계약의 해지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem40s3p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조의4제4항. 위ㆍ수탁계약의 양도ㆍ양수 중 ‘1개월 이내’. -/
abbrev bound40s4p4 (months : Nat) : Prop :=
  months ≤ 1

/-- 제41조제1항. 경영 지도 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제43조제1항. 재정지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제43조제2항. 재정지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제44조의2제1항. 보조금의 지급 정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem44s2p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제44조의2제2항. 보조금의 지급 정지 등 중 ‘5년 이내’. -/
abbrev bound44s2p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제44조의2제3항. 보조금의 지급 정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem44s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제45조제1항. 공영차고지의 설치 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제46조의2제2항. 화물자동차 휴게소의 확충 중 각 호의 결합(모두). -/
abbrev allItems46s2p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제46조의3제1항. 화물자동차 휴게소의 건설사업 시행 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem46s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제46조의3제4항. 화물자동차 휴게소의 건설사업 시행 등 중 ‘20일 이상’. -/
abbrev bound46s3p4 (days : Nat) : Prop :=
  days ≥ 20

/-- 제46조의3제8항. 화물자동차 휴게소의 건설사업 시행 등 중 ‘60일 이내’. -/
abbrev bound46s3p8 (days : Nat) : Prop :=
  days ≤ 60

/-- 제46조의3제9항. 화물자동차 휴게소의 건설사업 시행 등 중 ‘60일 이내’. -/
abbrev bound46s3p9 (days : Nat) : Prop :=
  days ≤ 60

/-- 제46조의3제10항. 화물자동차 휴게소의 건설사업 시행 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem46s3p10 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제46조의5제1항. 수용 및 사용 중 각 호의 결합(어느 하나). -/
abbrev anyItem46s5p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제46조의5제2항. 수용 및 사용 중 각 호의 결합(어느 하나). -/
abbrev anyItem46s5p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조의5. 화물운송실적관리자료의 비밀유지 중 각 호의 결합(어느 하나). -/
abbrev anyItem47s5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제47조의6제6항. 화물운송서비스평가 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation47s6p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제48조제4항. 협회의 설립 중 ‘5분의 1 이상’. -/
abbrev ratio48p4 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제48조제4항. 협회의 설립 중 ‘3분의 1 이상’. -/
abbrev ratio48p4n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제51조의3제1항. 공제조합의 설립인가 절차 등 중 ‘200인 이상’. -/
abbrev bound51s3p1 (people : Nat) : Prop :=
  people ≥ 200

/-- 제51조의3제1항. 공제조합의 설립인가 절차 등 중 ‘10분의 1 이상’. -/
abbrev ratio51s3p1 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제51조의4제2항. 공제조합의 운영위원회 중 ‘25명 이내’. -/
abbrev bound51s4p2 (people : Nat) : Prop :=
  people ≤ 25

/-- 제51조의4제2항. 공제조합의 운영위원회 중 ‘37명 이내’. -/
abbrev bound51s4p2n2 (people : Nat) : Prop :=
  people ≤ 37

/-- 제51조의5제1항. 운영위원회 위원의 결격 사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem51s5p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제51조의9. 공제조합 임직원에 대한 제재 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem51s9 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제54조제2항. 감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제55조제2항. 자가용 화물자동차 사용신고 중 ‘10일 이내’. -/
abbrev bound55p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제56조의2제1항. 자가용 화물자동차 사용의 제한 또는 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem56s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제56조의2제1항. 자가용 화물자동차 사용의 제한 또는 금지 중 ‘6개월 이내’. -/
abbrev bound56s2p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제59조제1항. 운수종사자의 교육 등 중 ‘1회 이상’. -/
abbrev bound59p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제59조제1항. 운수종사자의 교육 등 중 ‘매년’의 주기. -/
abbrev annual59p1 (years : Nat) : Prop :=
  years = 1

/-- 제59조제3항. 운수종사자의 교육 등 중 ‘매년’의 주기. -/
abbrev annual59p3 (years : Nat) : Prop :=
  years = 1

/-- 제60조의2제1항. 신고포상금 지급 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem60s2p1 (item1 item1s2 item1s3 item2 item2s2 item3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4

/-- 제61조제1항. 보고와 검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem61p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제62조의2제1항. 화물차주 등의 협조의무 등 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation62s2p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제62조의3제3항. 실태조사 및 통계의 작성 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation62s3p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제65조의2. 규제의 재검토 중 ‘3년마다’. -/
abbrev cycle65s2 (years : Nat) : Prop :=
  years = 3

/-- 제66조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem66 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제66조. 벌칙 중 ‘5년 이하’. -/
abbrev bound66 (years : Nat) : Prop :=
  years ≤ 5

/-- 제66조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount66 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제66조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem66s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제66조의2. 벌칙 중 ‘3년 이하’. -/
abbrev bound66s2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제66조의2. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount66s2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제67조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem67 (item1 item1s3 item2 item3 item3s2 item3s3 item4 item5 item6 item6s2 item6s3 item7 : Prop) : Prop :=
  item1 ∨ item1s3 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item6s3 ∨ item7

/-- 제67조. 벌칙 중 ‘2년 이하’. -/
abbrev bound67 (years : Nat) : Prop :=
  years ≤ 2

/-- 제67조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount67 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제68조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem68 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제68조. 벌칙 중 ‘1년 이하’. -/
abbrev bound68 (years : Nat) : Prop :=
  years ≤ 1

/-- 제68조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount68 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제70조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem70p1 (item1s2 item2 item3 : Prop) : Prop :=
  item1s2 ∨ item2 ∨ item3

/-- 제70조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount70p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제70조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount70p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.Trucking
