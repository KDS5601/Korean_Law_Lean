import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 애니메이션산업 진흥에 관한 법률 -/

namespace KoreanLaw.Animation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«애니메이션» : LegalTerm .animation :=
  ⟨"애니메이션", "제2조제1호", "“애니메이션”이란 실물의 세계 또는 상상의 세계에 존재하는 스스로 움직이지 않는 피사체를 2D, 3D, CG, 스톱모션 등 다양한 기법과 매체를 이용하여 가공함으로써 움직이는 이미지로 창출하는 영상을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«애니메이션산업» : LegalTerm .animation :=
  ⟨"애니메이션산업", "제2조제2호", "“애니메이션산업”이란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 애니메이션 및 애니메이션상품(애니메이션을 이용하여 경제적 부가가치를 창출하는 유형ㆍ무형의 재화ㆍ서비스 및 그 복합체를 말한다. 이하 같다)의 창작ㆍ기획ㆍ제작ㆍ활용ㆍ유통ㆍ배급ㆍ수출ㆍ수입 등과 이에 관련된 서비스를 하는 산업\n나. 애니메이션 및 애니메이션상품을 대상으로 하는 견본상품박람회, 무역상담회, 박람회 및 축제 등과 관련된 산업"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«한국애니메이션» : LegalTerm .animation :=
  ⟨"한국애니메이션", "제2조제3호", "“한국애니메이션”이란 국내에 주된 사업소를 둔 자(법인을 포함한다)가 제작한 애니메이션으로서 대통령령으로 정하는 기준에 따라 인정받은 애니메이션을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«공동제작애니메이션» : LegalTerm .animation :=
  ⟨"공동제작애니메이션", "제2조제4호", "“공동제작애니메이션”이란 한국애니메이션제작업자와 외국애니메이션제작업자가 공동으로 제작한 애니메이션 중 대통령령으로 정하는 바에 따라 인정받은 애니메이션을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«디지털애니메이션» : LegalTerm .animation :=
  ⟨"디지털애니메이션", "제2조제5호", "“디지털애니메이션”이란 애니메이션을 디지털파일 형태로 가공ㆍ처리하여 디스크 등의 디지털매체나 「정보통신망 이용촉진 및 정보보호 등에 관한 법률」 제2조제1항제1호에 따른 정보통신망(이하 “정보통신망”이라 한다)을 통하여 이용자에게 제공하는 애니메이션을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«애니메이션업자» : LegalTerm .animation :=
  ⟨"애니메이션업자", "제2조제6호", "“애니메이션업자”란 영리를 목적으로 하는 자로서 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 애니메이션제작업자: 애니메이션 제작을 업으로 하는 자\n나. 애니메이션수출입업자: 애니메이션 수입 또는 수출을 업으로 하는 자\n다. 애니메이션배급업자: 애니메이션 배급을 업으로 하는 자"⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«애니메이션근로자» : LegalTerm .animation :=
  ⟨"애니메이션근로자", "제2조제7호", "“애니메이션근로자”란 애니메이션산업에 종사하는 자로서 대통령령으로 정하는 자를 말한다."⟩

/-- 제16조제1항. 설치 선언. -/
def «설치».«애니메이션진흥위원회» : Institution .animation :=
  ⟨"애니메이션진흥위원회", "제16조제1항", .optional, "애니메이션산업 진흥에 관한 주요사항을 자문하기 위하여 문화체육관광부장관 소속으로 애니메이션진흥위원회(이하 “위원회”라 한다)를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제17조의2제1항. 제17조제1항 신고인의 폐업일부터 관할청에 대한 신고 기한. -/
abbrev closure (reportedBusiness closed notified : Prop) (days : Nat) : Prop :=
  reportedBusiness ∧ closed → notified ∧ days ≤ 30

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제2항. 기본계획 및 시행계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12

/-- 제4조제3항. 기본계획 및 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual4p3 (years : Nat) : Prop :=
  years = 1

/-- 제6조제3항. 전문인력의 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조제3항제2호. 전문인력의 양성 중 ‘1년 이상’. -/
abbrev bound6p3i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제9조제1항. 공정한 유통환경의 조성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제10조의2. 임금체불 등에 관한 제재 중 ‘2년 이내’. -/
abbrev bound10s2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제16조제3항. 애니메이션진흥위원회 중 ‘20명 이내’. -/
abbrev bound16p3 (people : Nat) : Prop :=
  people ≤ 20

/-- 제17조제2항. 애니메이션업자의 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제17조의2제1항. 애니메이션업의 폐업신고 및 직권말소 중 ‘30일 이내’. -/
abbrev bound17s2p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제19조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount19 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제20조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount20p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제20조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount20p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.Animation
