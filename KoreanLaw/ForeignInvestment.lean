import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 외국인투자 촉진법 -/

namespace KoreanLaw.ForeignInvestment

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«외국인» : LegalTerm .foreignInvestment :=
  ⟨"외국인", "제2조제1항제1호", "“외국인”이란 외국의 국적을 가지고 있는 개인, 외국의 법률에 따라 설립된 법인(이하 “외국법인”이라 한다) 및 대통령령으로 정하는 국제경제협력기구를 말한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«대한민국국민» : LegalTerm .foreignInvestment :=
  ⟨"대한민국국민", "제2조제1항제2호", "“대한민국국민”이란 대한민국의 국적을 가지고 있는 개인을 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«대한민국 법인 또는 기업» : LegalTerm .foreignInvestment :=
  ⟨"대한민국 법인 또는 기업", "제2조제1항제3호", "“대한민국 법인 또는 기업”이란 대한민국의 법률에 따라 설립된 법인 또는 사업자로 등록된 국내기업을 말한다."⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«외국인투자» : LegalTerm .foreignInvestment :=
  ⟨"외국인투자", "제2조제1항제4호", "“외국인투자”란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 외국인이 이 법에 따라 대한민국 법인 또는 기업(설립 중인 법인을 포함한다. 이하 이 조에서 같다)의 경영활동에 참여하는 등 그 법인 또는 기업과 지속적인 경제관계를 수립할 목적으로 대통령령으로 정하는 바에 따라 그 법인이나 기업의 주식 또는 지분(이하 “주식등”이라 한다)을 다음 어느 하나의 방법으로 소유하는 것\n1) 대한민국 법인 또는 기업이 새로 발행하는 주식등을 취득하는 것\n2) 대한민국 법인 또는 기업이 이미 발행한 주식 또는 지분(이하 “기존주식등”이라 한다)을 취득하는 것\n나. 다음의 어느 하나에 해당하는 자가 해당 외국인투자기업에 대부하는 5년 이상의 차관(최초의 대부계약 시에 정해진 대부기간을 기준으로 한다)\n1) 외국인투자기업의 해외 모기업(母企業)\n2) 1)의 기업과 대통령령으로 정하는 자본출자관계가 있는 기업\n3) 외국투자가\n4) 3)의 투자가와 대통령령으로 정하는 자본출자관계가 있는 기업\n다. 외국인이 이 법에 따라 과학기술 분야의 대한민국 법인 또는 기업으로서 연구인력ㆍ시설 등에 관하여 대통령령으로 정하는 기준에 해당하는 비영리법인과 지속적인 협력관계를 수립할 목적으로 그 법인에 출연(出捐)하는 것\n라. 외국인투자기업이 미처분이익잉여금을 그 기업의 공장시설 신설 또는 증설 등 대통령령으로 정하는 용도에 사용하는 것(이 경우 외국인투자기업은 이 법의 외국인으로 보며 외국인투자금액은 사용하는 금액에 제5조제3항에 따른 외국인투자비율을 곱한 금액으로 한다)\n마. 그 밖에 외국인의 비영리법인에 대한 출연으로서 비영리법인의 사업내용 등에 관하여 대통령령으로 정하는 기준에 따라 제27조에 따른 외국인투자위원회(이하 “외국인투자위원회”라 한다)가 외국인투자로 인정하는 것"⟩

/-- 제2조제1항제5호. 정의 선언. -/
def «정의».«외국투자가» : LegalTerm .foreignInvestment :=
  ⟨"외국투자가", "제2조제1항제5호", "“외국투자가”란 이 법에 따라 주식등을 소유하고 있거나 출연을 한 외국인을 말한다."⟩

/-- 제2조제1항제6호. 정의 선언. -/
def «정의».«외국인투자기업이나 출연을 한 비영리법인» : LegalTerm .foreignInvestment :=
  ⟨"외국인투자기업이나 출연을 한 비영리법인", "제2조제1항제6호", "“외국인투자기업이나 출연을 한 비영리법인”이란 외국투자가가 출자한 기업이나 출연을 한 비영리법인을 말한다."⟩

/-- 제2조제1항제7호. 정의 선언. -/
def «정의».«외국인투자환경 개선시설 운영자» : LegalTerm .foreignInvestment :=
  ⟨"외국인투자환경 개선시설 운영자", "제2조제1항제7호", "“외국인투자환경 개선시설 운영자”란 외국인을 위한 학교 및 의료기관 등 외국인투자환경을 개선하기 위한 시설로서 대통령령으로 정하는 시설을 운영하는 자를 말한다."⟩

