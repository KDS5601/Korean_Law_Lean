import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 장애인기업활동 촉진법 -/

namespace KoreanLaw.DisabilityEnterprises

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«장애인» : LegalTerm .disabilityEnterprises :=
  ⟨"장애인", "제2조제1호", "\"장애인\"이란 다음 각 목의 어느 하나에 해당하는 사람을 말한다.\n가. 「장애인복지법」 제32조에 따른 장애인등록증을 발급받은 사람\n나. 「국가유공자 등 예우 및 지원에 관한 법률」 제6조의4에 따른 상이등급 중 어느 하나에 해당한다는 판정을 받은 사람"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«장애인기업» : LegalTerm .disabilityEnterprises :=
  ⟨"장애인기업", "제2조제2호", "\"장애인기업\"이란 「중소기업기본법」 제2조에 따른 중소기업 중 다음 각 목의 요건을 모두 갖춘 기업을 말한다.\n가. 장애인이 소유하거나 경영하는 기업으로서 대통령령으로 정하는 기준에 해당하는 기업\n나. 해당 기업에 고용된 상시근로자 총수 중 장애인의 비율(이하 이 조에서 \"장애인고용비율\"이라 한다)이 100분의 30 이상으로서 대통령령으로 정하는 비율 이상인 기업. 다만, 「중소기업기본법」 제2조제2항에 따른 소기업에 대하여는 장애인고용비율을 적용하지 아니한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«장애경제인» : LegalTerm .disabilityEnterprises :=
  ⟨"장애경제인", "제2조제3호", "\"장애경제인\"이란 장애인기업의 대표자와 임원으로서 그 기업의 최고의사 결정에 참여하는 장애인을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«공공기관» : LegalTerm .disabilityEnterprises :=
  ⟨"공공기관", "제2조제4호", "\"공공기관\"이란 「중소기업제품 구매촉진 및 판로지원에 관한 법률」 제2조제2호에 따른 공공기관을 말한다."⟩

/-- 제11조제1항. 설치 선언. -/
def «설치».«한국장애경제인협회» : Institution .disabilityEnterprises :=
  ⟨"한국장애경제인협회", "제11조제1항", .required, "장애경제인의 공동이익 증진과 건전한 발전을 도모하고 장애인의 기업활동 촉진 업무를 효율적으로 수행하게 하기 위하여 한국장애경제인협회(이하 \"협회\"라 한다)를 설립한다."⟩

/-- 제13조제1항. 설치 선언. -/
def «설치».«장애인기업종합지원센터» : Institution .disabilityEnterprises :=
  ⟨"장애인기업종합지원센터", "제13조제1항", .optional, "협회는 장애인의 창업과 장애인기업의 활동을 적극적으로 촉진하기 위하여 정보ㆍ기술ㆍ교육ㆍ훈련ㆍ연수ㆍ상담ㆍ연구조사 및 보증추천 등의 서비스를 제공할 수 있는 장애인기업종합지원센터(이하 \"지원센터\"라 한다)를 설치할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 장애인기업활동촉진에 관한 기본계획 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 장애인기업활동촉진에 관한 기본계획 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제5조제3항. 장애인기업활동촉진에 관한 기본계획 등 중 ‘매년’의 주기. -/
abbrev annual5p3 (years : Nat) : Prop :=
  years = 1

/-- 제7조제1항. 실태조사 및 통계작성 중 ‘매년’의 주기. -/
abbrev annual7p1 (years : Nat) : Prop :=
  years = 1

/-- 제7조제4항. 실태조사 및 통계작성 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제18조의2제2항. 장애인기업의 확인 등 중 ‘3년 이내’. -/
abbrev bound18s2p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제18조의2제3항. 장애인기업의 확인 등 중 ‘3년 이내’. -/
abbrev bound18s2p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제18조의3제1항. 장애인기업의 확인 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s3p1 (item1 item2 item2s2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4

/-- 제20조. 벌칙 중 ‘3년 이하’. -/
abbrev bound20 (years : Nat) : Prop :=
  years ≤ 3

/-- 제20조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount20 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제20조의2. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare20s2 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제21조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제21조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount21p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.DisabilityEnterprises
