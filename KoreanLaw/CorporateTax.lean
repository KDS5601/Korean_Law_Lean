import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 법인세법 -/

namespace KoreanLaw.CorporateTax

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«내국법인» : LegalTerm .corporateTax :=
  ⟨"내국법인", "제2조제1호", "“내국법인”이란 본점, 주사무소 또는 사업의 실질적 관리장소가 국내에 있는 법인을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«비영리내국법인» : LegalTerm .corporateTax :=
  ⟨"비영리내국법인", "제2조제2호", "“비영리내국법인”이란 내국법인 중 다음 각 목의 어느 하나에 해당하는 법인을 말한다.\n가. 「민법」 제32조에 따라 설립된 법인\n나. 「사립학교법」이나 그 밖의 특별법에 따라 설립된 법인으로서 「민법」 제32조에 규정된 목적과 유사한 목적을 가진 법인(대통령령으로 정하는 조합법인 등이 아닌 법인으로서 그 주주(株主)ㆍ사원 또는 출자자(出資者)에게 이익을 배당할 수 있는 법인은 제외한다)\n다. 「국세기본법」 제13조제4항에 따른 법인으로 보는 단체(이하 “법인으로 보는 단체”라 한다)"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«외국법인» : LegalTerm .corporateTax :=
  ⟨"외국법인", "제2조제3호", "“외국법인”이란 본점 또는 주사무소가 외국에 있는 단체(사업의 실질적 관리장소가 국내에 있지 아니하는 경우만 해당한다)로서 대통령령으로 정하는 기준에 해당하는 법인을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«비영리외국법인» : LegalTerm .corporateTax :=
  ⟨"비영리외국법인", "제2조제4호", "“비영리외국법인”이란 외국법인 중 외국의 정부ㆍ지방자치단체 및 영리를 목적으로 하지 아니하는 법인(법인으로 보는 단체를 포함한다)을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«사업연도» : LegalTerm .corporateTax :=
  ⟨"사업연도", "제2조제5호", "“사업연도”란 법인의 소득을 계산하는 1회계기간을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«연결납세방식» : LegalTerm .corporateTax :=
  ⟨"연결납세방식", "제2조제6호", "“연결납세방식”이란 둘 이상의 내국법인을 하나의 과세표준과 세액을 계산하는 단위로 하여 제2장의3에 따라 법인세를 신고ㆍ납부하는 방식을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«연결법인» : LegalTerm .corporateTax :=
  ⟨"연결법인", "제2조제7호", "“연결법인”이란 연결납세방식을 적용받는 내국법인을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«연결집단» : LegalTerm .corporateTax :=
  ⟨"연결집단", "제2조제8호", "“연결집단”이란 연결법인 전체를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«연결모법인» : LegalTerm .corporateTax :=
  ⟨"연결모법인", "제2조제9호", "“연결모법인”(連結母法人)이란 연결집단 중 다른 연결법인을 연결지배하는 연결법인을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«연결자법인» : LegalTerm .corporateTax :=
  ⟨"연결자법인", "제2조제10호", "“연결자법인”(連結子法人)이란 연결모법인의 연결지배를 받는 연결법인을 말한다."⟩

/-- 제2조제10호의2. 정의 선언. -/
def «정의».«연결지배» : LegalTerm .corporateTax :=
  ⟨"연결지배", "제2조제10호의2", "“연결지배”란 내국법인이 다른 내국법인의 발행주식총수 또는 출자총액의 100분의 90 이상을 보유하고 있는 경우를 말한다. 이 경우 그 보유비율은 다음 각 목에서 정하는 바에 따라 계산한다.\n가. 의결권 없는 주식 또는 출자지분을 포함할 것\n나. 「상법」 또는 「자본시장과 금융투자업에 관한 법률」에 따라 보유하는 자기주식은 제외할 것\n다. 「근로복지기본법」에 따른 우리사주조합을 통하여 근로자가 취득한 주식 및 그 밖에 대통령령으로 정하는 주식으로서 발행주식총수의 100분의 5 이내의 주식은 해당 법인이 보유한 것으로 볼 것\n라. 다른 내국법인을 통하여 또 다른 내국법인의 주식 또는 출자지분을 간접적으로 보유하는 경우로서 대통령령으로 정하는 경우에는 대통령령으로 정하는 바에 따라 합산할 것"⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«연결사업연도» : LegalTerm .corporateTax :=
  ⟨"연결사업연도", "제2조제11호", "“연결사업연도”란 연결집단의 소득을 계산하는 1회계기간을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«특수관계인» : LegalTerm .corporateTax :=
  ⟨"특수관계인", "제2조제12호", "“특수관계인”이란 법인과 경제적 연관관계 또는 경영지배관계 등 대통령령으로 정하는 관계에 있는 자를 말한다. 이 경우 본인도 그 특수관계인의 특수관계인으로 본다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«합병법인» : LegalTerm .corporateTax :=
  ⟨"합병법인", "제2조제13호", "“합병법인”이란 합병에 따라 설립되거나 합병 후 존속하는 법인을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«피합병법인» : LegalTerm .corporateTax :=
  ⟨"피합병법인", "제2조제14호", "“피합병법인”이란 합병에 따라 소멸하는 법인을 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«분할법인» : LegalTerm .corporateTax :=
  ⟨"분할법인", "제2조제15호", "“분할법인”이란 분할(분할합병을 포함한다. 이하 같다)에 따라 분할되는 법인을 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«분할신설법인» : LegalTerm .corporateTax :=
  ⟨"분할신설법인", "제2조제16호", "“분할신설법인”이란 분할에 따라 설립되는 법인을 말한다."⟩

