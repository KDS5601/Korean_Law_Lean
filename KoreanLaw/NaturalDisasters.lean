import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 자연재해대책법 -/

namespace KoreanLaw.NaturalDisasters

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«재해» : LegalTerm .naturalDisasters :=
  ⟨"재해", "제2조제1호", "“재해”란 「재난 및 안전관리 기본법」(이하 “기본법”이라 한다) 제3조제1호에 따른 재난으로 인하여 발생하는 피해를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«자연재해» : LegalTerm .naturalDisasters :=
  ⟨"자연재해", "제2조제2호", "“자연재해”란 기본법 제3조제1호가목에 따른 자연재난(이하 “자연재난”이라 한다)으로 인하여 발생하는 피해를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«풍수해» : LegalTerm .naturalDisasters :=
  ⟨"풍수해", "제2조제3호", "“풍수해”(風水害)란 태풍, 홍수, 호우, 강풍, 풍랑, 해일, 조수, 대설, 그 밖에 이에 준하는 자연현상으로 인하여 발생하는 재해를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«재해영향성검토» : LegalTerm .naturalDisasters :=
  ⟨"재해영향성검토", "제2조제4호", "“재해영향성검토”란 자연재해에 영향을 미치는 행정계획으로 인한 재해 유발 요인을 예측ㆍ분석하고 이에 대한 대책을 마련하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«재해영향평가» : LegalTerm .naturalDisasters :=
  ⟨"재해영향평가", "제2조제5호", "“재해영향평가”란 자연재해에 영향을 미치는 개발사업으로 인한 재해 유발 요인을 조사ㆍ예측ㆍ평가하고 이에 대한 대책을 마련하는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«자연재해저감 종합계획» : LegalTerm .naturalDisasters :=
  ⟨"자연재해저감 종합계획", "제2조제6호", "“자연재해저감 종합계획”이란 지역별로 자연재해의 예방 및 저감(低減)을 위하여 특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사ㆍ특별자치도지사(이하 “시ㆍ도지사”라 한다) 및 시장ㆍ군수가 자연재해 안전도에 대한 진단 등을 거쳐 수립한 종합계획을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«우수유출저감시설» : LegalTerm .naturalDisasters :=
  ⟨"우수유출저감시설", "제2조제7호", "“우수유출저감시설”이란 우수(雨水)의 직접적인 유출을 억제하기 위하여 인위적으로 우수를 지하로 스며들게 하거나 지하에 가두어 두는 시설과 가두어 둔 우수를 원활하게 흐르도록 하는 시설을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«수방기준» : LegalTerm .naturalDisasters :=
  ⟨"수방기준", "제2조제8호", "“수방기준”(水防基準)이란 풍수해로부터 시설물의 수해 내구성(耐久性)을 강화하고 지하 공간의 침수를 방지하기 위하여 관계 중앙행정기관의 장 또는 행정안전부장관이 정하는 기준을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«침수흔적도» : LegalTerm .naturalDisasters :=
  ⟨"침수흔적도", "제2조제9호", "“침수흔적도”란 풍수해로 인한 침수 기록을 표시한 도면을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«재해복구보조금» : LegalTerm .naturalDisasters :=
  ⟨"재해복구보조금", "제2조제10호", "“재해복구보조금”이란 중앙행정기관이 재해복구사업을 위하여 특별시ㆍ광역시ㆍ특별자치시ㆍ도ㆍ특별자치도(이하 “시ㆍ도”라 한다) 및 시ㆍ군ㆍ구(자치구를 말한다. 이하 같다)에 지원하는 보조금을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«지구단위 홍수방어기준» : LegalTerm .naturalDisasters :=
  ⟨"지구단위 홍수방어기준", "제2조제12호", "“지구단위 홍수방어기준”이란 상습침수지역이나 재해위험도가 높은 지역에 대하여 침수 피해를 방지하기 위하여 행정안전부장관이 정한 기준을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«재해지도» : LegalTerm .naturalDisasters :=
  ⟨"재해지도", "제2조제13호", "“재해지도”란 풍수해로 인한 침수 흔적, 침수 예상 및 재해정보 등을 표시한 도면을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«방재관리대책대행자» : LegalTerm .naturalDisasters :=
  ⟨"방재관리대책대행자", "제2조제14호", "“방재관리대책대행자”란 재해영향성검토 등 방재관리대책에 관한 업무를 전문적으로 대행하기 위하여 제38조제2항에 따라 행정안전부장관에게 등록한 자를 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«자연재해 안전도 진단» : LegalTerm .naturalDisasters :=
  ⟨"자연재해 안전도 진단", "제2조제15호", "“자연재해 안전도 진단”이란 자연재해 위험에 대하여 지역별로 안전도를 진단하는 것을 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«방재기술» : LegalTerm .naturalDisasters :=
  ⟨"방재기술", "제2조제16호", "“방재기술”이란 자연재해의 예방ㆍ대비ㆍ대응ㆍ복구 및 기후변화에 신속하고 효율적인 대처를 통하여 인명과 재산 피해를 최소화시킬 수 있는 자연재해에 대한 예측ㆍ규명ㆍ저감ㆍ정보화 및 방재 관련 제품생산ㆍ제도ㆍ정책 등에 관한 모든 기술을 말한다."⟩

