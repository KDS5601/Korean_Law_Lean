import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 농수산물 유통 및 가격안정에 관한 법률 -/

namespace KoreanLaw.FarmDistribution

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«농수산물» : LegalTerm .farmDistribution :=
  ⟨"농수산물", "제2조제1호", "“농수산물”이란 농산물ㆍ축산물ㆍ수산물 및 임산물 중 농림축산식품부령 또는 해양수산부령으로 정하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«농수산물도매시장» : LegalTerm .farmDistribution :=
  ⟨"농수산물도매시장", "제2조제2호", "“농수산물도매시장”이란 특별시ㆍ광역시ㆍ특별자치시ㆍ특별자치도 또는 시가 양곡류ㆍ청과류ㆍ화훼류ㆍ조수육류(鳥獸肉類)ㆍ어류ㆍ조개류ㆍ갑각류ㆍ해조류 및 임산물 등 대통령령으로 정하는 품목의 전부 또는 일부를 도매하게 하기 위하여 제17조에 따라 관할구역에 개설하는 시장을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«중앙도매시장» : LegalTerm .farmDistribution :=
  ⟨"중앙도매시장", "제2조제3호", "“중앙도매시장”이란 특별시ㆍ광역시ㆍ특별자치시 또는 특별자치도가 개설한 농수산물도매시장 중 해당 관할구역 및 그 인접지역에서 도매의 중심이 되는 농수산물도매시장으로서 농림축산식품부령 또는 해양수산부령으로 정하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«지방도매시장» : LegalTerm .farmDistribution :=
  ⟨"지방도매시장", "제2조제4호", "“지방도매시장”이란 중앙도매시장 외의 농수산물도매시장을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«농수산물공판장» : LegalTerm .farmDistribution :=
  ⟨"농수산물공판장", "제2조제5호", "“농수산물공판장”이란 지역농업협동조합, 지역축산업협동조합, 품목별ㆍ업종별협동조합, 조합공동사업법인, 품목조합연합회, 산림조합 및 수산업협동조합과 그 중앙회(농협경제지주회사를 포함한다. 이하 “농림수협등”이라 한다), 그 밖에 대통령령으로 정하는 생산자 관련 단체와 공익상 필요하다고 인정되는 법인으로서 대통령령으로 정하는 법인(이하 “공익법인”이라 한다)이 농수산물을 도매하기 위하여 제43조에 따라 특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사 또는 특별자치도지사(이하 “시ㆍ도지사”라 한다)의 승인을 받아 개설ㆍ운영하는 사업장을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«민영농수산물도매시장» : LegalTerm .farmDistribution :=
  ⟨"민영농수산물도매시장", "제2조제6호", "“민영농수산물도매시장”이란 국가, 지방자치단체 및 제5호에 따른 농수산물공판장을 개설할 수 있는 자 외의 자(이하 “민간인등”이라 한다)가 농수산물을 도매하기 위하여 제47조에 따라 시ㆍ도지사의 허가를 받아 특별시ㆍ광역시ㆍ특별자치시ㆍ특별자치도 또는 시 지역에 개설하는 시장을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«도매시장법인» : LegalTerm .farmDistribution :=
  ⟨"도매시장법인", "제2조제7호", "“도매시장법인”이란 제23조에 따라 농수산물도매시장의 개설자로부터 지정을 받고 농수산물을 위탁받아 상장(上場)하여 도매하거나 이를 매수(買受)하여 도매하는 법인(제24조에 따라 도매시장법인의 지정을 받은 것으로 보는 공공출자법인을 포함한다)을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«시장도매인» : LegalTerm .farmDistribution :=
  ⟨"시장도매인", "제2조제8호", "“시장도매인”이란 제36조 또는 제48조에 따라 농수산물도매시장 또는 민영농수산물도매시장의 개설자로부터 지정을 받고 농수산물을 매수 또는 위탁받아 도매하거나 매매를 중개하는 영업을 하는 법인을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«중도매인» : LegalTerm .farmDistribution :=
  ⟨"중도매인", "제2조제9호", "“중도매인”(仲都賣人)이란 제25조, 제44조, 제46조 또는 제48조에 따라 농수산물도매시장ㆍ농수산물공판장 또는 민영농수산물도매시장의 개설자의 허가 또는 지정을 받아 다음 각 목의 영업을 하는 자를 말한다.\n가. 농수산물도매시장ㆍ농수산물공판장 또는 민영농수산물도매시장에 상장된 농수산물을 매수하여 도매하거나 매매를 중개하는 영업\n나. 농수산물도매시장ㆍ농수산물공판장 또는 민영농수산물도매시장의 개설자로부터 허가를 받은 비상장(非上場) 농수산물을 매수 또는 위탁받아 도매하거나 매매를 중개하는 영업"⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«매매참가인» : LegalTerm .farmDistribution :=
  ⟨"매매참가인", "제2조제10호", "“매매참가인”이란 제25조의3에 따라 농수산물도매시장ㆍ농수산물공판장 또는 민영농수산물도매시장의 개설자에게 신고를 하고, 농수산물도매시장ㆍ농수산물공판장 또는 민영농수산물도매시장에 상장된 농수산물을 직접 매수하는 자로서 중도매인이 아닌 가공업자ㆍ소매업자ㆍ수출업자 및 소비자단체 등 농수산물의 수요자를 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«산지유통인» : LegalTerm .farmDistribution :=
  ⟨"산지유통인", "제2조제11호", "“산지유통인”(産地流通人)이란 제29조, 제44조, 제46조 또는 제48조에 따라 농수산물도매시장ㆍ농수산물공판장 또는 민영농수산물도매시장의 개설자에게 등록하고, 농수산물을 수집하여 농수산물도매시장ㆍ농수산물공판장 또는 민영농수산물도매시장에 출하(出荷)하는 영업을 하는 자(법인을 포함한다. 이하 같다)를 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«농수산물종합유통센터» : LegalTerm .farmDistribution :=
  ⟨"농수산물종합유통센터", "제2조제12호", "“농수산물종합유통센터”란 제69조에 따라 국가 또는 지방자치단체가 설치하거나 국가 또는 지방자치단체의 지원을 받아 설치된 것으로서 농수산물의 출하 경로를 다원화하고 물류비용을 절감하기 위하여 농수산물의 수집ㆍ포장ㆍ가공ㆍ보관ㆍ수송ㆍ판매 및 그 정보처리 등 농수산물의 물류활동에 필요한 시설과 이와 관련된 업무시설을 갖춘 사업장을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«경매사» : LegalTerm .farmDistribution :=
  ⟨"경매사", "제2조제13호", "“경매사”(競賣士)란 제27조, 제44조, 제46조 또는 제48조에 따라 도매시장법인의 임명을 받거나 농수산물공판장ㆍ민영농수산물도매시장 개설자의 임명을 받아, 상장된 농수산물의 가격 평가 및 경락자 결정 등의 업무를 수행하는 자를 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«농수산물 전자거래» : LegalTerm .farmDistribution :=
  ⟨"농수산물 전자거래", "제2조제14호", "“농수산물 전자거래”란 농수산물의 유통단계를 단축하고 유통비용을 절감하기 위하여 「전자문서 및 전자거래 기본법」 제2조제5호에 따른 전자거래의 방식으로 농수산물을 거래하는 것을 말한다."⟩

