import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공공재정 부정청구 금지 및 부정이익 환수 등에 관한 법률 -/

namespace KoreanLaw.PublicFundsRecovery

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«공공기관» : LegalTerm .publicFundsRecovery :=
  ⟨"공공기관", "제2조제1호", "\"공공기관\"이란 다음 각 목의 어느 하나에 해당하는 기관ㆍ법인ㆍ단체를 말한다.\n가. 국회, 법원, 헌법재판소, 선거관리위원회, 감사원, 국가인권위원회, 고위공직자범죄수사처, 중앙행정기관(대통령 소속 기관과 국무총리 소속 기관을 포함한다)과 그 소속 기관 및 지방자치단체\n나. 「공직자윤리법」 제3조의2에 따른 공직유관단체\n다. 「공공기관의 운영에 관한 법률」 제4조에 따른 기관\n라. 「초ㆍ중등교육법」, 「고등교육법」, 「유아교육법」 및 그 밖의 다른 법률에 따라 설치된 각급 국립ㆍ공립 학교"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«행정청» : LegalTerm .publicFundsRecovery :=
  ⟨"행정청", "제2조제2호", "\"행정청\"이란 다음 각 목의 자를 말한다.\n가. 행정에 관한 의사를 결정하여 표시하는 국가 또는 지방자치단체의 기관\n나. 그 밖에 법령 또는 자치법규에 따라 행정권한을 가지고 있거나 위탁받은 공공단체 또는 그 기관이나 사인(私人)"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«금품등» : LegalTerm .publicFundsRecovery :=
  ⟨"금품등", "제2조제3호", "\"금품등\"이란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 금전\n나. 채권(債券)\n다. 물품\n라. 상품권, 이용권(利用券), 그 밖에 이에 준하는 증표"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«공공재정» : LegalTerm .publicFundsRecovery :=
  ⟨"공공재정", "제2조제4호", "\"공공재정\"이란 공공기관이 조성ㆍ취득하거나 관리ㆍ처분ㆍ사용하는 금품등을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«공공재정지급금» : LegalTerm .publicFundsRecovery :=
  ⟨"공공재정지급금", "제2조제5호", "\"공공재정지급금\"이란 법령 또는 자치법규에 따라 공공재정에서 제공되는 보조금ㆍ보상금ㆍ출연금이나 그 밖에 상당한 반대급부를 받지 아니하고 제공되는 금품등으로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«부정청구등» : LegalTerm .publicFundsRecovery :=
  ⟨"부정청구등", "제2조제6호", "\"부정청구등\"이란 다음 각 목의 어느 하나에 해당하는 행위로 공공재정에 손해를 입히거나 이익을 얻는 일체의 행위를 말한다.\n가. 거짓이나 그 밖의 부정한 방법으로 공공재정지급금을 청구할 자격이 없는데도 공공재정지급금을 청구하는 행위\n나. 거짓이나 그 밖의 부정한 방법으로 받아야 할 공공재정지급금보다 과다하게 공공재정지급금을 청구하는 행위\n다. 법령ㆍ자치법규나 기준(제1호나목부터 라목까지의 기관ㆍ법인ㆍ단체의 기준ㆍ규정ㆍ사규를 포함한다)에서 정한 절차에 따르지 아니하고 정해진 목적이나 용도와 달리 공공재정지급금을 사용하는 행위\n라. 그 밖에 공공재정지급금이 잘못 지급된 경우"⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«부정이익» : LegalTerm .publicFundsRecovery :=
  ⟨"부정이익", "제2조제7호", "\"부정이익\"이란 부정청구등으로 공공재정에서 얻거나 사용한 금품등(정당한 권리나 자격이 인정되는 금품등에 해당하는 부분은 제외한다)을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«부정수익자» : LegalTerm .publicFundsRecovery :=
  ⟨"부정수익자", "제2조제8호", "\"부정수익자\"란 부정이익을 얻은 자(제1호가목의 기관ㆍ법인 및 같은 호 라목의 각급 국립ㆍ공립 학교는 제외한다)를 말한다."⟩

/-- 제16조제3항. 설치 선언. -/
def «설치».«고액부정청구등행위자명단공표심의위원회» : Institution .publicFundsRecovery :=
  ⟨"고액부정청구등행위자명단공표심의위원회", "제16조제3항", .required, "제1항 및 제2항에 따른 고액부정청구등행위자 명단의 공표 여부를 심의하기 위하여 각 행정청에 고액부정청구등행위자명단공표심의위원회(이하 이 조에서 \"심의위원회\"라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조. 적용 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조제1항. 제재부가금의 부과ㆍ징수 중 ‘5배 이내’. -/
abbrev bound9p1 (multiple : Nat) : Prop :=
  multiple ≤ 5

/-- 제11조제1항. 제재부가금의 적용 배제 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제1항. 이의신청의 특례 중 ‘30일 이내’. -/
abbrev bound15p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제15조제2항. 이의신청의 특례 중 ‘30일 이내’. -/
abbrev bound15p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제15조제2항. 이의신청의 특례 중 ‘30일 이내’. -/
abbrev bound15p2n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제16조제1항. 명단 공표 중 각 호의 결합(모두). -/
abbrev allItems16p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제16조제1항제1호. 명단 공표 중 ‘2회 이상’. -/
abbrev bound16p1i1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제16조제1항제2호. 명단 공표 중 ‘3천만원 이상’(원 단위). -/
abbrev amount16p1i2 (won : Nat) : Prop :=
  won ≥ 30000000

/-- 제17조. 부정청구등의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조. 신고자 등의 보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem18 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조제3항. 신고자등의 비밀보장 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation20p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제22조제3항. 책임의 감면 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation22p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제23조제2항. 신고자 포상 및 보상 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제3항. 신고자 포상 및 보상 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제24조의2. 공소제기 등의 통보 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조의2. 공소제기 등의 통보 중 ‘10일 이내’. -/
abbrev bound24s2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제26조제1항. 이행실태의 점검 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation26p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제28조. 인적사항 공개 등 금지 위반의 죄 중 ‘3년 이하’. -/
abbrev bound28 (years : Nat) : Prop :=
  years ≤ 3

/-- 제28조. 인적사항 공개 등 금지 위반의 죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount28 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제28조의2제1항. 부정청구등의 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem28s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조의2제1항. 부정청구등의 죄 중 ‘3년 이하’. -/
abbrev bound28s2p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제28조의2제1항. 부정청구등의 죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount28s2p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제28조의2제2항. 부정청구등의 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem28s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조의2제2항. 부정청구등의 죄 중 ‘1년 이하’. -/
abbrev bound28s2p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제28조의2제2항. 부정청구등의 죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount28s2p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제29조. 신고 방해 등의 죄 중 ‘1년 이하’. -/
abbrev bound29 (years : Nat) : Prop :=
  years ≤ 1

/-- 제29조. 신고 방해 등의 죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount29 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제30조. 조치 요구에 대한 불이행의 죄 중 ‘1년 이하’. -/
abbrev bound30 (years : Nat) : Prop :=
  years ≤ 1

/-- 제30조. 조치 요구에 대한 불이행의 죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount30 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제31조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제31조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount31p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.PublicFundsRecovery
