import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 첨단산업 인재혁신 특별법 -/

namespace KoreanLaw.AdvancedTalent

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«첨단산업» : LegalTerm .advancedTalent :=
  ⟨"첨단산업", "제2조제1호", "“첨단산업”이란 기존 산업을 혁신하거나 새로운 사회적ㆍ경제적 가치가 있어 시장성, 파급효과, 성장 잠재력과 국민경제의 발전에 대한 기여도가 높을 것으로 예상되는 산업으로서 다음 각 목의 어느 하나에 해당하는 산업을 말한다.\n가. 「국가첨단전략산업 경쟁력 강화 및 보호에 관한 특별조치법」 제2조제2호에 따른 국가첨단전략산업\n나. 「인적자원개발 기본법」 제7조제2항제2호가목의 첨단분야 중 같은 법에 따른 국가인적자원위원회가 산업통상부장관과 협의하여 지정하는 첨단분야\n다. 그 밖에 산업통상부장관이 대통령령으로 정하는 바에 따라 관계 중앙행정기관의 장과 협의하여 지정하는 산업"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«첨단산업인재» : LegalTerm .advancedTalent :=
  ⟨"첨단산업인재", "제2조제2호", "“첨단산업인재”란 첨단산업 분야에서 국가 및 지역의 경쟁력 강화에 필요한 지식ㆍ기술ㆍ역량 및 태도 등 능력과 품성을 갖춘 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«첨단산업 인재혁신» : LegalTerm .advancedTalent :=
  ⟨"첨단산업 인재혁신", "제2조제3호", "“첨단산업 인재혁신”이란 국가ㆍ지방자치단체ㆍ교육기관ㆍ연구기관ㆍ기업 등이 첨단산업의 혁신을 통하여 새로운 가치를 창출하도록 관련 인재를 양성ㆍ활용ㆍ관리하여 나가는 일련의 과정을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«교육기관등» : LegalTerm .advancedTalent :=
  ⟨"교육기관등", "제2조제4호", "“교육기관등”이란 산업계가 주도적으로 필요한 인재를 양성하기 위하여 설치ㆍ운영하는 다음 각 목의 첨단산업 분야 교육기관 등을 말한다.\n가. 제4조에 따른 사내대학원형태의 평생교육시설 또는 「평생교육법」 제32조에 따른 사내대학형태의 평생교육시설\n나. 제5조에 따른 기업인재개발기관등\n다. 제7조에 따른 첨단산업아카데미\n라. 제8조에 따른 인재혁신전문기업\n마. 「국가첨단전략산업 경쟁력 강화 및 보호에 관한 특별조치법」 제36조에 따른 계약학과등\n바. 「국가첨단전략산업 경쟁력 강화 및 보호에 관한 특별조치법」 제37조에 따른 특성화대학등\n사. 그 밖에 첨단산업인재 교육과정을 운영하는 기관 또는 기업으로서 대통령령으로 정하는 기관 또는 기업"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«해외인재» : LegalTerm .advancedTalent :=
  ⟨"해외인재", "제2조제5호", "“해외인재”란 다음 각 목의 자로서 대통령령으로 정하는 요건을 갖춘 사람을 말한다.\n가. 첨단산업 분야의 국내 기업에 재직하고 있거나 취업을 희망하는 외국인\n나. 첨단산업 분야의 국내 교육기관에 재학 중인 자로서 취업이 가능한 외국인\n다. 첨단산업 분야의 해외 기업에 재직 중이거나 해외 교육기관에 재학 중인 자로서 취업이 가능한 내국인"⟩

/-- 제14조제1항. 설치 선언. -/
def «설치».«인재혁신센터» : Institution .advancedTalent :=
  ⟨"인재혁신센터", "제14조제1항", .required, "첨단산업 분야의 인재혁신 활성화를 위하여 「공공기관의 운영에 관한 법률」 제4조에 따른 공공기관(이하 “공공기관”이라 한다) 중 대통령령으로 정하는 공공기관에 첨단산업 인재혁신센터(이하 “인재혁신센터”라 한다)를 둔다."⟩

/-- 제18조제1항. 설치 선언. -/
def «설치».«인재혁신협의체» : Institution .advancedTalent :=
  ⟨"인재혁신협의체", "제18조제1항", .optional, "다음 각 호의 업무를 추진하기 위하여 사업자, 사업자단체(사업자들이 「민법」 제32조에 따라 비영리법인으로 설립한 단체를 말한다), 교육훈련기관, 연구기관 또는 노동조합 등은 업종별 첨단산업 인재혁신협의체(이하 “인재혁신협의체”라 한다)를 구성ㆍ운영할 수 있다.\n1. 업종별 인력 수급 및 교육훈련의 수요와 공급에 관한 분석\n2. 업종별 자격 및 직무능력에 관한 기준 개발의 제안\n3. 업종별 첨단산업인재의 활용방안 개발의 제안\n4. 업종별 교육과정 개발의 제안\n5. 자율규약의 관리(자율규약 당사자들이 동의한 경우로 한정한다)\n6. 교육기관등의 교육과정 개발ㆍ운영에 대한 산업계의 의견 반영\n7. 첨단산업 인재혁신 정책 및 사업 제안"⟩

/-- 제29조제1항. 설치 선언. -/
def «설치».«해외인재유치센터» : Institution .advancedTalent :=
  ⟨"해외인재유치센터", "제29조제1항", .required, "해외인재 유치와 관련된 홍보ㆍ안내ㆍ조사ㆍ연구와 민원사무의 처리 및 대행 등 지원업무를 종합적으로 수행하기 위하여 「대한무역투자진흥공사법」에 따른 대한무역투자진흥공사에 해외인재유치센터(이하 “해외인재유치센터”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제2항. 기업인재개발기관등 지정 취소 후 신청 제한. -/
abbrev restriction (coveredRevocation withinOneYear mayApply : Prop) : Prop :=
  coveredRevocation ∧ withinOneYear → ¬mayApply

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제5항. 기업인재개발기관등의 지정 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제1항. 기업인재개발기관등의 지정 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제6조제1항제5호. 기업인재개발기관등의 지정 취소 중 ‘1년 이내’. -/
abbrev bound6p1i5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제7조제5항. 첨단산업아카데미의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제1항. 인재혁신전문기업의 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제8조제3항. 인재혁신전문기업의 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제4항. 인재혁신전문기업의 등록 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제19조제2항. 인력수급분석 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation19p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제20조제1항. 첨단산업인재 위기업종의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제1항. 첨단산업 청년ㆍ여성인재의 양성ㆍ활용 중 ‘매년’의 주기. -/
abbrev annual23p1 (years : Nat) : Prop :=
  years = 1

/-- 제23조제2항. 첨단산업 청년ㆍ여성인재의 양성ㆍ활용 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation23p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제36조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem36 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조. 벌칙 중 ‘3년 이하’. -/
abbrev bound37 (years : Nat) : Prop :=
  years ≤ 3

/-- 제37조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount37 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제38조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제38조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount38p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.AdvancedTalent