/-- 제4조의2제1항. 설치 선언. -/
def «설치».«주산지협의체» : Institution .farmDistribution :=
  ⟨"주산지협의체", "제4조의2제1항", .optional, "제4조제1항에 따라 지정된 주산지의 시ㆍ도지사는 주산지의 지정목적 달성 및 주요 농수산물 경영체 육성을 위하여 생산자 등으로 구성된 주산지협의체(이하 “협의체”라 한다)를 설치할 수 있다."⟩

/-- 제4조의2제2항. 설치 선언. -/
def «설치».«중앙주산지협의회» : Institution .farmDistribution :=
  ⟨"중앙주산지협의회", "제4조의2제2항", .optional, "협의체는 주산지 간 정보 교환 및 농수산물 수급조절 과정에의 참여 등을 위하여 공동으로 품목별 중앙주산지협의회(이하 “중앙협의회”라 한다)를 구성ㆍ운영할 수 있다."⟩

/-- 제5조의3제1항. 설치 선언. -/
def «설치».«농산물 수급관리센터» : Institution .farmDistribution :=
  ⟨"농산물 수급관리센터", "제5조의3제1항", .optional, "농림축산식품부장관은 제5조제3항에 따른 시ㆍ도 농산물수급관리계획의 수립과 안정 생산ㆍ공급지원사업의 효율적 추진을 지원하기 위하여 시ㆍ도별로 농산물 수급관리센터를 설치ㆍ운영할 수 있다."⟩

