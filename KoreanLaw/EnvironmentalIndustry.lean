import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 환경기술 및 환경산업 지원법 -/

namespace KoreanLaw.EnvironmentalIndustry

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«환경기술» : LegalTerm .environmentalIndustry :=
  ⟨"환경기술", "제2조제1호", "“환경기술”이란 다음 각 목의 기술 또는 이를 응용하거나 활용하는 기술을 말한다.\n가. 「환경정책기본법」 제3조제4호에 따른 환경오염의 예방ㆍ저감ㆍ관리ㆍ처리ㆍ감시ㆍ측정 또는 분석에 관한 기술\n나. 「자연환경보전법」 제2조제2호에 따른 자연환경보전에 관한 기술\n다. 「생물다양성 보전 및 이용에 관한 법률」 제2조제5호에 따른 지속가능한 이용에 관한 기술\n라. 「기후변화대응 기술개발 촉진법」 제2조제6호에 따른 기후변화대응 기술\n마. 「순환경제사회 전환 촉진법」 제2조제6호에 따른 자원순환에 관한 기술\n바. 「물관리기술 발전 및 물산업 진흥에 관한 법률」 제2조제1호에 따른 물관리기술\n사. 「화학물질관리법」 제2조제7호에 따른 유해화학물질 관리에 관한 기술\n아. 그 밖에 환경영향평가 기술 등 환경의 보전과 관리에 필요한 기술로서 대통령령으로 정하는 기술"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«환경시설» : LegalTerm .environmentalIndustry :=
  ⟨"환경시설", "제2조제2호", "“환경시설”이란 환경오염물질 등으로 인한 자연환경 및 생활환경에 대한 위해를 사전에 예방 또는 감소하거나 환경오염물질의 적정한 처리 또는 폐기물 등의 재활용을 위한 시설ㆍ기계ㆍ기구, 그 밖의 물체로서 기후에너지환경부령으로 정하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«환경산업» : LegalTerm .environmentalIndustry :=
  ⟨"환경산업", "제2조제3호", "“환경산업”이란 환경의 관리ㆍ보전, 탄소중립 사회로의 이행과 녹색성장을 촉진하는 다음 각 목의 산업을 말한다.\n가. 환경오염물질 배출 등으로 인한 환경피해의 측정ㆍ예방ㆍ최소화ㆍ복구 등에 필요한 시설ㆍ장치 또는 서비스를 제공하는 산업\n나. 환경기술에 관한 서비스를 제공하는 산업\n다. 그 밖에 폐자원에 아이디어나 디자인 등을 더하여 새로운 방식으로 고부가가치를 창출하는 새활용 산업 등 환경의 관리ㆍ보전, 탄소중립 사회로의 이행과 녹색성장을 촉진하기 위한 산업으로서 대통령령으로 정하는 산업"⟩

/-- 제2조제3호의2. 정의 선언. -/
def «정의».«사업화» : LegalTerm .environmentalIndustry :=
  ⟨"사업화", "제2조제3호의2", "“사업화”란 개발된 환경기술을 이용하여 제품이나 서비스를 개발ㆍ생산 또는 공급ㆍ제공하거나 이 과정에서 관련된 환경기술을 향상시키는 활동을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«환경전문공사» : LegalTerm .environmentalIndustry :=
  ⟨"환경전문공사", "제2조제4호", "“환경전문공사”란 다음 각 목의 시설을 설계ㆍ시공하는 공사를 말한다.\n가. 「대기환경보전법」 제2조제12호에 따른 대기오염방지시설\n나. 「소음ㆍ진동관리법」 제2조제4호에 따른 소음ㆍ진동방지시설\n다. 「물환경보전법」 제2조제12호에 따른 수질오염방지시설"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«제품의 환경성» : LegalTerm .environmentalIndustry :=
  ⟨"제품의 환경성", "제2조제5호", "“제품의 환경성”이란 재료와 제품을 제조ㆍ소비ㆍ폐기하는 전 과정에서 오염물질이나 온실가스 등을 배출하는 정도 및 자원과 에너지를 소비하는 정도 등 환경에 미치는 영향력의 정도를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«표시» : LegalTerm .environmentalIndustry :=
  ⟨"표시", "제2조제6호", "“표시”란 제품의 용기ㆍ포장에 기재하는 문자ㆍ숫자 또는 도형을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«광고» : LegalTerm .environmentalIndustry :=
  ⟨"광고", "제2조제7호", "“광고”란 라디오ㆍ텔레비전ㆍ신문ㆍ잡지ㆍ음성ㆍ음향ㆍ영상ㆍ인터넷ㆍ인쇄물ㆍ간판, 그 밖의 방법에 의하여 제품에 대한 정보를 나타내거나 알리는 행위를 말한다."⟩

/-- 제11조제1항. 설치 선언. -/
def «설치».«환경산업협회» : Institution .environmentalIndustry :=
  ⟨"환경산업협회", "제11조제1항", .optional, "환경산업체는 환경산업의 건전한 발전을 위하여 기후에너지환경부장관의 허가를 받아 환경산업협회(이하 “협회”라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 환경기술 및 환경산업 육성계획의 수립. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