/-- 제24조제1항. 정의 선언. -/
def «정의».«기부금» : LegalTerm .corporateTax :=
  ⟨"기부금", "제24조제1항", "이 조에서 “기부금”이란 내국법인이 사업과 직접적인 관계없이 무상으로 지출하는 금액(대통령령으로 정하는 거래를 통하여 실질적으로 증여한 것으로 인정되는 금액을 포함한다)을 말한다."⟩

/-- 제25조제1항. 정의 선언. -/
def «정의».«기업업무추진비» : LegalTerm .corporateTax :=
  ⟨"기업업무추진비", "제25조제1항", "이 조에서 “기업업무추진비”란 접대, 교제, 사례 또는 그 밖에 어떠한 명목이든 상관없이 이와 유사한 목적으로 지출한 비용으로서 내국법인이 직접 또는 간접적으로 업무와 관련이 있는 자와 업무를 원활하게 진행하기 위하여 지출한 금액을 말한다."⟩

/-- 제55조의2제2항. 정의 선언. -/
def «정의».«비사업용 토지» : LegalTerm .corporateTax :=
  ⟨"비사업용 토지", "제55조의2제2항", "제1항제3호에서 “비사업용 토지”란 토지를 소유하는 기간 중 대통령령으로 정하는 기간 동안 다음 각 호의 어느 하나에 해당하는 토지를 말한다.\n1. 논밭 및 과수원(이하 이 조에서 “농지”라 한다)으로서 다음 각 목의 어느 하나에 해당하는 것\n가. 농업을 주된 사업으로 하지 아니하는 법인이 소유하는 토지. 다만, 「농지법」이나 그 밖의 법률에 따라 소유할 수 있는 농지로서 대통령령으로 정하는 농지는 제외한다.\n나. 특별시, 광역시(광역시에 있는 군 지역은 제외한다. 이하 이 항에서 같다), 특별자치시(특별자치시에 있는 읍ㆍ면지역은 제외한다. 이하 이 항에서 같다), 특별자치도(「제주특별자치도 설치 및 국제자유도시 조성을 위한 특별법」 제10조제2항에 따라 설치된 행정시의 읍ㆍ면지역은 제외한다. 이하 이 항에서 같다) 및 시 지역[「지방자치법」 제3조제4항에 따른 도농(都農) 복합형태의 시의 읍ㆍ면 지역은 제외한다. 이하 이 항에서 같다] 중 「국토의 계획 및 이용에 관한 법률」 제6조제1호에 따른 도시지역(대통령령으로 정하는 지역은 제외한다. 이하 이 목에서 같다)에 있는 농지. 다만, 특별시, 광역시, 특별자치시, 특별자치도 및 시 지역의 도시지역에 편입된 날부터 대통령령으로 정하는 기간이 지나지 아니한 농지는 제외한다.\n2. 임야. 다만, 다음 각 목의 어느 하나에 해당하는 것은 제외한다.\n가. 「산림자원의 조성 및 관리에 관한 법률」에 따라 지정된 채종림(採種林)ㆍ시험림, 「산림보호법」 제7조에 따른 산림보호구역, 그 밖에 공익상 필요하거나 산림의 보호ㆍ육성을 위하여 필요한 임야로서 대통령령으로 정하는 것\n나. 임업을 주된 사업으로 하는 법인이나 「산림자원의 조성 및 관리에 관한 법률」에 따른 독림가(篤林家)인 법인이 소유하는 임야로서 대통령령으로 정하는 것\n다. 토지의 소유자ㆍ소재지ㆍ이용상황ㆍ보유기간 및 면적 등을 고려하여 법인의 업무와 직접 관련이 있다고 인정할 만한 상당한 이유가 있는 임야로서 대통령령으로 정하는 것\n3. 다음 각 목의 어느 하나에 해당하는 목장용지. 다만, 토지의 소유자ㆍ소재지ㆍ이용상황ㆍ보유기간 및 면적 등을 고려하여 법인의 업무와 직접 관련이 있다고 인정할 만한 상당한 이유가 있는 목장용지로서 대통령령으로 정하는 것은 제외한다.\n가. 축산업을 주된 사업으로 하는 법인이 소유하는 목장용지로서 대통령령으로 정하는 축산용 토지의 기준면적을 초과하거나 특별시, 광역시, 특별자치시, 특별자치도 및 시 지역의 도시지역(대통령령으로 정하는 지역은 제외한다. 이하 이 목에서 같다)에 있는 목장용지(도시지역에 편입된 날부터 대통령령으로 정하는 기간이 지나지 아니한 경우는 제외한다)\n나. 축산업을 주된 사업으로 하지 아니하는 법인이 소유하는 목장용지\n4. 농지, 임야 및 목장용지 외의 토지 중 다음 각 목을 제외한 토지\n가. 「지방세법」이나 관계 법률에 따라 재산세가 비과세되거나 면제되는 토지\n나. 「지방세법」 제106조제1항제2호 및 제3호에 따른 재산세 별도합산과세대상 또는 분리과세대상이 되는 토지\n다. 토지의 이용상황, 관계 법률의 의무이행 여부 및 수입금액 등을 고려하여 법인의 업무와 직접 관련이 있다고 인정할 만한 상당한 이유가 있는 토지로서 대통령령으로 정하는 것\n5. 「지방세법」 제106조제2항에 따른 주택 부속토지 중 주택이 정착된 면적에 지역별로 대통령령으로 정하는 배율을 곱하여 산정한 면적을 초과하는 토지\n6. 별장의 부속토지. 다만, 별장에 부속된 토지의 경계가 명확하지 아니한 경우에는 그 건축물 바닥면적의 10배에 해당하는 토지를 부속토지로 본다.\n7. 그 밖에 제1호부터 제6호까지에 규정된 토지와 유사한 토지로서 법인의 업무와 직접 관련이 없다고 인정할 만한 상당한 이유가 있는 대통령령으로 정하는 토지"⟩