/-- 제5조의7제1항. 설치 선언. -/
def «설치».«농산물수급조절위원회» : Institution .farmDistribution :=
  ⟨"농산물수급조절위원회", "제5조의7제1항", .required, "농산물의 수급조절 등에 관한 사항을 심의하기 위하여 농림축산식품부에 농산물수급조절위원회를 둔다."⟩

/-- 제5조의8제1항. 설치 선언. -/
def «설치».«수산물수급조절위원회» : Institution .farmDistribution :=
  ⟨"수산물수급조절위원회", "제5조의8제1항", .required, "수산물의 수급조절 등에 관한 사항을 심의하기 위하여 해양수산부에 수산물수급조절위원회를 둔다."⟩

/-- 제15조의2제1항. 설치 선언. -/
def «설치».«농산물무역정책심의회» : Institution .farmDistribution :=
  ⟨"농산물무역정책심의회", "제15조의2제1항", .required, "농산물에 관한 무역정책을 합리적으로 조정하고 다음 각 호의 사항을 심의하기 위하여 농림축산식품부에 농산물무역정책심의회를 둔다.\n1. 농산물 수출입정책의 기본방향\n2. 농산물 관세제도의 기본방향\n3. 세계무역기구 농산물 이행계획서에 제시된 시장접근물량의 관리방향\n4. 수입제한 농산물의 연도별 수입계획\n5. 제15조제5항에 따른 양허세율로 수입하는 농산물의 수입물량 증량 및 수입농산물에 대한 할당관세 적용에 관한 사항\n6. 그 밖에 위원장이 필요하다고 인정하는 사항"⟩

/-- 제16조의4제1항. 설치 선언. -/
def «설치».«농산물가격안정심의위원회» : Institution .farmDistribution :=
  ⟨"농산물가격안정심의위원회", "제16조의4제1항", .required, "농산물가격안정제도를 시행하기 위한 다음 각 호의 사항을 심의하기 위하여 농림축산식품부에 농산물가격안정심의위원회를 둔다.\n1. 농산물가격안정제도의 대상 품목\n2. 제16조의2에 따른 차액의 지급비율\n3. 그 밖에 위원장이 심의가 필요하다고 인정하는 사항"⟩

/-- 제70조의3제1항. 설치 선언. -/
def «설치».«농수산물 전자거래 분쟁조정위원회» : Institution .farmDistribution :=
  ⟨"농수산물 전자거래 분쟁조정위원회", "제70조의3제1항", .required, "제70조의2제1항에 따른 농수산물 전자거래에 관한 분쟁을 조정하기 위하여 한국농수산식품유통공사와 같은 항 각 호 외의 부분에 따른 기관에 농수산물 전자거래 분쟁조정위원회(이하 이 조에서 “분쟁조정위원회”라 한다)를 둔다."⟩

/-- 제78조제1항. 설치 선언. -/
def «설치».«시장관리운영위원회» : Institution .farmDistribution :=
  ⟨"시장관리운영위원회", "제78조제1항", .required, "도매시장의 효율적인 운영ㆍ관리를 위하여 도매시장 개설자 소속으로 시장관리운영위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제78조의2제1항. 설치 선언. -/
def «설치».«도매시장거래 분쟁조정위원회» : Institution .farmDistribution :=
  ⟨"도매시장거래 분쟁조정위원회", "제78조의2제1항", .required, "도매시장 내 농수산물의 거래 당사자 간의 분쟁에 관한 사항을 조정하기 위하여 도매시장 개설자 소속으로 도매시장거래 분쟁조정위원회(이하 “조정위원회”라 한다)를 두어야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제16조의4제2항. 농산물가격안정심의위원회. 위원장 포함 구성 인원에 한정한다. -/
