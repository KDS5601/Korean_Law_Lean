import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 재외국민보호를 위한 영사조력법 -/

namespace KoreanLaw.ConsularAssistance

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«재외국민» : LegalTerm .consularAssistance :=
  ⟨"재외국민", "제2조제1호", "\"재외국민\"이란 외국에 거주, 체류 또는 방문하는 대한민국 국민을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«영사조력» : LegalTerm .consularAssistance :=
  ⟨"영사조력", "제2조제2호", "\"영사조력\"이란 사건ㆍ사고로부터 재외국민의 생명ㆍ신체 및 재산을 보호하기 위하여 국가가 이 법에 따라 재외국민에게 제공하는 조력을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«사건ㆍ사고» : LegalTerm .consularAssistance :=
  ⟨"사건ㆍ사고", "제2조제3호", "\"사건ㆍ사고\"란 재외국민이 거주, 체류 또는 방문하는 국가에서 재외국민의 생명ㆍ신체에 대한 위해 또는 재산상의 중대한 손해가 발생하였거나 발생할 우려가 현저한 상황을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«해외위난상황» : LegalTerm .consularAssistance :=
  ⟨"해외위난상황", "제2조제4호", "\"해외위난상황\"이란 사건ㆍ사고 중 다음 각 목의 어느 하나에 해당하는 상황을 말한다.\n가. 「재난 및 안전관리 기본법」 제3조제2호의 해외재난\n나. 전쟁이 발생하였거나 전쟁발생의 가능성이 매우 높은 긴박한 상황\n다. 내란 또는 폭동의 발생으로 해당 국가의 치안유지 기능 등이 극도로 마비되어 정상적으로 이루어지지 못하는 상황\n라. 「국민보호와 공공안전을 위한 테러방지법」 제2조제1호에 따른 테러가 발생하였거나 발생할 우려가 현저한 상황"⟩

/-- 제2조제4호다목. 정의 선언. -/
def «정의».«내» : LegalTerm .consularAssistance :=
  ⟨"내", "제2조제4호다목", "내란 또는 폭동의 발생으로 해당 국가의 치안유지 기능 등이 극도로 마비되어 정상적으로 이루어지지 못하는 상황"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«재외공관» : LegalTerm .consularAssistance :=
  ⟨"재외공관", "제2조제5호", "\"재외공관\"이란 「대한민국 재외공관 설치법」 제2조에 따른 대한민국 재외공관(재외공관이 설치되지 아니한 지역에서 영사 사무를 수행하는 사무소와 같은 법 제3조에 따른 분관 또는 출장소를 포함하고, 영사 사무를 수행하지 아니하거나 영사관할구역이 없는 재외공관은 제외한다)을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«주재국» : LegalTerm .consularAssistance :=
  ⟨"주재국", "제2조제6호", "\"주재국\"이란 재외공관이 설치된 국가를 의미하며, 해당 재외공관의 겸임국 및 관할지역을 포함한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«재외국민보호위원회» : Institution .consularAssistance :=
  ⟨"재외국민보호위원회", "제6조제1항", .required, "재외국민의 보호에 관한 사항을 심의하기 위하여 외교부장관 소속으로 재외국민보호위원회(이하 \"위원회\"라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제21조제4항. 금융정보등 요청과 제공에 이용하는 통신망 및 예외. -/
abbrev channel (unavoidable requestedOnline providedOnline : Prop) : Prop :=
  ¬unavoidable → requestedOnline ∧ providedOnline

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제3항. 재외국민보호위원회 중 ‘20명 이내’. -/
abbrev bound6p3 (people : Nat) : Prop :=
  people ≤ 20

/-- 제7조제1항. 재외국민보호기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제2항. 재외국민보호기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제7조제3항. 재외국민보호기본계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual7p3 (years : Nat) : Prop :=
  years = 1

/-- 제16조제6항. 해외위난상황 발생 시의 영사조력 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조. 영사조력 제공의 거부 및 중단 중 각 호의 결합(어느 하나). -/
abbrev anyItem18 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조제1항. 자료 제공의 요청 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation20p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제20조제2항. 자료 제공의 요청 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation20p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제23조. 벌칙 중 ‘5년 이하’. -/
abbrev bound23 (years : Nat) : Prop :=
  years ≤ 5

/-- 제23조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount23 (won : Nat) : Prop :=
  won ≤ 50000000

end KoreanLaw.ConsularAssistance
