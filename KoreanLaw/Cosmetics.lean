import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 화장품법 -/

namespace KoreanLaw.Cosmetics

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«화장품» : LegalTerm .cosmetics :=
  ⟨"화장품", "제2조제1호", "“화장품”이란 인체를 청결ㆍ미화하여 매력을 더하고 용모를 밝게 변화시키거나 피부ㆍ모발의 건강을 유지 또는 증진하기 위하여 인체에 바르고 문지르거나 뿌리는 등 이와 유사한 방법으로 사용되는 물품으로서 인체에 대한 작용이 경미한 것을 말한다. 다만, 「약사법」 제2조제4호의 의약품에 해당하는 물품은 제외한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«기능성화장품» : LegalTerm .cosmetics :=
  ⟨"기능성화장품", "제2조제2호", "“기능성화장품”이란 화장품 중에서 다음 각 목의 어느 하나에 해당되는 것으로서 총리령으로 정하는 화장품을 말한다.\n가. 피부의 미백에 도움을 주는 제품\n나. 피부의 주름개선에 도움을 주는 제품\n다. 피부를 곱게 태워주거나 자외선으로부터 피부를 보호하는 데에 도움을 주는 제품\n라. 모발의 색상 변화ㆍ제거 또는 영양공급에 도움을 주는 제품\n마. 피부나 모발의 기능 약화로 인한 건조함, 갈라짐, 빠짐, 각질화 등을 방지하거나 개선하는 데에 도움을 주는 제품"⟩

/-- 제2조제3호의2. 정의 선언. -/
def «정의».«맞춤형화장품» : LegalTerm .cosmetics :=
  ⟨"맞춤형화장품", "제2조제3호의2", "“맞춤형화장품”이란 다음 각 목의 화장품을 말한다.\n가. 제조 또는 수입된 화장품의 내용물에 다른 화장품의 내용물이나 식품의약품안전처장이 정하는 원료를 추가하여 혼합한 화장품\n나. 제조 또는 수입된 화장품의 내용물을 소분(小分)한 화장품. 다만, 고형(固形) 비누 등 총리령으로 정하는 화장품의 내용물을 단순 소분한 화장품은 제외한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«안전용기ㆍ포장» : LegalTerm .cosmetics :=
  ⟨"안전용기ㆍ포장", "제2조제4호", "“안전용기ㆍ포장”이란 만 5세 미만의 어린이가 개봉하기 어렵게 설계ㆍ고안된 용기나 포장을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«사용기한» : LegalTerm .cosmetics :=
  ⟨"사용기한", "제2조제5호", "“사용기한”이란 화장품이 제조된 날부터 적절한 보관 상태에서 제품이 고유의 특성을 간직한 채 소비자가 안정적으로 사용할 수 있는 최소한의 기한을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«1차 포장» : LegalTerm .cosmetics :=
  ⟨"1차 포장", "제2조제6호", "“1차 포장”이란 화장품 제조 시 내용물과 직접 접촉하는 포장용기를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«2차 포장» : LegalTerm .cosmetics :=
  ⟨"2차 포장", "제2조제7호", "“2차 포장”이란 1차 포장을 수용하는 1개 또는 그 이상의 포장과 보호재 및 표시의 목적으로 한 포장(첨부문서 등을 포함한다)을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«표시» : LegalTerm .cosmetics :=
  ⟨"표시", "제2조제8호", "“표시”란 화장품의 용기ㆍ포장에 기재하는 문자ㆍ숫자ㆍ도형 또는 그림 등을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«광고» : LegalTerm .cosmetics :=
  ⟨"광고", "제2조제9호", "“광고”란 라디오ㆍ텔레비전ㆍ신문ㆍ잡지ㆍ음성ㆍ음향ㆍ영상ㆍ인터넷ㆍ인쇄물ㆍ간판, 그 밖의 방법에 의하여 화장품에 대한 정보를 나타내거나 알리는 행위를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«화장품제조업» : LegalTerm .cosmetics :=
  ⟨"화장품제조업", "제2조제10호", "“화장품제조업”이란 화장품의 전부 또는 일부를 제조(2차 포장 또는 표시만의 공정은 제외한다)하는 영업을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«화장품책임판매업» : LegalTerm .cosmetics :=
  ⟨"화장품책임판매업", "제2조제11호", "“화장품책임판매업”이란 취급하는 화장품의 품질 및 안전 등을 관리하면서 이를 유통ㆍ판매하거나 수입대행형 거래를 목적으로 알선ㆍ수여(授與)하는 영업을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«맞춤형화장품판매업» : LegalTerm .cosmetics :=
  ⟨"맞춤형화장품판매업", "제2조제12호", "“맞춤형화장품판매업”이란 맞춤형화장품을 판매하는 영업을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«직접구매 해외화장품» : LegalTerm .cosmetics :=
  ⟨"직접구매 해외화장품", "제2조제13호", "“직접구매 해외화장품”이란 개인이 자가소비를 목적으로 해외의 사이버몰(컴퓨터 등과 정보통신설비를 이용하여 재화 등을 거래할 수 있도록 설정된 가상의 영업장을 말한다. 이하 같다)에서 직접 구매하는 화장품을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제4호. ‘안전용기ㆍ포장’의 정의 중 ‘5세 미만’. -/
