import KoreanLaw.Core

/-! 국제사법 -/

namespace KoreanLaw.PrivateInternational

/-- 제2조제1항. 대한민국과의 실질적 관련. -/
abbrev substantialConnection (partyConnected disputeConnected : Prop) : Prop :=
  partyConnected ∨ disputeConnected

/-- 제3조제1항. 자연인에 대한 일반관할. -/
abbrev generalJurisdiction (habitualResidenceInKorea noHabitualResidence unknownResidence staysInKorea : Prop) : Prop :=
  habitualResidenceInKorea ∨ ((noHabitualResidence ∨ unknownResidence) ∧ staysInKorea)

/-- 제5조. 재산소재지의 특별관할 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem5
    (item1 : Prop) -- 청구의 목적 또는 담보의 목적인 재산이 대한민국에 있는 경우
    (item2 : Prop) -- 압류할 수 있는 피고의 재산이 대한민국에 있는 경우. 다만, 분쟁이 된 사안이 대한민국과 아무런 관련이 없거나 근소한 관련만 있는 경우 또는 그 재산의 가액이 현저하게 적은 경우는 제외한다.
    : Prop :=
  item1 ∨ item2

/-- 제8조제1항. 합의관할 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem8p1
    (item1 : Prop) -- 합의에 따라 국제재판관할을 가지는 국가의 법(준거법의 지정에 관한 법규를 포함한다)에 따를 때 그 합의가 효력이 없는 경우
    (item2 : Prop) -- 합의를 한 당사자가 합의를 할 능력이 없었던 경우
    (item3 : Prop) -- 대한민국의 법령 또는 조약에 따를 때 합의의 대상이 된 소가 합의로 정한 국가가 아닌 다른 국가의 국제재판관할에 전속하는 경우
    (item4 : Prop) -- 합의의 효력을 인정하면 소가 계속된 국가의 선량한 풍속이나 그 밖의 사회질서에 명백히 위반되는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조제5항. 합의관할 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem8p5
    (item1 : Prop) -- 합의가 제1항 각 호의 사유로 효력이 없는 경우
    (item2 : Prop) -- 제9조에 따라 변론관할이 발생하는 경우
    (item3 : Prop) -- 합의에 따라 국제재판관할을 가지는 국가의 법원이 사건을 심리하지 아니하기로 하는 경우
    (item4 : Prop) -- 합의가 제대로 이행될 수 없는 명백한 사정이 있는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제1항. 국제적 소송경합 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem11p1
    (item1 : Prop) -- 전속적 국제재판관할의 합의에 따라 법원에 국제재판관할이 있는 경우
    (item2 : Prop) -- 법원에서 해당 사건을 재판하는 것이 외국법원에서 재판하는 것보다 더 적절함이 명백한 경우
    : Prop :=
  item1 ∨ item2

/-- 제14조제1항. 보전처분의 관할 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem14p1
    (item1 : Prop) -- 법원에 본안에 관한 국제재판관할이 있는 경우
    (item2 : Prop) -- 보전처분의 대상이 되는 재산이 대한민국에 있는 경우
    : Prop :=
  item1 ∨ item2

/-- 제16조제1항. 복수국적자의 본국법. -/
def nationalLaw {Country : Type} (korea closest : Country) (hasKoreanNationality : Bool) : Country :=
  if hasKoreanNationality then korea else closest

/-- 제18조. 외국법의 직권 조사와 적용. -/
abbrev foreignLaw (designated examinedByCourt appliedByCourt : Prop) : Prop :=
  designated → examinedByCourt ∧ appliedByCourt

/-- 제19조. 공법적 성격만을 이유로 한 적용 배제 제한. -/
abbrev publicLawCharacter (excluded solelyForPublicCharacter : Prop) : Prop :=
  ¬ (excluded ∧ solelyForPublicCharacter)

/-- 제22조제2항. 외국법에 따른 대한민국 법의 적용 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem22p2
    (item1 : Prop) -- 당사자가 합의로 준거법을 선택하는 경우
    (item2 : Prop) -- 이 법에 따라 계약의 준거법이 지정되는 경우
    (item3 : Prop) -- 제73조에 따라 부양의 준거법이 지정되는 경우
    (item4 : Prop) -- 제78조제3항에 따라 유언의 방식의 준거법이 지정되는 경우
    (item5 : Prop) -- 제94조에 따라 선적국법이 지정되는 경우
    (item6 : Prop) -- 그 밖에 제1항을 적용하는 것이 이 법의 준거법 지정 취지에 반하는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제23조. 공서 위반에 따른 외국법 규정의 적용 배제. -/
