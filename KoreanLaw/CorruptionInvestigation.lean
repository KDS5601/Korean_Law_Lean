import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 고위공직자범죄수사처 설치 및 운영에 관한 법률 -/

namespace KoreanLaw.CorruptionInvestigation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«고위공직자» : LegalTerm .corruptionInvestigation :=
  ⟨"고위공직자", "제2조제1호", "“고위공직자”란 다음 각 목의 어느 하나의 직(職)에 재직 중인 사람 또는 그 직에서 퇴직한 사람을 말한다. 다만, 장성급 장교는 현역을 면한 이후도 포함된다.\n가. 대통령\n나. 국회의장 및 국회의원\n다. 대법원장 및 대법관\n라. 헌법재판소장 및 헌법재판관\n마. 국무총리와 국무총리비서실 소속의 정무직공무원\n바. 중앙선거관리위원회의 정무직공무원\n사. 「공공감사에 관한 법률」 제2조제2호에 따른 중앙행정기관의 정무직공무원\n아. 대통령비서실ㆍ국가안보실ㆍ대통령경호처ㆍ국가정보원 소속의 3급 이상 공무원\n자. 국회사무처, 국회도서관, 국회예산정책처, 국회입법조사처, 국회기록원의 정무직공무원\n차. 대법원장비서실, 사법정책연구원, 법원공무원교육원, 헌법재판소사무처의 정무직공무원\n카. 검찰총장\n타. 특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사ㆍ특별자치도지사 및 교육감\n파. 판사 및 검사\n하. 경무관 이상 경찰공무원\n거. 중대범죄수사청장 및 3급 이상 중대범죄수사청수사관\n너. 장성급 장교\n더. 금융감독원 원장ㆍ부원장ㆍ감사\n러. 감사원ㆍ국세청ㆍ공정거래위원회ㆍ금융위원회 소속의 3급 이상 공무원"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«가족» : LegalTerm .corruptionInvestigation :=
  ⟨"가족", "제2조제2호", "“가족”이란 배우자, 직계존비속을 말한다. 다만, 대통령의 경우에는 배우자와 4촌 이내의 친족을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«고위공직자범죄» : LegalTerm .corruptionInvestigation :=
  ⟨"고위공직자범죄", "제2조제3호", "“고위공직자범죄”란 고위공직자로 재직 중에 본인 또는 본인의 가족이 범한 다음 각 목의 어느 하나에 해당하는 죄를 말한다. 다만, 가족의 경우에는 고위공직자의 직무와 관련하여 범한 죄에 한정한다.\n가. 「형법」 제122조부터 제133조까지의 죄(다른 법률에 따라 가중처벌되는 경우를 포함한다)\n나. 직무와 관련되는 「형법」 제141조, 제225조, 제227조, 제227조의2, 제229조(제225조, 제227조 및 제227조의2의 행사죄에 한정한다), 제355조부터 제357조까지 및 제359조의 죄(다른 법률에 따라 가중처벌되는 경우를 포함한다)\n다. 「특정범죄 가중처벌 등에 관한 법률」 제3조의 죄\n라. 「변호사법」 제111조의 죄\n마. 「정치자금법」 제45조의 죄\n바. 「국가정보원법」 제21조 및 제22조의 죄\n사. 「국회에서의 증언ㆍ감정 등에 관한 법률」 제14조제1항의 죄\n아. 가목부터 마목까지의 죄에 해당하는 범죄행위로 인한 「범죄수익은닉의 규제 및 처벌 등에 관한 법률」 제2조제4호의 범죄수익등과 관련된 같은 법 제3조 및 제4조의 죄"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«관련범죄» : LegalTerm .corruptionInvestigation :=
  ⟨"관련범죄", "제2조제4호", "“관련범죄”란 다음 각 목의 어느 하나에 해당하는 죄를 말한다.\n가. 고위공직자와 「형법」 제30조부터 제32조까지의 관계에 있는 자가 범한 제3호 각 목의 어느 하나에 해당하는 죄\n나. 고위공직자를 상대로 한 자의 「형법」 제133조, 제357조제2항의 죄\n다. 고위공직자범죄와 관련된 「형법」 제151조제1항, 제152조, 제154조부터 제156조까지의 죄 및 「국회에서의 증언ㆍ감정 등에 관한 법률」 제14조제1항의 죄\n라. 고위공직자범죄 수사 과정에서 인지한 그 고위공직자범죄와 직접 관련성이 있는 죄로서 해당 고위공직자가 범한 죄"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«고위공직자범죄등» : LegalTerm .corruptionInvestigation :=
  ⟨"고위공직자범죄등", "제2조제5호", "“고위공직자범죄등”이란 제3호와 제4호의 죄를 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«고위공직자범죄수사처장후보추천위원회» : Institution .corruptionInvestigation :=
  ⟨"고위공직자범죄수사처장후보추천위원회", "제6조제1항", .required, "처장후보자의 추천을 위하여 국회에 고위공직자범죄수사처장후보추천위원회(이하 “추천위원회”라 한다)를 둔다."⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«인사위원회» : Institution .corruptionInvestigation :=
  ⟨"인사위원회", "제9조제1항", .required, "처장과 차장을 제외한 수사처검사의 임용, 전보, 그 밖에 인사에 관한 중요 사항을 심의ㆍ의결하기 위하여 수사처에 인사위원회를 둔다."⟩