/-- 제2조제1항제8호. 정의 선언. -/
def «정의».«출자목적물» : LegalTerm .foreignInvestment :=
  ⟨"출자목적물", "제2조제1항제8호", "“출자목적물(出資目的物)”이란 이 법에 따라 외국투자가가 주식등을 소유하기 위하여 출자하는 것으로서 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 「외국환거래법」에 따른 대외지급수단 또는 이의 교환으로 생기는 내국지급수단\n나. 자본재\n다. 이 법에 따라 취득한 주식등으로부터 생긴 과실(果實)\n라. 산업재산권, 대통령령으로 정하는 지식재산권, 그 밖에 이에 준하는 기술과 이의 사용에 관한 권리\n마. 외국인이 국내에 있는 지점 또는 사무소를 폐쇄하여 다른 내국법인으로 전환하거나 외국인이 주식등을 소유하고 있는 내국법인이 해산하는 경우 해당 지점ㆍ사무소 또는 법인의 청산에 따라 해당 외국인에게 분배되는 남은 재산\n바. 제4호나목에 따른 차관이나 그 밖에 해외로부터의 차입금 상환액\n사. 대통령령으로 정하는 주식\n아. 국내에 있는 부동산\n자. 그 밖에 대통령령으로 정하는 내국지급수단"⟩

/-- 제2조제1항제9호. 정의 선언. -/
def «정의».«자본재» : LegalTerm .foreignInvestment :=
  ⟨"자본재", "제2조제1항제9호", "“자본재”란 산업시설(선박, 차량, 항공기 등을 포함한다)로서의 기계, 기자재, 시설품, 기구, 부분품, 부속품 및 농업ㆍ임업ㆍ수산업의 발전에 필요한 가축, 종자, 수목(樹木), 어패류, 그 밖에 주무부장관(해당 사업을 관장하는 중앙행정기관의 장을 말한다. 이하 같다)이 해당 시설의 첫 시험운전(시험사업을 포함한다)에 필요하다고 인정하는 원료ㆍ예비품 및 이의 도입에 따르는 운임ㆍ보험료와 시설을 하거나 조언을 하는 기술 또는 용역을 말한다."⟩

/-- 제2조제1항제9호의2. 정의 선언. -/
def «정의».«비수도권 국내복귀기업» : LegalTerm .foreignInvestment :=
  ⟨"비수도권 국내복귀기업", "제2조제1항제9호의2", "“비수도권 국내복귀기업”이란 「해외진출기업의 국내복귀 지원에 관한 법률」 제7조에 따라 선정된 지원대상 국내복귀기업 중 「수도권정비계획법」 제2조제1호에 따른 수도권 외의 지역에 사업장을 신설ㆍ증설하는 기업을 말한다."⟩

/-- 제15조제1항. 설치 선언. -/
def «설치».«외국인투자지원센터» : Institution .foreignInvestment :=
  ⟨"외국인투자지원센터", "제15조제1항", .required, "외국인투자와 관련된 상담ㆍ안내ㆍ홍보ㆍ조사ㆍ연구와 민원사무의 처리 및 대행, 창업보육, 그 밖에 외국투자가 및 외국인투자기업에 대한 지원업무를 종합적으로 수행하기 위하여 대한무역투자진흥공사에 외국인투자지원센터(이하 “투자지원센터”라 한다)를 둔다."⟩

/-- 제27조제1항. 설치 선언. -/
def «설치».«외국인투자위원회» : Institution .foreignInvestment :=
  ⟨"외국인투자위원회", "제27조제1항", .required, "다음 각 호의 사항을 심의하기 위하여 산업통상부에 외국인투자위원회를 둔다.\n1. 외국인투자에 관한 기본정책과 제도에 관한 중요 사항\n2. 외국인투자환경의 개선에 관한 소관 부처별 대책의 종합 및 조정에 관한 사항\n3. 외국인투자기업에 대한 조세감면의 기준에 관한 사항\n4. 외국인투자와 관련하여 중앙행정기관과 특별시ㆍ광역시ㆍ특별자치시ㆍ도 또는 특별자치도와의 협조 및 의견조정에 관한 사항\n5. 촉진시책에 관한 사항\n6. 제2조제1항제4호마목의 비영리법인에 대한 출연에 관한 사항\n7. 제14조의 지방자치단체에 대한 지원에 관한 사항\n8. 제14조의2의 현금지원에 관한 사항\n9. 제14조의3제2항의 외국인투자유치에 대한 포상금 지급에 관한 사항\n10. 제18조 및 제19조의 외국인투자지역의 지정 및 지원에 관한 사항\n11. 제30조제7항의 승인에 관한 사항\n12. 그 밖에 외국인투자유치에 관한 중요 사항"⟩

