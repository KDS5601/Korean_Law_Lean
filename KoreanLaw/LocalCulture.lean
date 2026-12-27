import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지역문화진흥법 -/

namespace KoreanLaw.LocalCulture

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«지역문화» : LegalTerm .localCulture :=
  ⟨"지역문화", "제2조제1호", "“지역문화”란 「지방자치법」에 따른 지방자치단체 행정구역 또는 공통의 역사적ㆍ문화적 정체성을 이루고 있는 지역을 기반으로 하는 문화유산, 문화예술, 생활문화, 문화산업 및 이와 관련된 유형ㆍ무형의 문화적 활동을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«생활문화» : LegalTerm .localCulture :=
  ⟨"생활문화", "제2조제2호", "“생활문화”란 지역의 주민이 문화적 욕구 충족을 위하여 자발적이거나 일상적으로 참여하여 행하는 유형ㆍ무형의 문화적 활동을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«문화예술» : LegalTerm .localCulture :=
  ⟨"문화예술", "제2조제3호", "“문화예술”이란 「문화예술진흥법」 제2조제1항제1호에 따른 문화예술을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«문화시설» : LegalTerm .localCulture :=
  ⟨"문화시설", "제2조제4호", "“문화시설”이란 「문화예술진흥법」 제2조제1항제3호에 따른 문화시설을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«생활문화시설» : LegalTerm .localCulture :=
  ⟨"생활문화시설", "제2조제5호", "“생활문화시설”이란 생활문화가 직접적ㆍ간접적으로 이루어지는 시설로서 대통령령으로 정하는 시설을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«문화도시» : LegalTerm .localCulture :=
  ⟨"문화도시", "제2조제6호", "“문화도시”란 문화예술ㆍ문화산업ㆍ관광ㆍ전통ㆍ역사ㆍ영상 등 지역별 특색 있는 문화자원을 효과적으로 활용하여 문화 창조력을 강화할 수 있도록 제15조에 따라 지정된 도시를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«문화지구» : LegalTerm .localCulture :=
  ⟨"문화지구", "제2조제7호", "“문화지구”란 문화시설과 문화업종의 육성, 특성화된 문화예술 활동의 활성화 또는 문화자원과 문화적 특성의 보존을 위하여 제18조에 따라 지정된 지구를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«지역문화전문인력» : LegalTerm .localCulture :=
  ⟨"지역문화전문인력", "제2조제8호", "“지역문화전문인력”이란 지역문화의 기획ㆍ개발ㆍ평가 등의 업무를 수행할 수 있는 지식과 능력을 갖춘 사람을 말한다."⟩

/-- 제6조의2제1항. 설치 선언. -/
def «설치».«지역문화협력위원회» : Institution .localCulture :=
  ⟨"지역문화협력위원회", "제6조의2제1항", .required, "지역문화의 진흥에 관한 사항을 심의하기 위하여 문화체육관광부장관 소속으로 지역문화협력위원회(이하 “협력위원회”라 한다)를 두고, 특별시ㆍ통합특별시ㆍ광역시ㆍ특별자치시ㆍ도 및 특별자치도(이하 “시ㆍ도”라 한다)에 시ㆍ도 지역문화협력위원회(이하 “시ㆍ도 협력위원회”라 한다)를 둔다."⟩

/-- 제6조의2제1항. 설치 선언. -/
def «설치».«시ㆍ도 지역문화협력위원회» : Institution .localCulture :=
  ⟨"시ㆍ도 지역문화협력위원회", "제6조의2제1항", .required, "지역문화의 진흥에 관한 사항을 심의하기 위하여 문화체육관광부장관 소속으로 지역문화협력위원회(이하 “협력위원회”라 한다)를 두고, 특별시ㆍ통합특별시ㆍ광역시ㆍ특별자치시ㆍ도 및 특별자치도(이하 “시ㆍ도”라 한다)에 시ㆍ도 지역문화협력위원회(이하 “시ㆍ도 협력위원회”라 한다)를 둔다."⟩

/-- 제14조제1항. 설치 선언. -/
def «설치».«문화도시심의위원회» : Institution .localCulture :=
  ⟨"문화도시심의위원회", "제14조제1항", .required, "문화도시 조성사업을 효율적으로 추진하기 위하여 문화체육관광부장관 소속으로 문화도시심의위원회(이하 “심의위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조의2제3항. 문화체육관광부장관 소속 지역문화협력위원회 위원장 포함 정원. -/
abbrev committee (chairs members : Nat) : Prop :=
  chairs = 2 ∧ chairs ≤ members ∧ members ≤ 20

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 지역문화진흥기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제4항. 지역문화진흥기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle6p4 (years : Nat) : Prop :=
  years = 5

/-- 제6조의2제3항. 지역문화협력위원회의 설치ㆍ운영 등 중 ‘20명 이내’. -/
abbrev bound6s2p3 (people : Nat) : Prop :=
  people ≤ 20

/-- 제11조제1항. 지역문화실태조사 중 ‘3년마다’. -/
abbrev cycle11p1 (years : Nat) : Prop :=
  years = 3

/-- 제13조의2제2항. 지역문화정보시스템의 구축ㆍ운영 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제13조의4제1항. 지정 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제4항. 문화도시의 지정 중 각 호의 결합(모두). -/
abbrev allItems15p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제16조제1항. 문화도시의 지정 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조제1항. 문화지구의 지정ㆍ관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제3항. 문화지구의 지정ㆍ관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount24p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.LocalCulture