/-- 제33조제1항. 설치 선언. -/
def «설치».«수사처검사징계위원회» : Institution .corruptionInvestigation :=
  ⟨"수사처검사징계위원회", "제33조제1항", .required, "수사처검사의 징계 사건을 심의하기 위하여 수사처에 수사처검사징계위원회(이하 “징계위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제1항. 수사처검사의 임명에 필요한 변호사 자격 기간과 인사위원회 추천. -/
abbrev appointment (qualifiedYears : Nat) (recommended appointedByPresident : Prop) : Prop :=
  5 ≤ qualifiedYears ∧ recommended ∧ appointedByPresident

/-- 제8조제2항. 처장과 차장을 포함한 정원 상한 및 제1항 후단의 검사 경력자 비율. -/
abbrev staffing (authorizedPosts formerProsecutors : Nat) : Prop :=
  2 ≤ authorizedPosts ∧ authorizedPosts ≤ 25 ∧ 2 * formerProsecutors ≤ authorizedPosts

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 처장의 자격과 임명 중 ‘15년 이상’. -/
abbrev bound5p1 (years : Nat) : Prop :=
  years ≥ 15

/-- 제5조제4항. 처장의 자격과 임명 중 ‘60일 이내’. -/
abbrev bound5p4 (days : Nat) : Prop :=
  days ≤ 60

/-- 제6조제5항. 고위공직자범죄수사처장후보추천위원회 중 ‘10일 이내’. -/
abbrev bound6p5 (days : Nat) : Prop :=
  days ≤ 10

/-- 제6조제7항. 고위공직자범죄수사처장후보추천위원회 중 ‘3분의 1 이상’. -/
abbrev ratio6p7 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제6조제7항. 고위공직자범죄수사처장후보추천위원회 중 ‘3분의 2 이상’. -/
abbrev ratio6p7n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제7조제1항. 차장 중 ‘10년 이상’. -/
abbrev bound7p1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제8조제1항. 수사처검사 중 ‘5년 이상’. -/
abbrev bound8p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제8조제2항. 수사처검사 중 ‘25명 이내’. -/
abbrev bound8p2 (people : Nat) : Prop :=
  people ≤ 25

/-- 제10조제1항. 수사처수사관 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제1항제3호. 수사처수사관 중 ‘5년 이상’. -/
abbrev bound10p1i3 (years : Nat) : Prop :=
  years ≥ 5

/-- 제10조제2항. 수사처수사관 중 ‘40명 이내’. -/
abbrev bound10p2 (people : Nat) : Prop :=
  people ≤ 40

/-- 제11조제2항. 그 밖의 직원 중 ‘20명 이내’. -/
abbrev bound11p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제13조제1항. 결격사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제16조제1항. 공직임용 제한 등 중 ‘2년 이내’. -/
abbrev bound16p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제23조의3제1항. 수사처검사의 구속기간 중 ‘10일 이내’. -/
abbrev bound23s3p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제23조의3제2항. 수사처검사의 구속기간 중 ‘10일 이내’. -/
abbrev bound23s3p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제29조제2항. 재정신청에 대한 특례 중 ‘30일 이내’. -/
abbrev bound29p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제29조제4항. 재정신청에 대한 특례 중 ‘7일 이내’. -/
abbrev bound29p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제32조. 징계사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem32 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조제1항. 재징계 등의 청구 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조제2항. 재징계 등의 청구 중 ‘3개월 이내’. -/
abbrev bound38p2 (months : Nat) : Prop :=
  months ≤ 3

end KoreanLaw.CorruptionInvestigation
