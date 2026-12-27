import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 중소기업진흥에 관한 법률 -/

namespace KoreanLaw.SmallBusinessPromotion

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«중소기업자» : LegalTerm .smallBusinessPromotion :=
  ⟨"중소기업자", "제2조제1호", "“중소기업자”란 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 「중소기업기본법」 제2조에 따른 중소기업자\n나. 「중소기업협동조합법」 제3조에 따른 중소기업협동조합\n다. 「산업기술연구조합 육성법」에 따른 산업기술연구조합 중 대통령령으로 정하는 것\n라. 그 밖에 대통령령으로 정하는 중소기업 진흥을 위한 단체"⟩

/-- 제2조제1호의2. 정의 선언. -/
def «정의».«소기업» : LegalTerm .smallBusinessPromotion :=
  ⟨"소기업", "제2조제1호의2", "“소기업”이란 「중소기업기본법」 제2조제2항에 따른 소기업을 말한다."⟩

/-- 제2조제1호의4. 정의 선언. -/
def «정의».«벤처기업» : LegalTerm .smallBusinessPromotion :=
  ⟨"벤처기업", "제2조제1호의4", "“벤처기업”이란 「벤처기업육성에 관한 특별법」 제2조제1항에 따른 벤처기업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«중소기업의 자동화» : LegalTerm .smallBusinessPromotion :=
  ⟨"중소기업의 자동화", "제2조제2호", "“중소기업의 자동화”란 중소기업자가 생산성과 품질의 향상을 위하여 각종 자동화설비를 통하여 생산공정을 합리적으로 개선하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«중소기업의 정보화» : LegalTerm .smallBusinessPromotion :=
  ⟨"중소기업의 정보화", "제2조제3호", "“중소기업의 정보화”란 중소기업자가 컴퓨터 또는 각종 제어장치를 이용하여 경영관리와 유통관리를 전산화하는 등 중소기업의 전산망을 구축하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«기술개발» : LegalTerm .smallBusinessPromotion :=
  ⟨"기술개발", "제2조제4호", "“기술개발”이란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 중소기업자가 생산ㆍ판매 또는 서비스를 제공하는 기술에 관한 연구개발을 하는 것\n나. 가목에 따른 연구개발의 성과를 이용하는 것"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«사업전환» : LegalTerm .smallBusinessPromotion :=
  ⟨"사업전환", "제2조제5호", "“사업전환”이란 「중소기업 사업전환 촉진에 관한 특별법」 제2조제2호에 따른 사업전환을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«협동화» : LegalTerm .smallBusinessPromotion :=
  ⟨"협동화", "제2조제6호", "“협동화”란 여러 중소기업자가 공동으로 행하는 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 공장 등 사업장을 집단화하는 것\n나. 생산설비, 연구개발설비, 환경오염방지시설 등을 공동으로 설치ㆍ운영하는 것\n다. 제품 및 상표의 개발과 원자재 구입 및 판매 등 경영활동을 공동으로 수행하는 것"⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«물류현대화» : LegalTerm .smallBusinessPromotion :=
  ⟨"물류현대화", "제2조제7호", "“물류현대화”란 중소기업자가 생산하는 제품의 원활한 유통을 도모하고 물류비용을 절감하기 위하여 유통시설을 설치하거나 개선하는 것을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«협업» : LegalTerm .smallBusinessPromotion :=
  ⟨"협업", "제2조제9호", "“협업”이란 중소기업자(제1호가목에 따른 중소기업자만 해당한다. 이하 이 호에서 같다)가 다음 각 목의 어느 하나에 해당하는 자와 제품 개발, 원자재 구매, 생산, 판매 등에서 각각의 전문적인 역할을 분담하여 상호보완적으로 제품을 개발ㆍ생산ㆍ판매하거나 서비스를 제공하는 것을 말한다.\n가. 다른 중소기업자\n나. 「중견기업 성장촉진 및 경쟁력 강화에 관한 특별법」 제2조제1호에 따른 중견기업\n다. 그 밖에 중소벤처기업부장관이 협업의 활성화를 위하여 필요하다고 인정하는 자"⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«가업승계» : LegalTerm .smallBusinessPromotion :=
  ⟨"가업승계", "제2조제10호", "“가업승계” 란 중소기업이 동일성을 유지하면서 상속이나 증여를 통하여 그 기업의 소유권 또는 경영권을 친족에게 이전하는 것을 말한다. 이 경우 업종, 고용, 가업승계 후 기업유지기간 등 동일성 유지의 기준은 대통령령으로 정한다."⟩

/-- 제2조제10호의2. 정의 선언. -/
def «정의».«명문장수기업» : LegalTerm .smallBusinessPromotion :=
  ⟨"명문장수기업", "제2조제10호의2", "“명문장수기업”이란 장기간 건실한 기업 운영으로 사회에 기여한 바가 크고, 세대를 이어 지속적인 성장이 기대되는 중소기업으로서 제62조의4의 요건을 갖춘 기업을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«사회적책임경영» : LegalTerm .smallBusinessPromotion :=
  ⟨"사회적책임경영", "제2조제11호", "“사회적책임경영”이란 기업의 의사결정과 활동이 사회와 환경에 미치는 영향에 대하여 투명하고 윤리적인 경영활동을 통하여 기업이 지는 책임을 말한다."⟩

