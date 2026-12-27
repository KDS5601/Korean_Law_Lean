import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지속가능 교통물류 발전법 -/

namespace KoreanLaw.SustainableTransport

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«교통수단» : LegalTerm .sustainableTransport :=
  ⟨"교통수단", "제2조제1호", "“교통수단”이란 「국가통합교통체계효율화법」 제2조제3호에 따른 교통수단을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«교통물류시설» : LegalTerm .sustainableTransport :=
  ⟨"교통물류시설", "제2조제2호", "“교통물류시설”이란 「국가통합교통체계효율화법」 제2조제4호에 따른 교통시설과 「물류정책기본법」 제2조제1항제4호에 따른 물류시설을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«교통물류체계» : LegalTerm .sustainableTransport :=
  ⟨"교통물류체계", "제2조제3호", "“교통물류체계”란 교통 및 물류와 관련된 활동을 효과적으로 수행하기 위하여 서로 유기적으로 연계된 교통수단, 교통물류시설 및 교통물류의 운영과 이와 관련된 산업 및 제도를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«교통물류운영자» : LegalTerm .sustainableTransport :=
  ⟨"교통물류운영자", "제2조제4호", "“교통물류운영자”란 교통수단을 운행하거나 교통물류시설을 경영ㆍ관리하는 자로서 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 「여객자동차 운수사업법」, 「화물자동차 운수사업법」, 「항공사업법」, 「해운법」, 「철도사업법」, 「도시철도법」 및 그 밖의 법률에 따른 교통수단 또는 교통물류시설 관련 사업에 대한 면허, 허가, 인가, 위탁 등을 받거나 등록, 신고 등을 한 자\n나. 교통수단의 운행 또는 교통물류시설의 경영ㆍ관리를 위하여 관련 법률에 따라 설립된 법인\n다. 교통물류시설을 설치ㆍ관리 또는 운영하는 자"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«지속가능성» : LegalTerm .sustainableTransport :=
  ⟨"지속가능성", "제2조제5호", "“지속가능성”이란 현재 세대의 필요를 충족시키기 위하여 미래 세대가 사용할 경제ㆍ사회ㆍ환경ㆍ교통 등의 자원을 낭비하거나 여건을 저하시키지 아니하고 서로 조화와 균형을 이루는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«지속가능 교통물류체계» : LegalTerm .sustainableTransport :=
  ⟨"지속가능 교통물류체계", "제2조제6호", "“지속가능 교통물류체계”란 지속가능성에 기초하여 사람ㆍ화물 등의 이동성과 접근성 향상 등 교통물류의 발전을 이루는 교통물류체계를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«대중교통» : LegalTerm .sustainableTransport :=
  ⟨"대중교통", "제2조제7호", "“대중교통”이란 「대중교통의 육성 및 이용촉진에 관한 법률」 제2조제1호에 따른 대중교통을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«자동차» : LegalTerm .sustainableTransport :=
  ⟨"자동차", "제2조제8호", "“자동차”란 다음 각 목의 어느 하나에 해당하는 것 중 대통령령으로 정하는 것을 말한다.\n가. 「자동차관리법」 제2조제1호에 따른 자동차\n나. 「건설기계관리법」 제2조제1항제1호에 따른 건설기계"⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«국가교통축» : LegalTerm .sustainableTransport :=
  ⟨"국가교통축", "제2조제9호", "“국가교통축”이란 지역 간 간선교통기능(幹線交通機能)을 담당하는 한 개 또는 여러 개의 교통로를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«공공기관» : LegalTerm .sustainableTransport :=
  ⟨"공공기관", "제2조제10호", "“공공기관”이란 중앙행정기관, 지방자치단체 및 다음 각 목의 어느 하나에 해당하는 법인을 말한다.\n가. 「공공기관의 운영에 관한 법률」 제5조에 따른 공기업 및 준정부기관\n나. 「지방공기업법」에 따라 설립된 공사 또는 공단 중 교통물류시설의 개발ㆍ운영 또는 관리를 담당하는 공사 또는 공단"⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«전환교통» : LegalTerm .sustainableTransport :=
  ⟨"전환교통", "제2조제11호", "“전환교통”이란 기존 교통수단을 다른 교통수단으로 전환하여 사람 또는 화물을 운송하는 것을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«교통물류가격» : LegalTerm .sustainableTransport :=
  ⟨"교통물류가격", "제2조제12호", "“교통물류가격”이란 교통수단 이용자가 사람이나 화물 운송의 대가로 해당 교통물류운영자에게 지급하는 운임 및 요금과 교통물류시설 이용자가 시설 이용의 대가로 해당 교통물류운영자에게 지급하는 통행료 및 사용료 등을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«온실가스» : LegalTerm .sustainableTransport :=
  ⟨"온실가스", "제2조제13호", "“온실가스”란 적외선 복사열을 흡수하거나 재방출하여 온실효과를 유발하는 대기 중의 가스상태의 물질로서 이산화탄소(CO2)ㆍ메탄(CH4)ㆍ아산화질소(N2O)ㆍ수소불화탄소(HFCs)ㆍ과불화탄소(PFCs)ㆍ육불화황(SF6)을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«비동력ㆍ무탄소 교통수단» : LegalTerm .sustainableTransport :=
  ⟨"비동력ㆍ무탄소 교통수단", "제2조제14호", "“비동력ㆍ무탄소 교통수단”이란 보행(步行), 자전거 등을 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«경제운전» : LegalTerm .sustainableTransport :=
  ⟨"경제운전", "제2조제15호", "“경제운전”이란 교통수단을 운행하는 방법ㆍ습관 또는 행태 등을 개선하여 연료소비와 온실가스배출 등을 감축(減縮)하는 것을 말한다."⟩

