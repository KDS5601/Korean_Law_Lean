import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 만화진흥에 관한 법률 -/

namespace KoreanLaw.Comics

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«만화» : LegalTerm .comics :=
  ⟨"만화", "제2조제1호", "“만화”란 하나 이상의 구획된 공간에 실물 또는 상상의 세계를 가공하여 그림 또는 그림 및 문자를 통하여 표현한 저작물로서 유무형의 매체(디지털매체를 포함한다)에 그려진 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«한국만화» : LegalTerm .comics :=
  ⟨"한국만화", "제2조제2호", "“한국만화”란 대한민국 국민이 창작하고 국내에 주된 사업소를 둔 만화사업자(법인을 포함한다)가 제작한 만화 및 제13조에 따라 한국만화로 인정받은 만화를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«공동제작만화» : LegalTerm .comics :=
  ⟨"공동제작만화", "제2조제3호", "“공동제작만화”란 대한민국 국민인 만화가 또는 국내에 주된 사업소를 둔 만화사업자와 외국인 또는 국외에 주된 사업소를 둔 만화사업자가 공동으로 창작 또는 제작한 만화 중 문화체육관광부령으로 정하는 바에 따라 공동으로 창작 또는 제작한 것으로 인정되는 만화를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«출판만화» : LegalTerm .comics :=
  ⟨"출판만화", "제2조제4호", "“출판만화”란 출판물의 형태로 발간되는 만화를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«디지털만화» : LegalTerm .comics :=
  ⟨"디지털만화", "제2조제5호", "“디지털만화”란 종이 등 유형물에 그려진 만화를 디지털파일 형태로 가공ㆍ처리하고 이를 디스크 등의 디지털매체나 「정보통신망 이용촉진 및 정보보호 등에 관한 법률」 제2조제1항제1호에 따른 정보통신망(이하 “정보통신망”이라 한다)을 통하여 이용자에게 제공하는 만화를 말한다."⟩

/-- 제2조제5호의2. 정의 선언. -/
def «정의».«웹툰» : LegalTerm .comics :=
  ⟨"웹툰", "제2조제5호의2", "“웹툰”이란 정보통신망을 통하여 유통하기 위하여 정보통신망에서 제작된 만화를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«만화산업» : LegalTerm .comics :=
  ⟨"만화산업", "제2조제6호", "“만화산업”이란 만화 및 만화상품(만화를 이용하여 경제적 부가가치를 창출하는 유형ㆍ무형의 재화ㆍ서비스 및 그 복합체를 말한다. 이하 같다)의 창작ㆍ제작ㆍ배급ㆍ대여ㆍ판매ㆍ활용ㆍ수출ㆍ수입 등에 관련된 산업을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«만화사업자» : LegalTerm .comics :=
  ⟨"만화사업자", "제2조제7호", "“만화사업자”란 영리를 목적으로 만화를 기획ㆍ개발ㆍ제작ㆍ생산 또는 유통하거나 그 밖에 이에 관련된 서비스를 제공하는 자를 말한다."⟩

/-- 제3조의2제1항. 설치 선언. -/
def «설치».«만화진흥위원회» : Institution .comics :=
  ⟨"만화진흥위원회", "제3조의2제1항", .optional, "기본계획 및 시행계획의 수립ㆍ시행 등 만화 창작 및 만화산업의 진흥에 관한 주요사항의 자문을 위하여 문화체육관광부장관 소속으로 만화진흥위원회(이하 “위원회”라 한다)를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조의2제2항. 표준계약서 제·개정 시 관련 단체와 전문가 의견 청취. -/
abbrev consult (created revised groupsHeard expertsHeard : Prop) : Prop :=
  created ∨ revised → groupsHeard ∧ expertsHeard

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems3p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14 ∧ item15

/-- 제3조제3항. 기본계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual3p3 (years : Nat) : Prop :=
  years = 1

/-- 제3조의2제2항. 만화진흥위원회 중 ‘20명 이내’. -/
abbrev bound3s2p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제5조제3항. 만화가 및 전문인력의 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조제3항제2호. 만화가 및 전문인력의 양성 중 ‘1년 이상’. -/
abbrev bound5p3i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제13조의2제2항. 통계의 작성 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.Comics