/-- 제2조제17호. 정의 선언. -/
def «정의».«방재산업» : LegalTerm .naturalDisasters :=
  ⟨"방재산업", "제2조제17호", "“방재산업”이란 방재시설의 설계ㆍ시공ㆍ제작ㆍ관리, 방재제품의 생산ㆍ유통, 이와 관련된 서비스의 제공, 그 밖에 자연재해의 예방ㆍ대비ㆍ대응ㆍ복구 및 기후변화 적응과 관련된 산업을 말한다."⟩

/-- 제2조제18호. 정의 선언. -/
def «정의».«지구단위종합복구» : LegalTerm .naturalDisasters :=
  ⟨"지구단위종합복구", "제2조제18호", "“지구단위종합복구”란 자연재해로 인한 피해가 발생한 지역을 하나의 지구로 묶어서 지역적ㆍ지형적 특성, 시설물 간 연계성, 자연재해에 대한 회복력 강화 등을 고려하여 종합적으로 복구하는 것을 말한다."⟩

/-- 제4조제8항. 설치 선언. -/
def «설치».«재해영향평가심의위원회» : Institution .naturalDisasters :=
  ⟨"재해영향평가심의위원회", "제4조제8항", .optional, "행정안전부장관은 다음 각 호의 사항을 전문적으로 심의하기 위하여 재해영향평가심의위원회(이하 “심의위원회”라 한다)를 구성ㆍ운영할 수 있다.\n1. 재해영향평가등의 협의 요청 사항\n2. 제46조제1항에 따른 자체복구계획 또는 같은 조 제2항에 따른 재해복구계획에 따라 시행하는 사업(이하 “재해복구사업”이라 한다)에 관한 사항"⟩

/-- 제4조제9항. 설치 선언. -/
def «설치».«분과위원회» : Institution .naturalDisasters :=
  ⟨"분과위원회", "제4조제9항", .optional, "심의위원회를 효율적으로 운영하기 위하여 심의위원회에 분야별로 분과위원회를 구성ㆍ운영할 수 있다. 이 경우 분과위원회의 심의는 심의위원회의 심의로 본다."⟩

/-- 제10조제1항. 설치 선언. -/
def «설치».«재해경감대책협의회» : Institution .naturalDisasters :=
  ⟨"재해경감대책협의회", "제10조제1항", .optional, "행정안전부장관은 제9조에 따른 재해 원인의 조사ㆍ분석ㆍ평가 등에 필요한 업무 협조, 재해 경감을 위한 조사ㆍ연구, 그 밖의 재해경감대책 수립을 위하여 지방자치단체 및 관련 분야 전문단체들이 참여하는 재해경감대책협의회를 구성ㆍ운영할 수 있다."⟩

/-- 제50조제2항. 정의 선언. -/
def «정의».«일괄입찰» : LegalTerm .naturalDisasters :=
  ⟨"일괄입찰", "제50조제2항", "제1항에서 “일괄입찰”이란 재해복구사업의 시행청이 제시하는 지침에 따라 입찰할 때 공사의 설계서, 시공에 필요한 도면 및 서류를 작성하여 입찰서와 함께 제출하는 설계ㆍ시공 입찰을 말한다."⟩

/-- 제66조제1항. 설치 선언. -/
def «설치».«지역자율방재단» : Institution .naturalDisasters :=
  ⟨"지역자율방재단", "제66조제1항", .optional, "시장ㆍ군수ㆍ구청장은 지역의 자율적인 방재 기능을 강화하기 위하여 지역주민, 봉사단체, 방재 관련 업체, 전문가 등으로 지역자율방재단을 구성ㆍ운영할 수 있다."⟩

/-- 제66조의2제1항. 설치 선언. -/
def «설치».«전국자율방재단연합회» : Institution .naturalDisasters :=
  ⟨"전국자율방재단연합회", "제66조의2제1항", .optional, "지역자율방재단 상호간의 교류와 협력 증진을 위하여 전국자율방재단연합회(이하 “연합회”라 한다)를 설립할 수 있다."⟩

/-- 제72조제1항. 설치 선언. -/
def «설치».«한국방재협회» : Institution .naturalDisasters :=
  ⟨"한국방재협회", "제72조제1항", .optional, "재해대책에 관한 연구 및 정보교류의 활성화와 국민방재역량 제고를 위하여 한국방재협회(이하 “협회”라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제41조제2항. 휴업 사업 재개신고 수령일부터 수리 여부 통지 기한. -/