abbrev board (members chairs : Nat) : Prop :=
  chairs = 1 ∧ chairs ≤ members ∧ members ≤ 15

/-- 제28조제2항. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
경매사. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 농수산물수급계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual5p1 (years : Nat) : Prop :=
  years = 1

/-- 제5조제2항. 농수산물수급계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제5조제5항. 농수산물수급계획의 수립 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제5조의4제1항. 농림업관측 중 ‘매년’의 주기. -/
abbrev annual5s4p1 (years : Nat) : Prop :=
  years = 1

/-- 제5조의4제2항. 농림업관측 중 ‘매년’의 주기. -/
abbrev annual5s4p2 (years : Nat) : Prop :=
  years = 1

/-- 제5조의7제3항. 농산물수급조절위원회의 설치 중 ‘21명 이내’. -/
abbrev bound5s7p3 (people : Nat) : Prop :=
  people ≤ 21

/-- 제5조의7제4항. 농산물수급조절위원회의 설치 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s7p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제5조의7제4항. 농산물수급조절위원회의 설치 중 ‘3분의 1 이상’. -/
abbrev ratio5s7p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제5조의8제3항. 수산물수급조절위원회의 설치 중 ‘21명 이내’. -/
abbrev bound5s8p3 (people : Nat) : Prop :=
  people ≤ 21

/-- 제5조의8제4항. 수산물수급조절위원회의 설치 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s8p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제5조의8제4항. 수산물수급조절위원회의 설치 중 ‘3분의 1 이상’. -/
abbrev ratio5s8p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제6조제3항. 계약거래 중 ‘매년’의 주기. -/
abbrev annual6p3 (years : Nat) : Prop :=
  years = 1

/-- 제10조제4항. 유통협약 및 유통조절명령 중 ‘3분의 2 이상’. -/
abbrev ratio10p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제13조의2제1항. 비축사업의 관리 중 ‘매년’의 주기. -/
abbrev annual13s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제15조의2제2항. 농산물무역정책심의회 중 ‘15명 이내’. -/
abbrev bound15s2p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제15조의2제3항. 농산물무역정책심의회 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조의2제3항. 농산물무역정책심의회 중 ‘3분의 1 이상’. -/
abbrev ratio15s2p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제16조의4제2항. 농산물가격안정심의위원회 중 ‘15명 이내’. -/
abbrev bound16s4p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제16조의4제3항. 농산물가격안정심의위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s4p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조의4제3항. 농산물가격안정심의위원회 중 ‘5명 이상’. -/
abbrev bound16s4p3 (people : Nat) : Prop :=
  people ≥ 5

/-- 제23조제1항. 도매시장법인의 지정 및 재지정 중 ‘5년 이상 10년 이하’. -/
abbrev bound23p1 (years : Nat) : Prop :=
  years ≥ 5 ∧ years ≤ 10

/-- 제23조제3항제1호. 도매시장법인의 지정 및 재지정 중 ‘2년 이상’. -/
abbrev bound23p3i1 (years : Nat) : Prop :=
  years ≥ 2

/-- 제23조제3항제1호. 도매시장법인의 지정 및 재지정 중 ‘2명 이상’. -/
abbrev bound23p3i1n2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제23조제4항. 도매시장법인의 지정 및 재지정 중 ‘3개월 이내’. -/
abbrev bound23p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제23조제7항. 도매시장법인의 지정 및 재지정 중 ‘3년 이상 5년 이하’. -/
abbrev bound23p7 (years : Nat) : Prop :=
  years ≥ 3 ∧ years ≤ 5

/-- 제23조의2제2항. 도매시장법인의 인수ㆍ합병 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제2항. 공공출자법인 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제25조제2항. 중도매업의 허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조제3항. 중도매업의 허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제25조제6항. 중도매업의 허가 중 ‘5년 이상 10년 이하’. -/
abbrev bound25p6 (years : Nat) : Prop :=
  years ≥ 5 ∧ years ≤ 10

/-- 제25조제6항. 중도매업의 허가 중 ‘3년 이상 10년 이하’. -/
abbrev bound25p6n2 (years : Nat) : Prop :=
  years ≥ 3 ∧ years ≤ 10

