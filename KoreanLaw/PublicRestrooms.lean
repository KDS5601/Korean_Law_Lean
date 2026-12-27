import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공중화장실 등에 관한 법률 -/

namespace KoreanLaw.PublicRestrooms

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«공중화장실» : LegalTerm .publicRestrooms :=
  ⟨"공중화장실", "제2조제1호", "“공중화장실”이란 공중(公衆)이 이용하도록 제공하기 위하여 국가, 지방자치단체, 법인 또는 개인이 설치하는 화장실을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«개방화장실» : LegalTerm .publicRestrooms :=
  ⟨"개방화장실", "제2조제2호", "“개방화장실”이란 공공기관의 시설물에 설치된 화장실 중 공중이 이용하도록 개방된 화장실 또는 제9조제2항에 따라 특별자치시장ㆍ특별자치도지사ㆍ시장ㆍ군수ㆍ구청장(구청장은 자치구의 구청장을 말하며, 이하 “시장ㆍ군수ㆍ구청장”이라 한다)이 지정한 화장실을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«이동화장실» : LegalTerm .publicRestrooms :=
  ⟨"이동화장실", "제2조제3호", "“이동화장실”이란 많은 사람이 모이는 행사 등에 일시적으로 이용하기 위하여 설치하는 화장실을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«간이화장실» : LegalTerm .publicRestrooms :=
  ⟨"간이화장실", "제2조제4호", "“간이화장실”이란 공중화장실을 설치하기 어려운 지역에 설치한 소규모의 화장실을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«유료화장실» : LegalTerm .publicRestrooms :=
  ⟨"유료화장실", "제2조제5호", "“유료화장실”이란 화장실의 설치ㆍ관리자가 이용자에게 이용료를 받을 수 있는 화장실을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«공공기관» : LegalTerm .publicRestrooms :=
  ⟨"공공기관", "제2조제6호", "“공공기관”이란 국가, 지방자치단체, 그 밖의 공공단체 중 대통령령으로 정하는 기관을 말한다."⟩

/-- 제15조제1항. 설치 선언. -/
def «설치».«공중화장실 운영 자문위원회» : Institution .publicRestrooms :=
  ⟨"공중화장실 운영 자문위원회", "제15조제1항", .optional, "공중화장실등의 설치ㆍ지정 또는 관리에 관한 다음 각 호의 사항에 관하여 시장ㆍ군수ㆍ구청장의 자문에 응하게 하기 위하여 시ㆍ군ㆍ구에 공중화장실 운영 자문위원회를 둘 수 있다.\n1. 공중화장실등의 수급계획 수립\n2. 공중화장실의 설치 또는 개방화장실의 지정\n3. 유료화장실, 이동화장실 및 간이화장실의 설치에 관한 사항\n3의2. 공중화장실등에서 발생하는 안전사고 등 예방에 관한 사항\n4. 그 밖에 공중화장실등의 운영ㆍ관리에 필요한 사항"⟩

/-- 제15조의2제1항. 설치 선언. -/
def «설치».«한국화장실협회» : Institution .publicRestrooms :=
  ⟨"한국화장실협회", "제15조의2제1항", .optional, "화장실과 관련된 사업을 경영하는 자, 화장실과 관련된 학술 및 연구 분야에 종사하는 사람, 그 밖에 대통령령으로 정하는 자는 화장실에 관한 조사ㆍ연구, 기술개발, 화장실 문화의 건전한 발전을 도모하기 위하여 한국화장실협회(이하 “협회”라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제11조제2항. 관할 시장·군수·구청장의 제1항 신고 수리 여부 통지. -/
abbrev notice (received informed : Prop) (daysFromReceipt : Nat) : Prop :=
  received → informed ∧ daysFromReceipt ≤ 10

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 적용 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17

/-- 제11조제2항. 유료화장실 중 ‘10일 이내’. -/
abbrev bound11p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제11조제4항. 유료화장실 중 ‘15일 이내’. -/
abbrev bound11p4 (days : Nat) : Prop :=
  days ≤ 15

/-- 제12조. 시설 점검 중 ‘2회 이상’. -/
abbrev bound12 (times : Nat) : Prop :=
  times ≥ 2

/-- 제21조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제21조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount21p2 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제21조제3항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount21p3 (won : Nat) : Prop :=
  won ≤ 500000

end KoreanLaw.PublicRestrooms