abbrev bound2i4 (age : Nat) : Prop :=
  age < 5

/-- 제2조의3제1항. 화장품의 날 중 ‘매년’의 주기. -/
abbrev annual2s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제3조의3. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem3s3 (item1 item2 item3 item4 item4s2 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5

/-- 제3조의5. 맞춤형화장품조제관리사의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem3s5 (item1 item2 item3 item4 item4s2 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5

/-- 제3조의8. 맞춤형화장품조제관리사 자격의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem3s8 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조제6항. 영업자의 의무 등 중 ‘매년’의 주기. -/
abbrev annual5p6 (years : Nat) : Prop :=
  years = 1

/-- 제5조제7항. 영업자의 의무 등 중 ‘매년’의 주기. -/
abbrev annual5p7 (years : Nat) : Prop :=
  years = 1

/-- 제6조제1항. 폐업 등의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제1항. 폐업 등의 신고 중 ‘1개월 미만’. -/
abbrev bound6p1 (months : Nat) : Prop :=
  months < 1

/-- 제6조제4항. 폐업 등의 신고 중 ‘7일 이내’. -/
abbrev bound6p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제13조제1항. 부당한 표시ㆍ광고 행위 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4 ∨ item5

/-- 제14조제3항. 표시ㆍ광고 내용의 실증 등 중 ‘15일 이내’. -/
abbrev bound14p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제15조. 영업의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem15 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제16조제1항. 판매 등의 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item1s2 item1s3 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3 ∨ item4

/-- 제16조제3항. 판매 등의 금지 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제18조의2제4항. 소비자화장품안전관리감시원 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s2p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제4항. 회수ㆍ폐기명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조의2제1항. 위해화장품의 공표 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item1s2 item2 item2s2 item2s3 item3 item4 item5 item5s2 item6 item6s2 item6s3 item8 item9 item10 item11 item12 item13 item13s2 item14 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item6s2 ∨ item6s3 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item13s2 ∨ item14

/-- 제24조의2. 기능성화장품의 인정 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제1항. 과징금처분 중 ‘10억원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제28조제5항. 과징금처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조의4제2항. 직접구매 해외화장품에 대한 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation28s4p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제32조제1항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item1s2 item1s3 item1s4 item2 item2s2 item3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item1s4 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4

/-- 제36조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound36p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제36조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount36p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제37조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound37p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제37조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount37p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제38조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem38 (item1 item1s2 item1s3 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3

/-- 제38조. 벌칙 중 ‘200만원 이하’(원 단위). -/
abbrev amount38 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제39조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare39 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제40조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1s2 item2 item3 item3s2 item4 item4s2 item5 item5s2 item6 item7 : Prop) : Prop :=
  item1s2 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item4s2 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7

/-- 제40조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount40p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.Cosmetics