/-- 제27조제2항. 경매사의 임면 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제35조제2항. 도매시장법인의 영업제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조제5항. 도매시장법인의 영업제한 중 ‘1년 이내’. -/
abbrev bound35p5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제36조제1항. 시장도매인의 지정 중 ‘5년 이상 10년 이하’. -/
abbrev bound36p1 (years : Nat) : Prop :=
  years ≥ 5 ∧ years ≤ 10

/-- 제38조. 수탁의 거부금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem38 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제38조의2제2항. 출하 농수산물의 안전성 검사 중 ‘1년 이내’. -/
abbrev bound38s2p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제42조제3항. 수수료 등의 징수제한 중 ‘90일 이내’. -/
abbrev bound42p3 (days : Nat) : Prop :=
  days ≤ 90

/-- 제43조제4항. 공판장의 개설 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제47조제4항. 민영도매시장의 개설 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제47조제5항. 민영도매시장의 개설 중 ‘30일 이내’. -/
abbrev bound47p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제53조제2항. 포전매매의 계약 중 ‘10일 이내’. -/
abbrev bound53p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제59조. 기금의 손비처리 중 각 호의 결합(어느 하나). -/
abbrev anyItem59 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제60조제2항. 기금의 운용계획 중 각 호의 결합(모두). -/
abbrev allItems60p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제60조제3항. 기금의 운용계획 중 ‘1년 이내’. -/
abbrev bound60p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제60조제3항. 기금의 운용계획 중 ‘1년 이내’. -/
abbrev bound60p3n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제70조의3제2항. 농수산물 전자거래 분쟁조정위원회의 설치 중 ‘9명 이내’. -/
abbrev bound70s3p2 (people : Nat) : Prop :=
  people ≤ 9

/-- 제75조제2항. 교육훈련 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem75p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제78조의2제3항. 도매시장거래 분쟁조정위원회의 설치 등 중 ‘3분의 1 이상’. -/
abbrev ratio78s2p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제78조의2제5항. 도매시장거래 분쟁조정위원회의 설치 등 중 ‘매년’의 주기. -/
abbrev annual78s2p5 (years : Nat) : Prop :=
  years = 1

/-- 제82조제1항. 허가 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem82p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제82조제2항. 허가 취소 등 중 ‘6개월 이내’. -/
abbrev bound82p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제82조제4항. 허가 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem82p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제82조제4항. 허가 취소 등 중 ‘6개월 이내’. -/
abbrev bound82p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제82조제5항. 허가 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem82p5 (item1 item2 item2s2 item3 item4 item5 item6 item6s2 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제82조제5항. 허가 취소 등 중 ‘6개월 이내’. -/
abbrev bound82p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제83조제1항. 과징금 중 ‘1억원 이하’(원 단위). -/
abbrev amount83p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제83조제1항. 과징금 중 ‘1천만원 이하’(원 단위). -/
abbrev amount83p1n2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제83조제4항. 과징금 중 ‘15일 이내’. -/
abbrev bound83p4 (days : Nat) : Prop :=
  days ≤ 15

/-- 제83조제4항. 과징금 중 ‘10일 이상 15일 이내’. -/
abbrev bound83p4n2 (days : Nat) : Prop :=
  days ≥ 10 ∧ days ≤ 15

/-- 제84조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem84 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제86조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem86 (item1 item1s2 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제86조. 벌칙 중 ‘2년 이하’. -/
abbrev bound86 (years : Nat) : Prop :=
  years ≤ 2

/-- 제86조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount86 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제88조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem88 (item2 item3 item3s2 item4 item5 item6 item7 item7s2 item8 item9 item9s2 item10 item11 : Prop) : Prop :=
  item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8 ∨ item9 ∨ item9s2 ∨ item10 ∨ item11

/-- 제88조. 벌칙 중 ‘1년 이하’. -/
abbrev bound88 (years : Nat) : Prop :=
  years ≤ 1

/-- 제88조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount88 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제89조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare89 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제90조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem90p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제90조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount90p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제90조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem90p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제90조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount90p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제90조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem90p3 (item1 item2 item3 item4 item4s2 item5 item5s2 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7

/-- 제90조제3항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount90p3 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.FarmDistribution
