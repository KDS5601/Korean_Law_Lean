import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 기업 활력 제고를 위한 특별법 -/

namespace KoreanLaw.BusinessRevitalization

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«기업» : LegalTerm .businessRevitalization :=
  ⟨"기업", "제2조제1호", "“기업”이란 「상법」 제169조의 회사로서 같은 법 제172조에 따라 성립한 회사를 말한다. 다만, 「상법」 제614조의 외국회사 및 제617조의 유사외국회사는 제외한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«사업재편» : LegalTerm .businessRevitalization :=
  ⟨"사업재편", "제2조제2호", "“사업재편”이란 기업이 사업의 전부 또는 일부의 생산성을 상당 정도 향상시키는 것을 목적으로 하는 활동으로서 다음 각 목의 요건을 모두 갖춘 것을 말한다.\n가. 합병, 분할, 주식의 이전ㆍ취득ㆍ소유, 회사의 설립 등 대통령령으로 정하는 방식에 의하여 사업의 전부 또는 일부의 구조를 변경하는 것\n나. 기업이 사업의 전부 또는 일부의 분야나 방식을 변경하여 새로운 사업에 진출하거나 신기술을 도입하는 등 사업의 혁신을 추진하는 것으로서 대통령령으로 정하는 활동"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«사업재편계획» : LegalTerm .businessRevitalization :=
  ⟨"사업재편계획", "제2조제3호", "“사업재편계획”이란 기업이 사업재편을 추진하기 위하여 제9조에 따른 승인을 받을 목적으로 작성한 계획을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«공급안정 사업재편» : LegalTerm .businessRevitalization :=
  ⟨"공급안정 사업재편", "제2조제4호", "“공급안정 사업재편”이란 기업의 사업재편을 통하여 다음 각 목의 상황을 해소하는 것을 말한다.\n가. 과잉공급: 해당 업종의 국내외 시장상황을 고려할 때 현재 또는 향후 상당 기간 공급의 증가, 수요의 감소 등으로 기업의 매출액 영업이익률이 현저하게 감소하거나 비용 대비 제품ㆍ서비스의 가격변화율이 상대적으로 둔화되는 등 기업의 경영상황이 지속적으로 악화될 것으로 예상되는 상태로서 대통령령으로 정하는 경우\n나. 공급망 위협: 경제ㆍ통상ㆍ정치ㆍ안보 등 대내외 상황 변화 및 자연재해 등으로 국가경제에 필요한 핵심 품목 공급망의 안정성이 훼손될 우려가 있거나 훼손되어 상당한 기간 회복되지 못할 가능성이 있는 경우"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«미래 사업재편» : LegalTerm .businessRevitalization :=
  ⟨"미래 사업재편", "제2조제5호", "“미래 사업재편”이란 다음 각 목에 규정하는 것을 말한다.\n가. 신산업 진출: 기존 산업을 혁신하거나 새로운 사회적ㆍ경제적 가치가 있어 시장성, 파급효과, 성장 잠재력과 국민경제 발전에 대한 기여도가 높을 것으로 예상되는 산업으로서 대통령령으로 정하는 산업으로 진출하는 행위\n나. 디지털전환활동: 공정 최적화, 상품 판매ㆍ서비스 제공 방식의 고도화 등을 위하여 「지능정보화 기본법」 제2조제4호에 따른 지능정보기술과 「산업 디지털 전환 및 인공지능 활용 촉진법」 제2조제1호에 따른 산업데이터를 활용하는 행위 등으로서 대통령령으로 정하는 것\n다. 탄소중립활동: 「기후위기 대응을 위한 탄소중립ㆍ녹색성장 기본법」 제2조제3호를 위하여 공정 최적화, 특정설비나 기술 활용, 연료 및 원료전환 등을 추진함으로써 온실가스 감축과 기후위기에 대응하는 행위로서 대통령령으로 정하는 것"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«산업위기지역 주된 산업» : LegalTerm .businessRevitalization :=
  ⟨"산업위기지역 주된 산업", "제2조제6호", "“산업위기지역 주된 산업”이란 「지역 산업위기 대응 및 지역경제 회복을 위한 특별법」 제8조에 따라 산업위기선제대응지역으로 지정된 지역 및 같은 법 제10조에 따라 산업위기대응특별지역으로 지정된 지역의 주된 산업으로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«주무부처» : LegalTerm .businessRevitalization :=
  ⟨"주무부처", "제2조제7호", "“주무부처”란 사업재편계획의 대상이 되는 해당 사업 분야의 진흥업무를 수행하는 「정부조직법」상의 중앙행정기관을 말한다. 다만, 소관이 불분명한 경우 산업통상부장관이 관계 중앙행정기관의 장과 협의하여 주무부처를 정한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«관계기관» : LegalTerm .businessRevitalization :=
  ⟨"관계기관", "제2조제8호", "“관계기관”이란 제4장에 따른 특례, 제5장에 따른 규제애로 해소 지원, 그 밖에 사업재편계획의 심사 등과 관련되는 관계 중앙행정기관 및 지방자치단체로서 주무부처가 아닌 행정기관을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«지역균형발전» : LegalTerm .businessRevitalization :=
  ⟨"지역균형발전", "제2조제9호", "“지역균형발전”이란 「지방자치분권 및 균형성장에 관한 특별법」 제2조제2호에 따라 전국이 개성있게 골고루 잘 사는 사회를 구현하는 일련의 활동으로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«사업재편계획심의위원회» : Institution .businessRevitalization :=
  ⟨"사업재편계획심의위원회", "제6조제1항", .required, "사업재편계획에 관한 중요한 사항을 심의하기 위하여 산업통상부에 사업재편계획심의위원회(이하 “심의위원회”라 한다)를 둔다."⟩