/-- 제49조제1항. 설치 선언. -/
def «설치».«저탄소 녹색교통물류진흥협회» : Institution .sustainableTransport :=
  ⟨"저탄소 녹색교통물류진흥협회", "제49조제1항", .optional, "교통물류운영자, 교통물류와 관련된 학술 및 연구 분야에 종사하는 자, 그 밖에 대통령령으로 정하는 자는 저탄소 녹색교통물류에 관한 조사연구, 기술개발 및 교육ㆍ홍보 등을 하기 위하여 저탄소 녹색교통물류진흥협회(이하 “협회”라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제37조제1항. 보행인구와 보행 여건 변화 등 실태조사 주기. -/
abbrev pedestrianSurvey (population conditions : Prop) (years : Nat) : Prop :=
  population ∧ conditions ∧ years = 5

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제2항. 지속가능 국가교통물류발전 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제8조제1항. 기본계획의 연차별 시행계획 수립 중 ‘매년’의 주기. -/
abbrev annual8p1 (years : Nat) : Prop :=
  years = 1

/-- 제10조제1항. 지방계획의 연차별 시행계획의 수립 중 ‘매년’의 주기. -/
abbrev annual10p1 (years : Nat) : Prop :=
  years = 1

/-- 제15조제1항. 지속가능성 조사ㆍ평가 등 중 ‘매년’의 주기. -/
abbrev annual15p1 (years : Nat) : Prop :=
  years = 1

/-- 제15조제4항. 지속가능성 조사ㆍ평가 등 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation15p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조제1항. 사회경제적 비용 산정 및 관리 중 ‘매년’의 주기. -/
abbrev annual17p1 (years : Nat) : Prop :=
  years = 1

/-- 제31조제2항. 비동력ㆍ무탄소 교통수단 활성화 중 각 호의 결합(모두). -/
abbrev allItems31p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제37조제1항. 보행교통 실태조사 등 중 ‘5년마다’. -/
abbrev cycle37p1 (years : Nat) : Prop :=
  years = 5

/-- 제37조제2항. 보행교통 실태조사 등 중 ‘5년마다’. -/
abbrev cycle37p2 (years : Nat) : Prop :=
  years = 5

/-- 제37조제5항. 보행교통 실태조사 등 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation37p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제38조제2항. 보행교통 개선계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems38p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제42조제2항. 특별지역대책의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems42p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제50조제1항. 지속가능 교통물류체계 개선사업의 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제52조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount52p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.SustainableTransport