/-- 제68조제1항. 설치 선언. -/
def «설치».«중소벤처기업진흥공단» : Institution .smallBusinessPromotion :=
  ⟨"중소벤처기업진흥공단", "제68조제1항", .required, "중소기업의 진흥을 위한 사업을 효율적으로 추진하기 위하여 중소벤처기업진흥공단을 설립한다."⟩

/-- 제68조제4항. 설치 선언. -/
def «설치».«정보화지원센터» : Institution .smallBusinessPromotion :=
  ⟨"정보화지원센터", "제68조제4항", .optional, "중소벤처기업진흥공단은 중소기업의 자동화와 정보화를 촉진하기 위하여 대통령령으로 정하는 바에 따라 자동화지원센터와 정보화지원센터를 설치ㆍ운영할 수 있다."⟩

/-- 제68조제4항. 설치 선언. -/
def «설치».«자동화지원센터» : Institution .smallBusinessPromotion :=
  ⟨"자동화지원센터", "제68조제4항", .optional, "중소벤처기업진흥공단은 중소기업의 자동화와 정보화를 촉진하기 위하여 대통령령으로 정하는 바에 따라 자동화지원센터와 정보화지원센터를 설치ㆍ운영할 수 있다."⟩

/-- 제71조제1항. 설치 선언. -/
def «설치».«운영위원회» : Institution .smallBusinessPromotion :=
  ⟨"운영위원회", "제71조제1항", .required, "중소벤처기업진흥공단에 운영위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제29조제3항. 승인 또는 변경승인 신청 수령일부터 통지기한. -/
abbrev notice (initial amendment notified : Prop) (days : Nat) : Prop :=
  initial ∨ amendment → notified ∧ days ≤ 45

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 구조고도화지원계획 등 중 ‘매년’의 주기. -/
abbrev annual3p2 (years : Nat) : Prop :=
  years = 1

/-- 제3조제3항. 구조고도화지원계획 등 중 각 호의 결합(모두). -/
abbrev allItems3p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제29조제3항. 협동화실천계획의 승인 중 ‘45일 이내’. -/
abbrev bound29p3 (days : Nat) : Prop :=
  days ≤ 45

/-- 제30조제1항. 협동화실천계획의 승인취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조의2제2항. 협업기업 선정 및 선정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem39s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조의2제2항제2호. 협업기업 선정 및 선정취소 중 ‘6개월 이상’. -/
abbrev bound39s2p2i2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제39조의4제1항. 전담기관 지정의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem39s4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제60조제1항. 경영정상화의 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제61조제2항. 긴급경영안정지원계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems61p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제61조의9. 중소기업매출채권보험 총액의 한도 중 ‘17배 이내’. -/
abbrev bound61s9 (multiple : Nat) : Prop :=
  multiple ≤ 17

/-- 제62조의4제1항. 명문장수기업의 요건 중 각 호의 결합(모두). -/
abbrev allItems62s4p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제62조의4제1항제1호. 명문장수기업의 요건 중 ‘45년 이상’. -/
abbrev bound62s4p1i1 (years : Nat) : Prop :=
  years ≥ 45

/-- 제62조의6제1항. 명문장수기업 확인의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem62s6p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제62조의8제1항. 사회적책임경영 중소기업육성 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle62s8p1 (years : Nat) : Prop :=
  years = 5

/-- 제62조의8제2항. 사회적책임경영 중소기업육성 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems62s8p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제62조의9제4항. 사회적책임경영 중소기업지원센터의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem62s9p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제62조의9제4항. 사회적책임경영 중소기업지원센터의 지정 중 ‘6개월 이내’. -/
abbrev bound62s9p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제62조의9제4항제3호. 사회적책임경영 중소기업지원센터의 지정 중 ‘3개월 이상’. -/
abbrev bound62s9p4i3 (months : Nat) : Prop :=
  months ≥ 3

/-- 제62조의10제3항. 소기업의 공장설립에 관한 특례 중 ‘100분의 50 이상’. -/
abbrev ratio62s10p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제62조의12. 소기업의 주식회사 설립 등에 관한 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem62s12 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제66조의2제2항. 기금운용계획안의 수립과 기금의 결산 중 ‘2개월 이내’. -/
abbrev bound66s2p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제70조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems70p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제71조제2항. 운영위원회 중 ‘20명 이하’. -/
abbrev bound71p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제72조제3호. 임원 중 ‘5명 이하’. -/
abbrev bound72i3 (people : Nat) : Prop :=
  people ≤ 5

/-- 제76조의2제2항. 자료제공의 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation76s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제77조제3항. 예산과 결산 중 ‘2개월 이내’. -/
abbrev bound77p3 (months : Nat) : Prop :=
  months ≤ 2

/-- 제77조제3항. 예산과 결산 중 ‘매년’의 주기. -/
abbrev annual77p3 (years : Nat) : Prop :=
  years = 1

/-- 제79조의2제3항. 중소기업 정책정보시스템 운영 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation79s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제83조제3항. 권한의 위임ㆍ위탁 중 각 호의 결합(어느 하나). -/
abbrev anyItem83p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제83조의2. 규제의 재검토 중 ‘3년마다’. -/
abbrev cycle83s2 (years : Nat) : Prop :=
  years = 3

/-- 제84조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound84p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제84조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount84p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제85조제1항. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare85p1 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제86조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount86p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제86조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem86p2 (item3 item4 : Prop) : Prop :=
  item3 ∨ item4

/-- 제86조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount86p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.SmallBusinessPromotion