abbrev publicPolicy (clearlyAgainstMorals clearlyAgainstSocialOrder applied : Prop) : Prop :=
  clearlyAgainstMorals ∨ clearlyAgainstSocialOrder → ¬ applied

/-- 제24조제1항. 실종선고 등 사건의 특별관할 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem24p1
    (item1 : Prop) -- 부재자가 대한민국 국민인 경우
    (item2 : Prop) -- 부재자의 마지막 일상거소가 대한민국에 있는 경우
    (item3 : Prop) -- 부재자의 재산이 대한민국에 있거나 대한민국 법에 따라야 하는 법률관계가 있는 경우. 다만, 그 재산 및 법률관계에 관한 부분으로 한정한다.
    (item4 : Prop) -- 그 밖에 정당한 사유가 있는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제38조제1항. 지식재산권 계약에 관한 소의 특별관할 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem38p1
    (item1 : Prop) -- 지식재산권이 대한민국에서 보호되거나 사용 또는 행사되는 경우
    (item2 : Prop) -- 지식재산권에 관한 권리가 대한민국에서 등록되는 경우
    : Prop :=
  item1 ∨ item2

/-- 제39조제1항. 지식재산권 침해에 관한 소의 특별관할 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem39p1
    (item1 : Prop) -- 침해행위를 대한민국에서 한 경우
    (item2 : Prop) -- 침해의 결과가 대한민국에서 발생한 경우
    (item3 : Prop) -- 침해행위를 대한민국을 향하여 한 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제41조제1항. 계약에 관한 소의 특별관할 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem41p1
    (item1 : Prop) -- 물품공급계약의 경우에는 물품인도지
    (item2 : Prop) -- 용역제공계약의 경우에는 용역제공지
    (item3 : Prop) -- 물품인도지와 용역제공지가 복수이거나 물품공급과 용역제공을 함께 목적으로 하는 계약의 경우에는 의무의 주된 부분의 이행지
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조제1항. 소비자계약의 관할 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem42p1
    (item1 : Prop) -- 사업자가 계약체결에 앞서 소비자의 일상거소가 있는 국가(이하 "일상거소지국"이라 한다)에서 광고에 의한 거래 권유 등 직업 또는 영업활동을 행하거나 소비자의 일상거소지국 외의 지역에서 소비자의 일상거소지국을 향하여 광고에 의한 거래의 권유 등 직업 또는 영업활동을 행하고 그 계약이 사업자의 직업 또는 영업활동의 범위에 속하는 경우
    (item2 : Prop) -- 사업자가 소비자의 일상거소지국에서 소비자의 주문을 받은 경우
    (item3 : Prop) -- 사업자가 소비자로 하여금 소비자의 일상거소지국이 아닌 국가에 가서 주문을 하도록 유도한 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조제3항. 소비자계약의 관할 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem42p3
    (item1 : Prop) -- 분쟁이 이미 발생한 후 국제재판관할의 합의를 한 경우
    (item2 : Prop) -- 국제재판관할의 합의에서 법원 외에 외국법원에도 소비자가 소를 제기할 수 있도록 한 경우
    : Prop :=
  item1 ∨ item2

/-- 제43조제3항. 근로계약의 관할 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem43p3
    (item1 : Prop) -- 분쟁이 이미 발생한 경우
    (item2 : Prop) -- 국제재판관할의 합의에서 법원 외에 외국법원에도 근로자가 소를 제기할 수 있도록 한 경우
    : Prop :=
  item1 ∨ item2