/-- 제6조제12항. 설치 선언. -/
def «설치».«사업재편판정위원회» : Institution .businessRevitalization :=
  ⟨"사업재편판정위원회", "제6조제12항", .required, "제9조제2항에 따른 신청기업이 사업재편을 통하여 하려는 사업이나 활동이 미래 사업재편에 해당하는지 여부에 관한 심의를 위하여 심의위원회에 사업재편판정위원회를 둔다."⟩

/-- 제36조의2제1항. 설치 선언. -/
def «설치».«사업재편종합지원센터» : Institution .businessRevitalization :=
  ⟨"사업재편종합지원센터", "제36조의2제1항", .optional, "산업통상부장관은 제36조제1항의 위탁 업무를 원활히 수행하기 위하여 사업재편종합지원센터(이하 “종합지원센터”라 한다)를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제4항. 사업재편계획심의위원회. 위원장 포함 구성 인원에 한정한다. -/
abbrev board (members chairs : Nat) : Prop :=
  chairs = 2 ∧ chairs ≤ members ∧ members ≤ 20

/-- 제37조의2. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
심의위원회 및 판정위원회의 위원 중 공무원이 아닌 위원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 적용범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조제4항. 사업재편계획심의위원회 중 ‘20명 이내’. -/
abbrev bound6p4 (people : Nat) : Prop :=
  people ≤ 20

/-- 제6조제6항. 사업재편계획심의위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제6조제13항. 사업재편계획심의위원회 중 ‘5인 이상’. -/
abbrev bound6p13 (people : Nat) : Prop :=
  people ≥ 5

/-- 제7조제2항. 사업재편계획실시지침 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제9조제8항. 사업재편계획의 승인신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p8 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제10조제2항. 사업재편계획의 심의 및 승인 중 ‘60일 이내’. -/
abbrev bound10p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제10조제2항. 사업재편계획의 심의 및 승인 중 ‘60일 이내’. -/
abbrev bound10p2n2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제13조제1항. 사업재편계획 승인의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제16조제2항. 소규모 합병 등에 대한 특례 중 ‘100분의 10 이내’. -/
abbrev ratio16p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 10 * base

/-- 제17조. 간이합병 등에 대한 특례 중 ‘100분의 90이상’. -/
abbrev ratio17 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 90 * base

/-- 제17조. 간이합병 등에 대한 특례 중 ‘3분의 2 이상’. -/
abbrev ratio17n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제19조제1항. 채권자보호절차에 대한 특례 중 ‘10일 이상’. -/
abbrev bound19p1 (days : Nat) : Prop :=
  days ≥ 10

/-- 제19조제2항. 채권자보호절차에 대한 특례 중 ‘10일 이상’. -/
abbrev bound19p2 (days : Nat) : Prop :=
  days ≥ 10

/-- 제20조제1항. 주식매수청구권에 대한 특례 중 ‘10일 이내’. -/
abbrev bound20p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제20조제2항. 주식매수청구권에 대한 특례 중 ‘6개월 이내’. -/
abbrev bound20p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제20조제2항. 주식매수청구권에 대한 특례 중 ‘3개월 이내’. -/
abbrev bound20p2n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제22조제2항. 지주회사의 자회사 규제에 관한 특례 중 각 호의 결합(모두). -/
abbrev allItems22p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제23조제1항. 지주회사의 손자회사 규제에 관한 특례 중 각 호의 결합(모두). -/
abbrev allItems23p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제24조의3제1항. 상생형 사업재편 지원기업 중 각 호의 결합(모두). -/
abbrev allItems24s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제24조의3제4항. 상생형 사업재편 지원기업 중 각 호의 결합(모두). -/
abbrev allItems24s3p4 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제31조의2제2항. 산업용지 등의 처분제한 등에 대한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s2p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제31조의2제4항. 산업용지 등의 처분제한 등에 대한 특례 중 ‘60일 이내’. -/
abbrev bound31s2p4 (days : Nat) : Prop :=
  days ≤ 60

/-- 제32조제2항제1호. 법령등의 해석 및 적용의 확인 중 ‘60일 이내’. -/
abbrev bound32p2i1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제32조제2항제2호. 법령등의 해석 및 적용의 확인 중 ‘60일 이내’. -/
abbrev bound32p2i2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제38조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount38p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제38조제2항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount38p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제38조제3항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount38p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제38조제4항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount38p4 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.BusinessRevitalization