abbrev resumption (received notified : Prop) (days : Nat) : Prop :=
  received → notified ∧ days ≤ 10

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조의2. 사업 착공 등의 통보 중 ‘3개월 이상’. -/
abbrev bound6s2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제6조의3제2항. 재해영향평가등의 협의 내용 등에 대한 이행의무의 승계 등 중 ‘30일 이내’. -/
abbrev bound6s3p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제13조제1항. 자연재해위험개선지구 정비계획의 수립 중 ‘5년마다’. -/
abbrev cycle13p1 (years : Nat) : Prop :=
  years = 5

/-- 제13조제3항. 자연재해위험개선지구 정비계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems13p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제14조제1항. 자연재해위험개선지구 정비사업계획의 수립 중 ‘매년’의 주기. -/
abbrev annual14p1 (years : Nat) : Prop :=
  years = 1

/-- 제14조의2제3항. 자연재해위험개선지구 정비사업 실시계획의 수립ㆍ공고 등 중 ‘15일 이내’. -/
abbrev bound14s2p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제16조제1항. 자연재해저감 종합계획의 수립 중 ‘10년마다’. -/
abbrev cycle16p1 (years : Nat) : Prop :=
  years = 10

/-- 제16조의2제1항. 자연재해저감 시행계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual16s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제16조의2제2항. 자연재해저감 시행계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual16s2p2 (years : Nat) : Prop :=
  years = 1

/-- 제16조의3제2항. 자연재해저감 시행계획의 시행 등 중 ‘매년’의 주기. -/
abbrev annual16s3p2 (years : Nat) : Prop :=
  years = 1

/-- 제16조의4제3항. 지역별 방재성능목표 설정ㆍ운용 중 ‘5년마다’. -/
abbrev cycle16s4p3 (years : Nat) : Prop :=
  years = 5

/-- 제18조제3항. 지구단위 홍수방어기준의 설정 및 활용 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation18p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제19조제1항. 우수유출저감대책 수립 중 ‘5년마다’. -/
abbrev cycle19p1 (years : Nat) : Prop :=
  years = 5

/-- 제19조제3항. 우수유출저감대책 수립 중 각 호의 결합(모두). -/
abbrev allItems19p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제19조의2제1항. 우수유출저감시설 사업계획의 수립 중 ‘매년’의 주기. -/
abbrev annual19s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제19조의5제1항. 우수유출저감시설 설치를 위한 토지의 사용 요청 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s5p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조의5제2항. 우수유출저감시설 설치를 위한 토지의 사용 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation19s5p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제21조제4항. 각종 재해지도의 제작ㆍ활용 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation21p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제21조의2제5항. 재해 상황의 기록 및 보존 등 중 ‘매년’의 주기. -/
abbrev annual21s2p5 (years : Nat) : Prop :=
  years = 1

/-- 제25조의4제3항. 해일피해경감계획의 수립ㆍ추진 등 중 각 호의 결합(모두). -/
abbrev allItems25s4p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제29조의2제2항. 가뭄 방재를 위한 예보 및 경보 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation29s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제39조. 대행자 등록의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem39 (item1 item3 item4 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4

/-- 제40조의2제2항. 대행자의 권리ㆍ의무의 승계 중 ‘30일 이내’. -/
abbrev bound40s2p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제41조제2항. 업무의 휴업 또는 폐업 중 ‘10일 이내’. -/
abbrev bound41p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제42조제1항. 대행자의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제42조제1항. 대행자의 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound42p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제42조제1항제1호. 대행자의 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound42p1i1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제42조제1항제3호. 대행자의 등록취소 등 중 ‘1년 이내’. -/
abbrev bound42p1i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제42조제1항제9호. 대행자의 등록취소 등 중 ‘2년 이내’. -/
abbrev bound42p1i9 (years : Nat) : Prop :=
  years ≤ 2

/-- 제42조제1항제9호. 대행자의 등록취소 등 중 ‘2년 이상’. -/
abbrev bound42p1i9n2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제49조제3항. 재해복구사업 실시계획의 작성ㆍ공고 등 중 ‘15일 이내’. -/
abbrev bound49p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제55조의2제1항. 자연재해복구에 관한 연차보고 중 ‘매년’의 주기. -/
abbrev annual55s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제55조의2제2항. 자연재해복구에 관한 연차보고 중 각 호의 결합(모두). -/
abbrev allItems55s2p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제58조의2제2항. 방재기술 진흥계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems58s2p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제59조제3항. 방재기술의 실용화 중 각 호의 결합(어느 하나). -/
abbrev anyItem59p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제60조제4항. 방재기술평가의 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제69조제1항. 법률 등을 위반한 자에 대한 처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem69p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제75조의2제2항. 자연재해 안전도 진단 중 각 호의 결합(모두). -/
abbrev allItems75s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제76조의2. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem76s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제77조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem77p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제77조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound77p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제77조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount77p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제77조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem77p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제77조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound77p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제77조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount77p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제77조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem77p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제77조제3항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount77p3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제78조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare78 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제79조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem79p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제79조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount79p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제79조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem79p2 (item1 item1s2 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제79조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount79p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.NaturalDisasters