/-- 제55조의2제5항. 정의 선언. -/
def «정의».«미등기 토지등» : LegalTerm .corporateTax :=
  ⟨"미등기 토지등", "제55조의2제5항", "제1항 및 제4항에서 “미등기 토지등”이란 토지등을 취득한 법인이 그 취득에 관한 등기를 하지 아니하고 양도하는 토지등을 말한다. 다만, 장기할부 조건으로 취득한 토지등으로서 그 계약조건에 의하여 양도 당시 그 토지등의 취득등기가 불가능한 토지등이나 그 밖에 대통령령으로 정하는 토지등은 제외한다."⟩

/-- 제57조제5항. 정의 선언. -/
def «정의».«외국자회사» : LegalTerm .corporateTax :=
  ⟨"외국자회사", "제57조제5항", "제4항에서 “외국자회사”란 내국법인이 의결권 있는 발행주식총수 또는 출자총액의 100분의 10(「조세특례제한법」 제22조에 따른 해외자원개발사업을 하는 외국법인의 경우에는 100분의 5를 말한다) 이상을 출자하고 있는 외국법인으로서 대통령령으로 정하는 요건을 갖춘 법인을 말한다."⟩

/-- 제75조의4제2항. 정의 선언. -/
def «정의».«기부금영수증» : LegalTerm .corporateTax :=
  ⟨"기부금영수증", "제75조의4제2항", "제1항 및 제112조의2에서 “기부금영수증”이란 다음 각 호의 어느 하나에 해당하는 영수증을 말하며, 대통령령으로 정하는 전자적 방법으로 발급한 기부금영수증(이하 “전자기부금영수증”이라 한다)을 포함한다.\n1. 제24조에 따라 기부금을 손금에 산입하기 위하여 필요한 영수증\n2. 「소득세법」 제34조 및 제59조의4제4항에 따라 기부금을 필요경비에 산입하거나 기부금세액공제를 받기 위하여 필요한 영수증"⟩

/-- 제76조의13제2항. 정의 선언. -/
def «정의».«연결사업연도의 결손금» : LegalTerm .corporateTax :=
  ⟨"연결사업연도의 결손금", "제76조의13제2항", "제1항제1호에서 “연결사업연도의 결손금”이란 제76조의14제1항에 따른 각 연결사업연도의 소득이 0보다 적은 경우 해당 금액으로서 제60조에 따라 신고하거나 제66조에 따라 결정ㆍ경정되거나, 「국세기본법」 제45조에 따라 수정신고한 과세표준에 포함된 결손금과 제76조의14제2항 각 호 외의 부분 후단에 따라 해당 연결사업연도의 소득금액을 계산할 때 손금에 산입하지 아니하는 처분손실을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제55조제1항제1호. 일반 내국법인의 과세표준(원)에 세율표를 적용한 금액의 100배.
토지등 양도소득 등 별도의 가산 세액과 끝수 처리는 포함하지 않는다. -/
def ordinaryTax100 (baseWon : Nat) : Nat :=
  if baseWon ≤ 200000000 then baseWon * 10
  else if baseWon ≤ 20000000000 then 20000000 * 100 + (baseWon - 200000000) * 20
  else if baseWon ≤ 300000000000 then 3980000000 * 100 + (baseWon - 20000000000) * 22
  else 65580000000 * 100 + (baseWon - 300000000000) * 25