/-- 제46조제2항. 준거법 결정 시의 객관적 연결 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem46p2
    (item1 : Prop) -- 양도계약의 경우에는 양도인의 이행
    (item2 : Prop) -- 이용계약의 경우에는 물건 또는 권리를 이용하도록 하는 당사자의 이행
    (item3 : Prop) -- 위임ㆍ도급계약 및 이와 유사한 용역제공계약의 경우에는 용역의 이행
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제56조제1항. 혼인관계에 관한 사건의 특별관할 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem56p1
    (item1 : Prop) -- 부부 중 한쪽의 일상거소가 대한민국에 있고 부부의 마지막 공동 일상거소가 대한민국에 있었던 경우
    (item2 : Prop) -- 원고와 미성년 자녀 전부 또는 일부의 일상거소가 대한민국에 있는 경우
    (item3 : Prop) -- 부부 모두가 대한민국 국민인 경우
    (item4 : Prop) -- 대한민국 국민으로서 대한민국에 일상거소를 둔 원고가 혼인관계 해소만을 목적으로 제기하는 사건의 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제56조제2항. 혼인관계에 관한 사건의 특별관할 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem56p2
    (item1 : Prop) -- 부부 중 한쪽의 일상거소가 대한민국에 있는 경우
    (item2 : Prop) -- 부부 중 한쪽이 사망한 때에는 생존한 다른 한쪽의 일상거소가 대한민국에 있는 경우
    (item3 : Prop) -- 부부 모두가 사망한 때에는 부부 중 한쪽의 마지막 일상거소가 대한민국에 있었던 경우
    (item4 : Prop) -- 부부 모두가 대한민국 국민인 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제57조. 친생자관계에 관한 사건의 특별관할 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem57
    (item1 : Prop) -- 자녀의 일상거소가 대한민국에 있는 경우
    (item2 : Prop) -- 자녀와 피고가 되는 부모 중 한쪽이 대한민국 국민인 경우
    : Prop :=
  item1 ∨ item2

/-- 제59조. 부모ㆍ자녀 간의 법률관계 등에 관한 사건의 특별관할 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem59
    (item1 : Prop) -- 자녀의 일상거소가 대한민국에 있는 경우
    (item2 : Prop) -- 부모 중 한쪽과 자녀가 대한민국 국민인 경우
    : Prop :=
  item1 ∨ item2

/-- 제60조제2항. 부양에 관한 사건의 관할 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem60p2
    (item1 : Prop) -- 부양권리자가 미성년자이거나 피후견인인 경우. 다만, 해당 합의에서 미성년자이거나 피후견인인 부양권리자에게 법원 외에 외국법원에도 소를 제기할 수 있도록 한 경우는 제외한다.
    (item2 : Prop) -- 합의로 지정된 국가가 사안과 아무런 관련이 없거나 근소한 관련만 있는 경우
    : Prop :=
  item1 ∨ item2

/-- 제60조제3항. 부양에 관한 사건의 관할 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem60p3
    (item1 : Prop) -- 부양권리자가 미성년자이거나 피후견인인 경우
    (item2 : Prop) -- 대한민국이 사안과 아무런 관련이 없거나 근소한 관련만 있는 경우
    : Prop :=
  item1 ∨ item2

/-- 제61조제1항. 후견에 관한 사건의 특별관할 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem61p1
    (item1 : Prop) -- 피후견인(피후견인이 될 사람을 포함한다. 이하 같다)의 일상거소가 대한민국에 있는 경우
    (item2 : Prop) -- 피후견인이 대한민국 국민인 경우
    (item3 : Prop) -- 피후견인의 재산이 대한민국에 있고 피후견인을 보호하여야 할 필요가 있는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제61조제2항. 후견에 관한 사건의 특별관할 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem61p2
    (item1 : Prop) -- 미성년자의 일상거소가 대한민국에 있는 경우
    (item2 : Prop) -- 미성년자의 재산이 대한민국에 있고 미성년자를 보호하여야 할 필요가 있는 경우
    : Prop :=
  item1 ∨ item2

/-- 제65조제2항. 부부재산제 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem65p2
    (item1 : Prop) -- 부부 중 한쪽이 국적을 가지는 법
    (item2 : Prop) -- 부부 중 한쪽의 일상거소지법
    (item3 : Prop) -- 부동산에 관한 부부재산제에 대해서는 그 부동산의 소재지법
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제75조제2항. 후견 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem75p2
    (item1 : Prop) -- 피후견인의 본국법에 따른 후견개시의 원인이 있더라도 그 후견사무를 수행할 사람이 없거나, 후견사무를 수행할 사람이 있더라도 후견사무를 수행할 수 없는 경우
    (item2 : Prop) -- 대한민국에서 후견개시의 심판(임의후견감독인선임 심판을 포함한다)을 하였거나 하는 경우
    (item3 : Prop) -- 피후견인의 재산이 대한민국에 있고 피후견인을 보호하여야 할 필요가 있는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제76조제1항. 상속 및 유언에 관한 사건의 관할 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem76p1
    (item1 : Prop) -- 피상속인의 사망 당시 일상거소가 대한민국에 있는 경우. 피상속인의 일상거소가 어느 국가에도 없거나 이를 알 수 없고 그의 마지막 일상거소가 대한민국에 있었던 경우에도 또한 같다.
    (item2 : Prop) -- 대한민국에 상속재산이 있는 경우. 다만, 그 상속재산의 가액이 현저하게 적은 경우에는 그러하지 아니하다.
    : Prop :=
  item1 ∨ item2

