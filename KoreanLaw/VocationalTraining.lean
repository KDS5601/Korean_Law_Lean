import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 직업교육훈련 촉진법 -/

namespace KoreanLaw.VocationalTraining

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«직업교육훈련» : LegalTerm .vocationalTraining :=
  ⟨"직업교육훈련", "제2조제1호", "“직업교육훈련”이란 「산업교육진흥 및 산학협력촉진에 관한 법률」 및 「국민 평생 직업능력 개발법」과 그 밖의 다른 법령에 따라 학생과 근로자 등에게 취업 또는 직무수행에 필요한 지식ㆍ기술 및 태도를 습득ㆍ향상시키기 위하여 실시하는 직업교육 및 직업훈련을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«직업교육훈련기관» : LegalTerm .vocationalTraining :=
  ⟨"직업교육훈련기관", "제2조제2호", "“직업교육훈련기관”이란 직업교육훈련을 실시하는 기관 또는 시설을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«직업교육훈련생» : LegalTerm .vocationalTraining :=
  ⟨"직업교육훈련생", "제2조제3호", "“직업교육훈련생”이란 직업교육훈련을 받고 있는 사람 또는 받으려는 사람을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«직업교육훈련교원» : LegalTerm .vocationalTraining :=
  ⟨"직업교육훈련교원", "제2조제4호", "“직업교육훈련교원”이란 직업교육훈련기관에서 직업교육훈련생을 지도하는 사람을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«산학협동» : LegalTerm .vocationalTraining :=
  ⟨"산학협동", "제2조제5호", "“산학협동”이란 직업교육훈련기관과 산업체(산업체단체 및 연구기관을 포함한다. 이하 같다)가 산업인력의 양성과 산업기술의 개발을 위하여 다음 각 목의 사항에 관하여 서로 협력하는 활동을 말한다.\n가. 인력ㆍ시설ㆍ설비와 직업교육훈련 정보의 공동활용 및 협동연구\n나. 특약에 의한 학과 또는 직업교육훈련과정의 설치\n다. 직업교육훈련의 위탁 실시"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«원격직업교육훈련» : LegalTerm .vocationalTraining :=
  ⟨"원격직업교육훈련", "제2조제6호", "“원격직업교육훈련”이란 분리된 장소에서 정보통신매체를 이용하여 실시되는 직업교육훈련을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«현장실습» : LegalTerm .vocationalTraining :=
  ⟨"현장실습", "제2조제7호", "“현장실습”이란 직업교육훈련생이 향후 진로와 관련하여 취업 및 직무수행에 필요한 지식ㆍ기술 및 태도를 습득할 수 있도록 직업현장에서 실시하는 교육훈련과정을 말한다."⟩

/-- 제7조의3제1항. 설치 선언. -/
def «설치».«취업지원센터_제7조의3제1항» : Institution .vocationalTraining :=
  ⟨"취업지원센터", "제7조의3제1항", .optional, "교육부장관 및 시ㆍ도교육감은 「초ㆍ중등교육법」 제2조에 따른 학교의 현장실습 지원, 취업역량강화 등 직업교육훈련 활성화를 위하여 취업지원센터를 설치ㆍ운영할 수 있다."⟩

/-- 제7조의3제3항. 설치 선언. -/
def «설치».«취업지원센터_제7조의3제3항» : Institution .vocationalTraining :=
  ⟨"취업지원센터", "제7조의3제3항", .optional, "시ㆍ도교육감은 제2조제2호에 따른 직업교육훈련기관 또는 시ㆍ도교육청에 취업지원센터를 설치할 수 있다."⟩

/-- 제18조제1항. 설치 선언. -/
def «설치».«직업교육훈련협의회» : Institution .vocationalTraining :=
  ⟨"직업교육훈련협의회", "제18조제1항", .required, "지방자치단체의 직업교육훈련에 관한 사항을 심의하기 위하여 특별시ㆍ광역시ㆍ도 및 특별자치도에 직업교육훈련협의회(이하 “협의회”라 한다)를 두며, 시ㆍ군ㆍ자치구에는 협의회를 둘 수 있다."⟩

/-- 제20조. 설치 선언. -/
def «설치».«운영위원회» : Institution .vocationalTraining :=
  ⟨"운영위원회", "제20조", .optional, "직업교육훈련기관은 효율적인 직업교육훈련운영계획의 수립ㆍ시행, 산학협동의 추진 등을 위하여 산업체 및 직업교육훈련계를 대표하는 사람, 학부모, 직업교육훈련교원, 지역사회를 대표하는 사람 등으로 구성되는 운영위원회를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조의2제1항. 미성년 또는 재학 중인 훈련생의 현장실습 상한이다.
분 단위의 일별·주별 시간을 각각 판정한다. -/
abbrev hours (minor enrolled : Prop) (agreed : Bool) (day week : Nat) :=
  minor ∨ enrolled →
    day ≤ (if agreed then 8 else 7) * 60 ∧ week ≤ (if agreed then 40 else 35) * 60

/-- 제9조의2제2항. 자정부터 지난 분을 입력한다. 연장 합의로도 야간·휴일 금지는 해제되지 않는다. -/
abbrev forbidden (minor enrolled holiday : Prop) (minute : Nat) :=
  (minor ∨ enrolled) ∧ minute < 24 * 60 ∧ (holiday ∨ minute ≥ 22 * 60 ∨ minute < 6 * 60)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제2항. 직업교육훈련 기본계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item3s2 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item3s2 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제4조제2항제7호. 직업교육훈련 기본계획의 수립ㆍ시행 중 ‘15세 이상 34세 이하’. -/
abbrev bound4p2i7 (age : Nat) : Prop :=
  age ≥ 15 ∧ age ≤ 34

/-- 제4조제4항. 직업교육훈련 기본계획의 수립ㆍ시행 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제2항. 현장실습 중 ‘매년’의 주기. -/
abbrev annual7p2 (years : Nat) : Prop :=
  years = 1

/-- 제7조의2제2항. 현장실습 운영기준 중 각 호의 결합(모두). -/
abbrev allItems7s2p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제19조제1항. 협의회의 구성 중 ‘15명 이내’. -/
abbrev bound19p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제26조. 벌칙 중 ‘2년 이하’. -/
abbrev bound26 (years : Nat) : Prop :=
  years ≤ 2

/-- 제26조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount26 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제27조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount27p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.VocationalTraining