/-- 제27조제3항. 설치 선언. -/
def «설치».«외국인투자실무위원회» : Institution .foreignInvestment :=
  ⟨"외국인투자실무위원회", "제27조제3항", .required, "외국인투자위원회에서 심의할 안건을 검토ㆍ조정하고 대통령령으로 정하는 바에 따라 외국인투자위원회가 위임한 안건을 심의하기 위하여 외국인투자실무위원회(이하 “실무위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제28조제3항. 제2항 조사계획의 피조사자 사전 통지와 긴급·목적 달성 불가 예외. -/
abbrev investigation (urgent purposeCompromised planNotified : Prop) (daysBefore : Nat) : Prop :=
  ¬urgent ∧ ¬purposeCompromised → planNotified ∧ daysBefore ≥ 7

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제4항. 외국인투자의 자유화 등 중 ‘매년’의 주기. -/
abbrev annual4p4 (years : Nat) : Prop :=
  years = 1

/-- 제4조의2제1항. 외국인투자 촉진시책의 수립 등 중 ‘매년’의 주기. -/
abbrev annual4s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제4조의2제2항. 외국인투자 촉진시책의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems4s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제4조의2제3항. 외국인투자 촉진시책의 수립 등 중 ‘매년’의 주기. -/
abbrev annual4s2p3 (years : Nat) : Prop :=
  years = 1

/-- 제4조의2제6항. 외국인투자 촉진시책의 수립 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4s2p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제4조의3제1항. 외국인투자기업 고용 실태조사 중 ‘3년마다’. -/
abbrev cycle4s3p1 (years : Nat) : Prop :=
  years = 3

/-- 제4조의3제3항. 외국인투자기업 고용 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4s3p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제5조제2항. 외국인투자 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제5조제2항. 외국인투자 신고 중 ‘60일 이내’. -/
abbrev bound5p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제13조제1항. 국유ㆍ공유재산의 임대 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제13조의2제1항. 국유ㆍ공유재산의 임대료 감면 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조의4제1항. 국유ㆍ공유재산의 매각 해제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s4p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제14조제3항. 지방자치단체의 외국인투자유치활동에 대한 지원 중 ‘매년’의 주기. -/
abbrev annual14p3 (years : Nat) : Prop :=
  years = 1

/-- 제14조의2제1항. 외국인투자에 대한 현금지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s2p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제14조의2제1항제5호. 외국인투자에 대한 현금지원 중 ‘3년 이상’. -/
abbrev bound14s2p1i5 (years : Nat) : Prop :=
  years ≥ 3

/-- 제14조의2제1항제5호. 외국인투자에 대한 현금지원 중 ‘5명 이상’. -/
abbrev bound14s2p1i5n2 (people : Nat) : Prop :=
  people ≥ 5

/-- 제15조의2제3항. 외국인투자옴부즈만 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조제11항. 외국투자가 등의 민원사무처리에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p11 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조제1항. 외국인투자의 사후 관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제3항. 외국인투자의 사후 관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조제4항. 외국인투자의 사후 관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제5항. 외국인투자의 사후 관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제5항. 보고ㆍ조사 및 시정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제6항. 보고ㆍ조사 및 시정 등 중 ‘6개월 이내’. -/
abbrev bound28p6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제30조제6항. 다른 법률 및 국제조약과의 관계 중 각 호의 결합(모두). -/
abbrev allItems30p6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제30조제6항제2호. 다른 법률 및 국제조약과의 관계 중 ‘100분의 50 이상’. -/
abbrev ratio30p6i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제30조제6항제3호. 다른 법률 및 국제조약과의 관계 중 ‘100분의 30 이상’. -/
abbrev ratio30p6i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 30 * base

/-- 제32조. 벌칙 중 ‘1년 이상’. -/
abbrev bound32 (years : Nat) : Prop :=
  years ≥ 1

/-- 제32조. 벌칙 중 ‘2배 이상 10배 이하’. -/
abbrev bound32n2 (multiple : Nat) : Prop :=
  multiple ≥ 2 ∧ multiple ≤ 10

/-- 제33조. 벌칙 중 ‘5년 이하’. -/
abbrev bound33 (years : Nat) : Prop :=
  years ≤ 5

/-- 제33조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount33 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제34조. 벌칙 중 ‘3년 이하’. -/
abbrev bound34 (years : Nat) : Prop :=
  years ≤ 3

/-- 제34조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount34 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제35조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem35 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조. 벌칙 중 ‘1년 이하’. -/
abbrev bound35 (years : Nat) : Prop :=
  years ≤ 1

/-- 제35조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount35 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제36조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare36 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제37조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제37조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount37p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.ForeignInvestment