/-- 제76조제2항. 상속 및 유언에 관한 사건의 관할 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem76p2
    (item1 : Prop) -- 당사자가 미성년자이거나 피후견인인 경우. 다만, 해당 합의에서 미성년자이거나 피후견인인 당사자에게 법원 외에 외국법원에도 소를 제기하는 것을 허용하는 경우는 제외한다.
    (item2 : Prop) -- 합의로 지정된 국가가 사안과 아무런 관련이 없거나 근소한 관련만 있는 경우
    : Prop :=
  item1 ∨ item2

/-- 제76조제3항. 상속 및 유언에 관한 사건의 관할 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem76p3
    (item1 : Prop) -- 당사자가 미성년자이거나 피후견인인 경우
    (item2 : Prop) -- 대한민국이 사안과 아무런 관련이 없거나 근소한 관련만 있는 경우
    : Prop :=
  item1 ∨ item2

/-- 제77조제2항. 상속 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem77p2
    (item1 : Prop) -- 지정 당시 피상속인의 일상거소지법. 다만, 그 지정은 피상속인이 사망 시까지 그 국가에 일상거소를 유지한 경우에만 효력이 있다.
    (item2 : Prop) -- 부동산에 관한 상속에 대해서는 그 부동산의 소재지법
    : Prop :=
  item1 ∨ item2

/-- 제78조제3항. 유언 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem78p3
    (item1 : Prop) -- 유언자가 유언 당시 또는 사망 당시 국적을 가지는 국가의 법
    (item2 : Prop) -- 유언자의 유언 당시 또는 사망 당시 일상거소지법
    (item3 : Prop) -- 유언 당시 행위지법
    (item4 : Prop) -- 부동산에 관한 유언의 방식에 대해서는 그 부동산의 소재지법
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제89조. 선박소유자등의 책임제한사건의 관할 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem89
    (item1 : Prop) -- 선박소유자등의 책임제한을 할 수 있는 채권(이하 "제한채권"이라 한다)이 발생한 선박의 선적(船籍)이 있는 곳
    (item2 : Prop) -- 신청인인 선박소유자등에 대하여 제3조에 따른 일반관할이 인정되는 곳
    (item3 : Prop) -- 사고발생지(사고로 인한 결과 발생지를 포함한다)
    (item4 : Prop) -- 사고 후 사고선박이 최초로 도착한 곳
    (item5 : Prop) -- 제한채권에 의하여 선박소유자등의 재산이 압류 또는 가압류된 곳(압류에 갈음하여 담보가 제공된 곳을 포함한다. 이하 "압류등이 된 곳"이라 한다)
    (item6 : Prop) -- 선박소유자등에 대하여 제한채권에 근거한 소가 제기된 곳
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제91조. 공동해손에 관한 소의 특별관할 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem91
    (item1 : Prop) -- 선박의 소재지
    (item2 : Prop) -- 사고 후 선박이 최초로 도착한 곳
    (item3 : Prop) -- 선박이 압류등이 된 곳
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제92조. 선박충돌에 관한 소의 특별관할 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem92
    (item1 : Prop) -- 가해 선박의 선적지 또는 소재지
    (item2 : Prop) -- 사고 발생지
    (item3 : Prop) -- 피해 선박이 사고 후 최초로 도착한 곳
    (item4 : Prop) -- 가해 선박이 압류등이 된 곳
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제93조. 해난구조에 관한 소의 특별관할 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem93
    (item1 : Prop) -- 해난구조가 있었던 곳
    (item2 : Prop) -- 구조된 선박이 최초로 도착한 곳
    (item3 : Prop) -- 구조된 선박이 압류등이 된 곳
    : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.PrivateInternational