/-- 제16조의11제5항. 표시ㆍ광고 내용의 실증 등. 해당 자료요청을 받은 자의 이행 의무와 특별한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 환경기술 및 환경산업 육성계획의 수립 중 ‘5년마다’. -/
abbrev cycle3p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제1항. 환경기술개발사업의 추진 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제6조제2항. 환경산업의 육성 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제7조제6항. 신기술인증과 기술검증 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조의2제4항. 신기술인증 또는 기술검증의 표시방법과 우선 활용 등 중 ‘매년’의 주기. -/
abbrev annual7s2p4 (years : Nat) : Prop :=
  years = 1

/-- 제7조의3제2항. 신기술인증과 기술검증의 유효기간 중 ‘5년 이내’. -/
abbrev bound7s3p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제7조의3제2항. 신기술인증과 기술검증의 유효기간 중 ‘7년 이내’. -/
abbrev bound7s3p2n2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제7조의4제1항. 신기술인증이나 기술검증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조의6제5항. 우수환경산업체의 지정ㆍ지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s6p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조의2제2항. 환경기술 및 환경산업 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조의2제1항제2호. 녹색환경지원센터의 평가 및 지정취소 등 중 ‘5년마다’. -/
abbrev cycle10s2p1i2 (years : Nat) : Prop :=
  years = 5

/-- 제10조의2제6항. 녹색환경지원센터의 평가 및 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s2p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조의3제2항. 녹색경영기업금융지원시스템의 구축ㆍ운영 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10s3p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조의5제4항. 전담기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s5p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조의4제2항. 해외시장 진출 지원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s4p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조제2항. 환경전문공사업의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제4항. 환경전문공사업의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제15조제5항. 환경전문공사업의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p5 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제15조제5항. 환경전문공사업의 등록 중 ‘6개월 이내’. -/
abbrev bound15p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제15조제5항제1호. 환경전문공사업의 등록 중 ‘6개월 이내’. -/
abbrev bound15p5i1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제15조제5항제4호. 환경전문공사업의 등록 중 ‘2년 이내’. -/
abbrev bound15p5i4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제15조제5항제4호. 환경전문공사업의 등록 중 ‘2년 이상’. -/
abbrev bound15p5i4n2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제15조의2제5항. 과징금의 부과ㆍ징수 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s2p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조의2제5항. 과징금의 부과ㆍ징수 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15s2p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조의2제5항. 녹색기업의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s2p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조의3제1항. 녹색기업의 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조의4제2항. 환경컨설팅회사의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s4p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조의6제1항. 환경컨설팅회사의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s6p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제16조의6제1항제2호. 환경컨설팅회사의 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound16s6p1i2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제16조의6제1항제5호. 환경컨설팅회사의 등록취소 등 중 ‘1년 이내’. -/
abbrev bound16s6p1i5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제16조의6제1항제5호. 환경컨설팅회사의 등록취소 등 중 ‘1년 이상’. -/
abbrev bound16s6p1i5n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제16조의8제1항. 환경정보의 작성ㆍ공개 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s8p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조의11제3항. 표시ㆍ광고 내용의 실증 등 중 ‘15일 이내’. -/
abbrev bound16s11p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제18조제2항제2호. 환경성적표지의 인증 등 중 ‘2명 이상’. -/
abbrev bound18p2i2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제19조. 인증기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 item3 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제19조. 인증기관의 지정취소 등 중 ‘1년 이내’. -/
abbrev bound19 (years : Nat) : Prop :=
  years ≤ 1

/-- 제19조제2호. 인증기관의 지정취소 등 중 ‘1년 이상’. -/
abbrev bound19i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제22조의2제1항. 환경표지등의 인증 유효기간 중 ‘3년 이내’. -/
abbrev bound22s2p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제23조제1항. 환경표지등의 인증취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제23조제2항. 환경표지등의 인증취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조제5항. 환경표지등의 인증취소 중 ‘3년 이내’. -/
abbrev bound23p5 (years : Nat) : Prop :=
  years ≤ 3

/-- 제23조제5항. 환경표지등의 인증취소 중 ‘1년 이내’. -/
abbrev bound23p5n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제27조. 환경기술인력의 육성 중 ‘5년마다’. -/
abbrev cycle27 (years : Nat) : Prop :=
  years = 5

/-- 제28조제1항. 사후관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제2항. 사후관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조. 벌칙 적용 시의 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem32 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조. 포상 중 각 호의 결합(어느 하나). -/
abbrev anyItem33 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제34조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem34 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조. 벌칙 중 ‘3년 이하’. -/
abbrev bound34 (years : Nat) : Prop :=
  years ≤ 3

/-- 제34조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount34 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제35조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem35 (item1 item2 item3 item4 item4s2 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2

/-- 제35조. 벌칙 중 ‘2년 이하’. -/
abbrev bound35 (years : Nat) : Prop :=
  years ≤ 2

/-- 제35조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount35 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제36조. 벌칙 중 ‘1년 이하’. -/
abbrev bound36 (years : Nat) : Prop :=
  years ≤ 1

/-- 제36조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount36 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제38조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount38p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제38조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount38p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.EnvironmentalIndustry