/-- 제55조제1항제2호. 제60조의2제1항제1호 내국법인의 세율표 적용액의 100배. -/
def specialTax100 (baseWon : Nat) : Nat :=
  if baseWon ≤ 20000000000 then baseWon * 20
  else if baseWon ≤ 300000000000 then 4000000000 * 100 + (baseWon - 20000000000) * 22
  else 65600000000 * 100 + (baseWon - 300000000000) * 25

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제10호의2. ‘연결지배’의 정의 중 ‘100분의 90 이상’. -/
abbrev ratio2i10s2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 90 * base

/-- 제5조제2항. 신탁소득 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제6조제4항. 사업연도 중 ‘1개월 이내’. -/
abbrev bound6p4 (months : Nat) : Prop :=
  months ≤ 1

/-- 제6조제5항. 사업연도 중 ‘매년’의 주기. -/
abbrev annual6p5 (years : Nat) : Prop :=
  years = 1

/-- 제7조제1항. 사업연도의 변경 중 ‘3개월 이내’. -/
abbrev bound7p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제7조제3항. 사업연도의 변경 중 ‘1개월 미만’. -/
abbrev bound7p3 (months : Nat) : Prop :=
  months < 1

/-- 제11조제1항. 납세지의 변경 중 ‘15일 이내’. -/
abbrev bound11p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제18조의2제2항. 내국법인 수입배당금액의 익금불산입 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s2p2 (item1 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제18조의2제2항제1호. 내국법인 수입배당금액의 익금불산입 중 ‘3개월 이내’. -/
abbrev bound18s2p2i1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제18조의4제4항. 외국자회사 수입배당금액의 익금불산입 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s4p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조의2제2항. 대손금의 손금불산입 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제4항. 감가상각비의 손금불산입 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제5항. 기부금의 손금불산입 중 ‘10년 이내’. -/
abbrev bound24p5 (years : Nat) : Prop :=
  years ≤ 10

/-- 제25조제2항. 기업업무추진비의 손금불산입 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조제4항제1호. 기업업무추진비의 손금불산입 중 ‘1개월 미만’. -/
abbrev bound25p4i1 (months : Nat) : Prop :=
  months < 1

/-- 제25조제4항제2호. 기업업무추진비의 손금불산입 중 ‘500억원 이하’(원 단위). -/
abbrev amount25p4i2 (won : Nat) : Prop :=
  won ≤ 50000000000

/-- 제27조의2제3항. 업무용승용차 관련비용의 손금불산입 등 특례 중 ‘1년 미만’. -/
abbrev bound27s2p3 (years : Nat) : Prop :=
  years < 1

/-- 제27조의2제4항. 업무용승용차 관련비용의 손금불산입 등 특례 중 ‘1년 미만’. -/
abbrev bound27s2p4 (years : Nat) : Prop :=
  years < 1

/-- 제29조제1항제2호. 비영리내국법인의 고유목적사업준비금의 손금산입 중 ‘100분의 50 이상’. -/
abbrev ratio29p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제29조제5항. 비영리내국법인의 고유목적사업준비금의 손금산입 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제29조제6항. 비영리내국법인의 고유목적사업준비금의 손금산입 중 ‘5년 이내’. -/
abbrev bound29p6 (years : Nat) : Prop :=
  years ≤ 5

/-- 제36조제2항. 국고보조금등으로 취득한 사업용자산가액의 손금산입 중 ‘1년 이내’. -/
abbrev bound36p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제37조제1항. 공사부담금으로 취득한 사업용자산가액의 손금산입 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제42조제3항. 자산ㆍ부채의 평가 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제44조제2항. 합병 시 피합병법인에 대한 과세 중 각 호의 결합(모두). -/
abbrev allItems44p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제44조제2항제1호. 합병 시 피합병법인에 대한 과세 중 ‘1년 이상’. -/
abbrev bound44p2i1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제44조제2항제2호. 합병 시 피합병법인에 대한 과세 중 ‘100분의 80 이상’. -/
abbrev ratio44p2i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 80 * base

/-- 제44조제2항제2호. 합병 시 피합병법인에 대한 과세 중 ‘100분의 80 이상’. -/
abbrev ratio44p2i2n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 80 * base

/-- 제44조제2항제4호. 합병 시 피합병법인에 대한 과세 중 ‘100분의 80 이상’. -/
abbrev ratio44p2i4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 80 * base

/-- 제44조제3항. 합병 시 피합병법인에 대한 과세 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제44조의3제3항. 적격합병 시 합병법인에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem44s3p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제44조의3제3항. 적격합병 시 합병법인에 대한 과세특례 중 ‘3년 이내’. -/
abbrev bound44s3p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제44조의3제3항제3호. 적격합병 시 합병법인에 대한 과세특례 중 ‘100분의 80 미만’. -/
abbrev ratio44s3p3i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 80 * base

/-- 제45조제3항. 합병 시 이월결손금 등 공제 제한 중 ‘5년 이내’. -/
abbrev bound45p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제46조제2항. 분할 시 분할법인등에 대한 과세 중 각 호의 결합(모두). -/
abbrev allItems46p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제46조제2항제1호. 분할 시 분할법인등에 대한 과세 중 ‘5년 이상’. -/
abbrev bound46p2i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제46조제2항제1호. 분할 시 분할법인등에 대한 과세 중 ‘1년 이상’. -/
abbrev bound46p2i1n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제46조제2항제2호. 분할 시 분할법인등에 대한 과세 중 ‘100분의 80 이상’. -/
abbrev ratio46p2i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 80 * base

/-- 제46조제2항제2호. 분할 시 분할법인등에 대한 과세 중 ‘100분의 80 이상’. -/
abbrev ratio46p2i2n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 80 * base

/-- 제46조제2항제4호. 분할 시 분할법인등에 대한 과세 중 ‘100분의 80 이상’. -/
abbrev ratio46p2i4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 80 * base

/-- 제46조의3제3항. 적격분할 시 분할신설법인등에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem46s3p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제46조의3제3항. 적격분할 시 분할신설법인등에 대한 과세특례 중 ‘3년 이내’. -/
abbrev bound46s3p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제46조의3제3항제3호. 적격분할 시 분할신설법인등에 대한 과세특례 중 ‘100분의 80 미만’. -/
abbrev ratio46s3p3i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 80 * base

/-- 제46조의4제3항. 분할 시 이월결손금 등 공제 제한 중 ‘5년 이내’. -/
abbrev bound46s4p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제47조제2항. 물적분할 시 분할법인에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조제2항제2호. 물적분할 시 분할법인에 대한 과세특례 중 ‘1개월 이내’. -/
abbrev bound47p2i2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제47조제3항. 물적분할 시 분할법인에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제47조제3항제2호. 물적분할 시 분할법인에 대한 과세특례 중 ‘100분의 50 미만’. -/
abbrev ratio47p3i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 50 * base

/-- 제47조제3항제3호. 물적분할 시 분할법인에 대한 과세특례 중 ‘100분의 80 미만’. -/
abbrev ratio47p3i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 80 * base

/-- 제47조의2제1항제1호. 현물출자 시 과세특례 중 ‘5년 이상’. -/
abbrev bound47s2p1i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제47조의2제1항제4호. 현물출자 시 과세특례 중 ‘100분의 80 이상’. -/
abbrev ratio47s2p1i4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 80 * base

/-- 제47조의2제2항. 현물출자 시 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem47s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조의2제2항제2호. 현물출자 시 과세특례 중 ‘1개월 이내’. -/
abbrev bound47s2p2i2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제47조의2제3항. 현물출자 시 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem47s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조의2제3항제2호. 현물출자 시 과세특례 중 ‘100분의 50 미만’. -/
abbrev ratio47s2p3i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 50 * base

/-- 제50조제1항. 교환으로 인한 자산양도차익 상당액의 손금산입 중 ‘2년 이상’. -/
abbrev bound50p1 (years : Nat) : Prop :=
  years ≥ 2

/-- 제50조제1항. 교환으로 인한 자산양도차익 상당액의 손금산입 중 ‘2년 이상’. -/
abbrev bound50p1n2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제51조의2제1항. 유동화전문회사 등에 대한 소득공제 중 각 호의 결합(어느 하나). -/
abbrev anyItem51s2p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제51조의2제1항. 유동화전문회사 등에 대한 소득공제 중 ‘100분의 90 이상’. -/
abbrev ratio51s2p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 90 * base

/-- 제51조의2제2항. 유동화전문회사 등에 대한 소득공제 중 각 호의 결합(어느 하나). -/
abbrev anyItem51s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제51조의2제4항. 유동화전문회사 등에 대한 소득공제 중 ‘5년 이내’. -/
abbrev bound51s2p4 (years : Nat) : Prop :=
  years ≤ 5

/-- 제51조의2제4항. 유동화전문회사 등에 대한 소득공제 중 ‘100분의 90 이상’. -/
abbrev ratio51s2p4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 90 * base

/-- 제51조의2제5항. 유동화전문회사 등에 대한 소득공제 중 ‘5년 이내’. -/
abbrev bound51s2p5 (years : Nat) : Prop :=
  years ≤ 5

/-- 제51조의2제5항. 유동화전문회사 등에 대한 소득공제 중 ‘100분의 90 이상’. -/
abbrev ratio51s2p5 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 90 * base

/-- 제55조제1항제1호. 세율 중 ‘2억원 이하’(원 단위). -/
abbrev amount55p1i1 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제55조제1항제1호. 세율 중 ‘200억원 이하’(원 단위). -/
abbrev amount55p1i1n2 (won : Nat) : Prop :=
  won ≤ 20000000000

/-- 제55조제1항제1호. 세율 중 ‘200억원 초과’(원 단위). -/
abbrev amount55p1i1n3 (won : Nat) : Prop :=
  won > 20000000000

/-- 제55조제1항제2호. 세율 중 ‘200억원 이하’(원 단위). -/
abbrev amount55p1i2 (won : Nat) : Prop :=
  won ≤ 20000000000

/-- 제55조제2항. 세율 중 ‘1년 미만’. -/
abbrev bound55p2 (years : Nat) : Prop :=
  years < 1

/-- 제55조의2제1항. 토지등 양도소득에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem55s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제55조의2제2항. 토지등 양도소득에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem55s2p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제55조의2제4항. 토지등 양도소득에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem55s2p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제57조제2항. 외국 납부 세액공제 등 중 ‘10년 이내’. -/
abbrev bound57p2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제57조의2제1항. 간접투자회사 등이 납부한 외국법인세액공제 특례 중 각 호의 결합(모두). -/
abbrev allItems57s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제57조의2제2항. 간접투자회사 등이 납부한 외국법인세액공제 특례 중 ‘10년 이내’. -/
abbrev bound57s2p2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제58조제1항. 재해손실에 대한 세액공제 중 ‘100분의 20 이상’. -/
abbrev ratio58p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 20 * base

/-- 제58조의3제1항. 사실과 다른 회계처리로 인한 경정에 따른 세액공제 중 각 호의 결합(모두). -/
abbrev allItems58s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제60조제9항. 과세표준 등의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p9 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제60조의2제1항. 성실신고확인서 제출 중 각 호의 결합(어느 하나). -/
abbrev anyItem60s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제60조의2제1항제2호. 성실신고확인서 제출 중 ‘3년 이내’. -/
abbrev bound60s2p1i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제60조의2제1항제3호. 성실신고확인서 제출 중 ‘3년 이내’. -/
abbrev bound60s2p1i3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제62조의2제1항. 비영리내국법인의 자산양도소득에 대한 신고 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem62s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제63조제1항제2호. 중간예납 의무 중 ‘50만원 미만’(원 단위). -/
abbrev amount63p1i2 (won : Nat) : Prop :=
  won < 500000

/-- 제63조제3항. 중간예납 의무 중 ‘2개월 이내’. -/
abbrev bound63p3 (months : Nat) : Prop :=
  months ≤ 2

/-- 제63조의2제1항. 중간예납세액의 계산 중 각 호의 결합(어느 하나). -/
abbrev anyItem63s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제63조의2제1항제1호. 중간예납세액의 계산 중 ‘1개월 미만’. -/
abbrev bound63s2p1i1 (months : Nat) : Prop :=
  months < 1

/-- 제63조의2제2항. 중간예납세액의 계산 중 각 호의 결합(어느 하나). -/
abbrev anyItem63s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제66조제2항. 결정 및 경정 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제72조제5항. 중소기업의 결손금 소급공제에 따른 환급 중 각 호의 결합(어느 하나). -/
abbrev anyItem72p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제73조제1항. 내국법인의 이자소득 등에 대한 원천징수 중 ‘1천원 이상’(원 단위). -/
abbrev amount73p1 (won : Nat) : Prop :=
  won ≥ 1000

/-- 제73조의2제1항. 내국법인의 채권등의 보유기간 이자상당액에 대한 원천징수 중 ‘1천원 이상’(원 단위). -/
abbrev amount73s2p1 (won : Nat) : Prop :=
  won ≥ 1000

/-- 제75조제1항. 성실신고확인서 제출 불성실 가산세 중 ‘4개월 이내’. -/
abbrev bound75p1 (months : Nat) : Prop :=
  months ≤ 4

/-- 제75조의2제1항. 주주등의 명세서 등 제출 불성실 가산세 중 각 호의 결합(어느 하나). -/
abbrev anyItem75s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제75조의2제2항. 주주등의 명세서 등 제출 불성실 가산세 중 각 호의 결합(어느 하나). -/
abbrev anyItem75s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제75조의4제1항. 기부금영수증 발급ㆍ작성ㆍ보관 불성실 가산세 중 각 호의 결합(어느 하나). -/
abbrev anyItem75s4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제75조의4제2항. 기부금영수증 발급ㆍ작성ㆍ보관 불성실 가산세 중 각 호의 결합(어느 하나). -/
abbrev anyItem75s4p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제75조의5제2항. 증명서류 수취 불성실 가산세 중 각 호의 결합(어느 하나). -/
abbrev anyItem75s5p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제75조의6제1항. 신용카드 및 현금영수증 발급 불성실 가산세 중 ‘5천원 미만’(원 단위). -/
abbrev amount75s6p1 (won : Nat) : Prop :=
  won < 5000

/-- 제75조의6제2항. 신용카드 및 현금영수증 발급 불성실 가산세 중 각 호의 결합(어느 하나). -/
abbrev anyItem75s6p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제75조의6제2항제2호. 신용카드 및 현금영수증 발급 불성실 가산세 중 ‘5천원 이상’(원 단위). -/
abbrev amount75s6p2i2 (won : Nat) : Prop :=
  won ≥ 5000

/-- 제75조의6제2항제2호. 신용카드 및 현금영수증 발급 불성실 가산세 중 ‘5천원 미만’(원 단위). -/
abbrev amount75s6p2i2n2 (won : Nat) : Prop :=
  won < 5000

/-- 제75조의6제2항제3호. 신용카드 및 현금영수증 발급 불성실 가산세 중 ‘10일 이내’. -/
abbrev bound75s6p2i3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제75조의7제1항. 지급명세서 등 제출 불성실 가산세 중 각 호의 결합(어느 하나). -/
abbrev anyItem75s7p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제75조의7제2항. 지급명세서 등 제출 불성실 가산세 중 각 호의 결합(어느 하나). -/
abbrev anyItem75s7p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제75조의8제1항. 계산서 등 제출 불성실 가산세 중 각 호의 결합(어느 하나). -/
abbrev anyItem75s8p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제75조의9제1항. 특정외국법인의 유보소득 계산 명세서 제출 불성실 가산세 중 각 호의 결합(어느 하나). -/
abbrev anyItem75s9p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제76조의8제6항. 연결납세방식의 적용 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem76s8p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제76조의9제1항. 연결납세방식의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem76s9p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제76조의9제2항. 연결납세방식의 취소 중 ‘4년 이내’. -/
abbrev bound76s9p2 (years : Nat) : Prop :=
  years ≤ 4

/-- 제76조의9제3항. 연결납세방식의 취소 중 ‘4년 이내’. -/
abbrev bound76s9p3 (years : Nat) : Prop :=
  years ≤ 4

/-- 제76조의10제1항. 연결납세방식의 포기 중 ‘4년 이내’. -/
abbrev bound76s10p1 (years : Nat) : Prop :=
  years ≤ 4

/-- 제76조의11제3항. 연결자법인의 추가 중 ‘1개월 이내’. -/
abbrev bound76s11p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제76조의12제2항. 연결자법인의 배제 중 ‘4년 이내’. -/
abbrev bound76s12p2 (years : Nat) : Prop :=
  years ≤ 4

/-- 제76조의12제4항. 연결자법인의 배제 중 ‘1개월 이내’. -/
abbrev bound76s12p4 (months : Nat) : Prop :=
  months ≤ 1

/-- 제76조의13제1항제1호. 연결과세표준 중 ‘15년 이내’. -/
abbrev bound76s13p1i1 (years : Nat) : Prop :=
  years ≤ 15

/-- 제76조의14제2항. 각 연결사업연도의 소득 중 각 호의 결합(어느 하나). -/
abbrev anyItem76s14p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제76조의14제2항제1호. 각 연결사업연도의 소득 중 ‘4년 이내’. -/
abbrev bound76s14p2i1 (years : Nat) : Prop :=
  years ≤ 4

/-- 제76조의14제2항제2호. 각 연결사업연도의 소득 중 ‘5년 이내’. -/
abbrev bound76s14p2i2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제76조의17제1항. 연결과세표준 등의 신고 중 ‘4개월 이내’. -/
abbrev bound76s17p1 (months : Nat) : Prop :=
  months ≤ 4

/-- 제76조의18제1항. 연결중간예납 중 각 호의 결합(어느 하나). -/
abbrev anyItem76s18p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제76조의18제1항. 연결중간예납 중 ‘2개월 이내’. -/
abbrev bound76s18p1 (months : Nat) : Prop :=
  months ≤ 2

/-- 제76조의18제1항제1호. 연결중간예납 중 ‘1개월 미만’. -/
abbrev bound76s18p1i1 (months : Nat) : Prop :=
  months < 1

/-- 제76조의18제2항. 연결중간예납 중 각 호의 결합(어느 하나). -/
abbrev anyItem76s18p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제76조의22제2항. 연결법인에 대한 중소기업 등 관련 규정의 적용 중 ‘5년 이내’. -/
abbrev bound76s22p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제78조. 법인의 조직변경으로 인한 청산소득에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem78 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제79조제5항. 해산에 의한 청산소득 금액의 계산 중 ‘2년 이내’. -/
abbrev bound79p5 (years : Nat) : Prop :=
  years ≤ 2

/-- 제84조제1항제1호. 확정신고 중 ‘3개월 이내’. -/
abbrev bound84p1i1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제84조제1항제2호. 확정신고 중 ‘3개월 이내’. -/
abbrev bound84p1i2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제85조제1항. 중간신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem85p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제85조제1항. 중간신고 중 ‘1개월 이내’. -/
abbrev bound85p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제94조제2항. 외국법인의 국내사업장 중 각 호의 결합(어느 하나). -/
abbrev anyItem94p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제94조제3항. 외국법인의 국내사업장 중 각 호의 결합(어느 하나). -/
abbrev anyItem94p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제94조제5항. 외국법인의 국내사업장 중 각 호의 결합(어느 하나). -/
abbrev anyItem94p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제97조제5항. 신고ㆍ납부ㆍ결정ㆍ경정 및 징수 중 ‘1천원 미만’(원 단위). -/
abbrev amount97p5 (won : Nat) : Prop :=
  won < 1000

/-- 제98조의2제1항. 외국법인의 유가증권 양도소득 등에 대한 신고ㆍ납부 등의 특례 중 ‘2회 이상’. -/
abbrev bound98s2p1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제98조의2제1항. 외국법인의 유가증권 양도소득 등에 대한 신고ㆍ납부 등의 특례 중 ‘3개월 이내’. -/
abbrev bound98s2p1n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제98조의2제4항. 외국법인의 유가증권 양도소득 등에 대한 신고ㆍ납부 등의 특례 중 ‘3개월 이내’. -/
abbrev bound98s2p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제98조의4제5항. 외국법인에 대한 조세조약상 비과세 또는 면제 적용 신청 중 ‘5년 이내’. -/
abbrev bound98s4p5 (years : Nat) : Prop :=
  years ≤ 5

/-- 제98조의4제5항. 외국법인에 대한 조세조약상 비과세 또는 면제 적용 신청 중 ‘3개월 이내’. -/
abbrev bound98s4p5n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제98조의4제6항. 외국법인에 대한 조세조약상 비과세 또는 면제 적용 신청 중 ‘6개월 이내’. -/
abbrev bound98s4p6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제98조의5제2항. 특정지역 외국법인에 대한 원천징수절차 특례 중 ‘5년 이내’. -/
abbrev bound98s5p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제98조의5제2항. 특정지역 외국법인에 대한 원천징수절차 특례 중 ‘3개월 이내’. -/
abbrev bound98s5p2n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제98조의5제3항. 특정지역 외국법인에 대한 원천징수절차 특례 중 ‘6개월 이내’. -/
abbrev bound98s5p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제98조의6제5항. 외국법인에 대한 조세조약상 제한세율 적용을 위한 원천징수 절차 특례 중 ‘5년 이내’. -/
abbrev bound98s6p5 (years : Nat) : Prop :=
  years ≤ 5

/-- 제98조의6제5항. 외국법인에 대한 조세조약상 제한세율 적용을 위한 원천징수 절차 특례 중 ‘3개월 이내’. -/
abbrev bound98s6p5n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제98조의6제6항. 외국법인에 대한 조세조약상 제한세율 적용을 위한 원천징수 절차 특례 중 ‘6개월 이내’. -/
abbrev bound98s6p6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제98조의7제1항. 이자ㆍ배당 및 사용료에 대한 세율의 적용 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem98s7p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제99조제1항. 외국법인의 국내원천 인적용역소득에 대한 신고ㆍ납부 특례 중 ‘3개월 이내’. -/
abbrev bound99p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제109조제1항. 법인의 설립 또는 설치신고 중 ‘2개월 이내’. -/
abbrev bound109p1 (months : Nat) : Prop :=
  months ≤ 2

/-- 제109조제2항. 법인의 설립 또는 설치신고 중 ‘2개월 이내’. -/
abbrev bound109p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제109조제3항. 법인의 설립 또는 설치신고 중 ‘15일 이내’. -/
abbrev bound109p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제109조의2제1항. 법인과세 신탁재산의 수탁자 변경신고 중 ‘2개월 이내’. -/
abbrev bound109s2p1 (months : Nat) : Prop :=
  months ≤ 2

/-- 제109조의2제2항. 법인과세 신탁재산의 수탁자 변경신고 중 ‘2개월 이내’. -/
abbrev bound109s2p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제109조의2제3항. 법인과세 신탁재산의 수탁자 변경신고 중 ‘2개월 이내’. -/
abbrev bound109s2p3 (months : Nat) : Prop :=
  months ≤ 2

/-- 제110조. 비영리법인의 수익사업 개시신고 중 ‘2개월 이내’. -/
abbrev bound110 (months : Nat) : Prop :=
  months ≤ 2

/-- 제112조의2제3항. 기부금영수증 발급명세의 작성ㆍ보관 의무 등 중 ‘6개월 이내’. -/
abbrev bound112s2p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제112조의2제4항. 기부금영수증 발급명세의 작성ㆍ보관 의무 등 중 ‘3억원 이상’(원 단위). -/
abbrev amount112s2p4 (won : Nat) : Prop :=
  won ≥ 300000000

/-- 제116조제2항. 지출증명서류의 수취 및 보관 중 각 호의 결합(어느 하나). -/
abbrev anyItem116p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제116조제3항. 지출증명서류의 수취 및 보관 중 각 호의 결합(어느 하나). -/
abbrev anyItem116p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제117조의2제1항. 현금영수증가맹점 가입ㆍ발급 의무 등 중 ‘3개월 이내’. -/
abbrev bound117s2p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제117조의2제4항. 현금영수증가맹점 가입ㆍ발급 의무 등 중 ‘10만원 이상’(원 단위). -/
abbrev amount117s2p4 (won : Nat) : Prop :=
  won ≥ 100000

/-- 제119조제2항. 주식등변동상황명세서의 제출 중 각 호의 결합(어느 하나). -/
abbrev anyItem119p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제122조. 질문ㆍ조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem122 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제122조의2. 등록전산정보자료의 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation122s2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제124조제1항. 명령사항위반에 대한 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem124p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제124조제1항. 명령사항위반에 대한 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount124p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제124조제2항. 명령사항위반에 대한 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount124p2 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.CorporateTax
