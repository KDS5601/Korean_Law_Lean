import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 범죄수익은닉의 규제 및 처벌 등에 관한 법률 -/

namespace KoreanLaw.CriminalProceeds

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«특정범죄» : LegalTerm .criminalProceeds :=
  ⟨"특정범죄", "제2조제1호", "“특정범죄”란 재산상의 부정한 이익을 취득할 목적으로 범한 죄로서 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 사형, 무기 또는 장기 3년 이상의 징역이나 금고에 해당하는 죄(제2호나목에 규정된 죄는 제외한다)\n나. 별표에 규정된 죄\n다. 제2호나목에 규정된 죄\n라. 가목과 나목에 규정된 죄(이하 “중대범죄”라 한다) 및 제2호나목에 규정된 죄와 다른 죄가 「형법」 제40조에 따른 상상적 경합(想像的 競合) 관계에 있는 경우에는 그 다른 죄\n마. 외국인이 대한민국 영역 밖에서 한 행위가 대한민국 영역 안에서 행하여졌다면 중대범죄 또는 제2호나목에 규정된 죄에 해당하고 행위지(行爲地)의 법령에 따라 죄에 해당하는 경우 그 죄"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«범죄수익» : LegalTerm .criminalProceeds :=
  ⟨"범죄수익", "제2조제2호", "“범죄수익”이란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 중대범죄에 해당하는 범죄행위에 의하여 생긴 재산 또는 그 범죄행위의 보수(報酬)로 얻은 재산\n나. 다음의 어느 하나의 죄에 관계된 자금 또는 재산\n1) 「성매매알선 등 행위의 처벌에 관한 법률」 제19조제2항제1호(성매매알선등행위 중 성매매에 제공되는 사실을 알면서 자금ㆍ토지 또는 건물을 제공하는 행위만 해당한다)의 죄\n2) 「폭력행위 등 처벌에 관한 법률」 제5조제2항 및 제6조(제5조제2항의 미수범만 해당한다)의 죄\n3) 「국제상거래에 있어서 외국공무원에 대한 뇌물방지법」 제3조제1항의 죄\n4) 「특정경제범죄 가중처벌 등에 관한 법률」 제4조의 죄\n5) 「국제형사재판소 관할 범죄의 처벌 등에 관한 법률」 제8조부터 제16조까지의 죄\n6) 「공중 등 협박목적 및 대량살상무기확산을 위한 자금조달행위의 금지에 관한 법률」 제6조제1항ㆍ제4항(제6조제1항제1호의 미수범에 한정한다)의 죄"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«범죄수익에서 유래한 재산» : LegalTerm .criminalProceeds :=
  ⟨"범죄수익에서 유래한 재산", "제2조제3호", "“범죄수익에서 유래한 재산”이란 범죄수익의 과실(果實)로 얻은 재산, 범죄수익의 대가(對價)로 얻은 재산 및 이들 재산의 대가로 얻은 재산, 그 밖에 범죄수익의 보유 또는 처분에 의하여 얻은 재산을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«범죄수익등» : LegalTerm .criminalProceeds :=
  ⟨"범죄수익등", "제2조제4호", "“범죄수익등”이란 범죄수익, 범죄수익에서 유래한 재산 및 이들 재산과 그 외의 재산이 합쳐진 재산을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«다중인명피해사고» : LegalTerm .criminalProceeds :=
  ⟨"다중인명피해사고", "제2조제5호", "“다중인명피해사고”란 고의 또는 과실에 의한 화재, 붕괴, 폭발, 선박ㆍ항공기ㆍ열차 사고를 포함하는 교통사고, 화생방사고, 환경오염사고 등으로서 국가 또는 지방자치단체 차원의 대처가 필요한 인명피해를 야기한 사고를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제2항. 금융회사 종사자의 신고 예정 또는 완료 사실을 거래 상대방과 관계자에게 누설할 수 없음. -/
abbrev noTippingOff (planned reported toldCounterparty toldAssociate : Prop) : Prop :=
  planned ∨ reported → ¬toldCounterparty ∧ ¬toldAssociate

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 범죄수익등의 은닉 및 가장 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제3조제1항. 범죄수익등의 은닉 및 가장 중 ‘5년 이하’. -/
abbrev bound3p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제3조제1항. 범죄수익등의 은닉 및 가장 중 ‘3천만원 이하’(원 단위). -/
abbrev amount3p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제3조제3항. 범죄수익등의 은닉 및 가장 중 ‘2년 이하’. -/
abbrev bound3p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제3조제3항. 범죄수익등의 은닉 및 가장 중 ‘1천만원 이하’(원 단위). -/
abbrev amount3p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제4조. 범죄수익등의 수수 중 ‘3년 이하’. -/
abbrev bound4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제4조. 범죄수익등의 수수 중 ‘2천만원 이하’(원 단위). -/
abbrev amount4 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제5조제3항. 금융회사등의 신고 등 중 ‘2년 이하’. -/
abbrev bound5p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제5조제3항. 금융회사등의 신고 등 중 ‘1천만원 이하’(원 단위). -/
abbrev amount5p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제7조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare7 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제11조. 국제 공조 중 각 호의 결합(어느 하나). -/
abbrev anyItem11 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.CriminalProceeds
