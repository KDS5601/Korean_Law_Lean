import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국가자원안보 특별법 -/

namespace KoreanLaw.ResourceSecurity

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«핵심자원» : LegalTerm .resourceSecurity :=
  ⟨"핵심자원", "제2조제1호", "“핵심자원”이란 국민생활에 미치는 영향이 크거나 경제활동 또는 산업생산 등 국민경제적 파급효과가 큰 자원 등으로서 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 석유, 천연가스, 석탄, 우라늄, 수소, 그 밖의 에너지원으로서 산업통상부장관이 정하여 고시하는 자원\n나. 「광업법」 제3조제1호에 따른 광물 중 가목 외의 광물 및 그 광산물로서 산업통상부장관이 정하여 고시하는 광물 및 그 광산물(이하 “핵심광물”이라 한다)\n다. 재생에너지 설비(「재생에너지 개발ㆍ이용ㆍ보급 촉진법」 제2조제3호에 따른 재생에너지 설비를 말한다)의 소재ㆍ부품으로서 산업통상부장관이 정하여 고시하는 소재ㆍ부품"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«공급망» : LegalTerm .resourceSecurity :=
  ⟨"공급망", "제2조제2호", "“공급망”이란 핵심자원의 생산ㆍ수입ㆍ전환ㆍ가공ㆍ수송ㆍ저장ㆍ판매 등 국내외에서 핵심자원을 획득하고 중간 또는 최종 수요자에게 이르기까지의 모든 과정을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«자원안보» : LegalTerm .resourceSecurity :=
  ⟨"자원안보", "제2조제3호", "“자원안보”란 핵심자원의 가격 안정화와 중단 없는 공급이 이루어질 수 있도록 공급망의 안정적인 유지와 관리를 저해하는 요인에 대비하고, 그 요인에 대한 대응능력을 갖추어 국가의 안전보장과 국민경제 활동에 지장을 초래하지 아니하는 상태를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«자원안보위기» : LegalTerm .resourceSecurity :=
  ⟨"자원안보위기", "제2조제4호", "“자원안보위기”란 핵심자원을 안정적인 가격에 중단 없이 공급할 수 있는 능력이 제한되거나 공급망을 안정적으로 유지 및 관리할 수 없게 됨에 따라 국민생활, 경제활동 또는 산업생산에 심각한 지장이나 위해가 있어 국가가 긴급하게 대처할 필요가 있는 상황을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«공급기반시설» : LegalTerm .resourceSecurity :=
  ⟨"공급기반시설", "제2조제5호", "“공급기반시설”이란 핵심자원을 생산ㆍ수입ㆍ전환ㆍ가공ㆍ수송ㆍ저장 또는 판매하기 위하여 설치하는 시설을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«공급기관» : LegalTerm .resourceSecurity :=
  ⟨"공급기관", "제2조제6호", "“공급기관”이란 핵심자원을 생산ㆍ수입ㆍ전환ㆍ가공ㆍ수송ㆍ저장 또는 판매하는 업무를 수행하거나 공급기반시설을 설치ㆍ운영 또는 관리하는 기관, 단체 및 사업자를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«공공공급기관» : LegalTerm .resourceSecurity :=
  ⟨"공공공급기관", "제2조제7호", "“공공공급기관”이란 다음 각 목의 어느 하나에 해당하는 공급기관을 말한다.\n가. 국가 및 지방자치단체\n나. 「공공기관의 운영에 관한 법률」 제4조에 따른 공공기관\n다. 「지방공기업법」에 따른 지방공기업"⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«민간공급기관» : LegalTerm .resourceSecurity :=
  ⟨"민간공급기관", "제2조제8호", "“민간공급기관”이란 공공공급기관 외의 공급기관을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«재자원화» : LegalTerm .resourceSecurity :=
  ⟨"재자원화", "제2조제9호", "“재자원화”란 「환경친화적 산업구조로의 전환촉진에 관한 법률」 제2조제1호의2에 따른 재생자원으로부터 재생이용할 수 있는 상태로 만들어진 물질에서 핵심자원을 회수하여 산업의 원료 또는 에너지 등으로 이용하는 활동을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«수요기관» : LegalTerm .resourceSecurity :=
  ⟨"수요기관", "제2조제10호", "“수요기관”이란 핵심자원을 그 사업활동을 위하여 연료, 원료 또는 소재ㆍ부품으로 직접 사용하는 기관, 단체 및 사업자를 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«자원안보협의회» : Institution .resourceSecurity :=
  ⟨"자원안보협의회", "제6조제1항", .required, "자원안보에 관한 다음 각 호의 사항을 심의하기 위하여 산업통상부에 자원안보협의회(이하 “협의회”라 한다)를 둔다.\n1. 기본계획 및 시행계획에 관한 사항\n2. 자원안보와 관련된 기술ㆍ예산ㆍ자금ㆍ인력 등 규제ㆍ제도 개선을 위한 국가 전략ㆍ정책에 관한 사항\n3. 제10조에 따른 자원안보 진단ㆍ평가 및 제11조에 따른 공급망 점검ㆍ분석에 관한 사항\n4. 핵심자원의 지정 및 고시에 관한 사항\n5. 제15조에 따른 핵심자원의 비축의무 및 제16조에 따른 비축계획에 관한 사항\n6. 제18조에 따른 핵심자원의 재자원화 시책에 관한 사항\n7. 제21조에 따른 핵심공급기관의 지정ㆍ관리ㆍ해제에 관한 사항\n8. 제22조에 따른 핵심수요기관의 지정ㆍ관리ㆍ해제에 관한 사항\n9. 자원안보위기가 발생하거나 발생할 현저한 우려가 있는지에 관한 사항\n10. 이 법 또는 다른 법률에서 협의회의 심의를 거치도록 한 사항\n11. 그 밖에 자원안보와 관련된 주요 정책사항에 관한 것으로 위원장이 회의에 부치는 사항"⟩

/-- 제24조제1항. 설치 선언. -/
def «설치».«자원안보위기 대책본부» : Institution .resourceSecurity :=
  ⟨"자원안보위기 대책본부", "제24조제1항", .optional, "산업통상부장관은 자원안보위기가 발생하거나 발생할 현저한 우려가 있는 경우 자원안보위기에 대한 원인분석, 긴급대응 등 조치를 취하기 위하여 자원안보위기 대책본부(이하 “대책본부”라 한다)를 구성ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제2항. 산업통상부장관이 위원장인 협의회의 인원. -/
abbrev council (industryMinisterChairs : Prop) (members chairs : Nat) : Prop :=
  chairs = 1 ∧ chairs ≤ members ∧ members ≤ 20 ∧ industryMinisterChairs

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 자원안보기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 자원안보기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제6조제2항. 자원안보협의회의 기능 및 구성 중 ‘20명 이내’. -/
abbrev bound6p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제7조제3항. 전담기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제2항. 자원안보정보의 종합관리 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조. 관계 기관 등에 대한 협조 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조제2항. 핵심자원의 비축계획 중 각 호의 결합(모두). -/
abbrev allItems16p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제21조제2항. 핵심공급기관의 지정ㆍ관리 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제2항. 핵심수요기관의 지정ㆍ관리 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조. 비밀준수의 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem40 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제41조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem41 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제42조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제42조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound42p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제42조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount42p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제42조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제42조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound42p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제42조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount42p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제42조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제42조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound42p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제42조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount42p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제43조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare43 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제44조. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem44 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제44조. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount44 (won : Nat) : Prop :=
  won ≤ 20000000

end KoreanLaw.ResourceSecurity
