import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 폐기물의 국가 간 이동 및 그 처리에 관한 법률 -/

namespace KoreanLaw.WasteShipments

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«폐기물» : LegalTerm .wasteShipments :=
  ⟨"폐기물", "제2조제1호", "“폐기물”이란 다음 각 목의 어느 하나에 해당하는 물질을 말한다.\n가. 수출입규제폐기물: 「유해폐기물의 국가 간 이동 및 그 처리의 통제에 관한 바젤협약」(이하 “협약”이라 한다) 부속서 등에 규정된 폐기물 및 협약 제11조에 따른 양자간ㆍ다자간 또는 지역적 협정에서 수출ㆍ수입 및 국내 경유(이하 “수출입등”이라 한다)의 규제가 필요한 것으로 정하는 물질로서 대통령령으로 정하는 물질\n나. 수출입관리폐기물: 「폐기물관리법」 제2조제1호의 폐기물 중 수출입규제폐기물 외의 폐기물로서 수출ㆍ수입의 관리가 필요하여 대통령령으로 정하는 물질"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«협약당사국» : LegalTerm .wasteShipments :=
  ⟨"협약당사국", "제2조제2호", "“협약당사국”이란 협약에 가입한 국가 또는 국제기구를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«이동서류» : LegalTerm .wasteShipments :=
  ⟨"이동서류", "제2조제3호", "“이동서류”란 협약 부속서에 규정된 통지에 포함되어야 하는 정보를 적은 서류를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«처리» : LegalTerm .wasteShipments :=
  ⟨"처리", "제2조제4호", "“처리”란 폐기물의 운반, 보관, 재활용 및 처분을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«폐기물취급자» : LegalTerm .wasteShipments :=
  ⟨"폐기물취급자", "제2조제5호", "“폐기물취급자”란 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 「폐기물관리법」 제4조 또는 제5조에 따라 폐기물처리시설을 설치ㆍ운영하는 자\n나. 「폐기물관리법」 제25조제3항에 따라 폐기물 중간처분업, 폐기물 최종처분업, 폐기물 종합처분업 또는 폐기물 재활용업의 허가를 받은 자\n다. 「폐기물관리법」 제46조에 따라 폐기물처리 신고를 한 자\n라. 「건설폐기물의 재활용촉진에 관한 법률」 제21조에 따라 건설폐기물 중간처리업의 허가를 받은 자"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제18조의4제4항. 수출입폐기물 인계ㆍ인수 전산기록 보존. -/
abbrev retention (electronicWasteTransferRecords kept : Prop) (years : Nat) : Prop :=
  electronicWasteTransferRecords → kept ∧ years = 3

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조의2제1항. 폐기물 수출입자의 자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제2항. 수출입규제폐기물의 수출허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제2항. 수출입규제폐기물의 수입허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조. 수출입규제폐기물의 수출입허가 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem15 (item1 item2 item2s2 item2s3 item2s4 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item2s4 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제18조의2제4항. 수출입관리폐기물의 수출입 신고 등 중 ‘10일 이내’. -/
abbrev bound18s2p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제18조의3제1항. 수입폐기물의 처리 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조의5제1항. 수출입폐기물 인계ㆍ인수 내용 등의 입력 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s5p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조의6제1항. 폐기물 수출입자의 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s6p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조의7제1항. 수출입관리폐기물의 수출입 신고 수리 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s7p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제19조제1항. 수출입 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조제1항. 반입명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item3s2 item3s3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item4 ∨ item5

/-- 제21조의2. 장부의 기록과 보존 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조의3제1항. 보고서의 제출 중 ‘매년’의 주기. -/
abbrev annual21s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제21조의3제3항. 보고서의 제출 중 ‘매년’의 주기. -/
abbrev annual21s3p3 (years : Nat) : Prop :=
  years = 1

/-- 제22조제1항. 보고ㆍ검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제22조의3제1항. 과징금의 부과 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조의3제1항. 과징금의 부과 중 ‘3배 이하’. -/
abbrev bound22s3p1 (multiple : Nat) : Prop :=
  multiple ≤ 3

/-- 제22조의3제1항. 과징금의 부과 중 ‘10억원 이하’(원 단위). -/
abbrev amount22s3p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제28조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item1s2 item2 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2

/-- 제28조. 벌칙 중 ‘5년 이하’. -/
abbrev bound28 (years : Nat) : Prop :=
  years ≤ 5

/-- 제28조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount28 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제29조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem29 (item1 item1s2 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제29조. 벌칙 중 ‘3년 이하’. -/
abbrev bound29 (years : Nat) : Prop :=
  years ≤ 3

/-- 제29조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount29 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제29조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem29s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조의2. 벌칙 중 ‘2년 이하’. -/
abbrev bound29s2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제29조의2. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount29s2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제30조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item1s3 item2 : Prop) : Prop :=
  item1 ∨ item1s3 ∨ item2

/-- 제30조. 벌칙 중 ‘1년 이하’. -/
abbrev bound30 (years : Nat) : Prop :=
  years ≤ 1

/-- 제30조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount30 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제31조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare31 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제32조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount32p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제32조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제32조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount32p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제32조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p3 (item1 item2 item3 item4 item5 item6 item6s2 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7

/-- 제32조제3항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount32p3 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.WasteShipments
