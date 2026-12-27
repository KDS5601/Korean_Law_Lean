import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 전통사찰의 보존 및 지원에 관한 법률 -/

namespace KoreanLaw.Temples

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«전통사찰» : LegalTerm .temples :=
  ⟨"전통사찰", "제2조제1호", "“전통사찰”이란 불교 신앙의 대상으로서의 형상(形象)을 봉안(奉安)하고 승려가 수행(修行)하며 신도를 교화하기 위한 시설 및 공간으로서 제4조에 따라 등록된 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«주지» : LegalTerm .temples :=
  ⟨"주지", "제2조제2호", "“주지”란 전통사찰의 대표자로서 사찰의 운영 및 재산을 관리하고 전통사찰의 보존ㆍ발전ㆍ계승을 관장하는 승려를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«전통사찰보존지» : LegalTerm .temples :=
  ⟨"전통사찰보존지", "제2조제3호", "“전통사찰보존지”란 불교의 의식(儀式), 승려의 수행 및 생활과 신도의 교화를 위하여 사찰에 속하는 토지로서 다음 각 목의 토지를 말한다.\n가. 사찰 소유의 건조물[건물, 입목(立木), 대나무, 그 밖의 지상물(地上物)을 포함한다. 이하 같다]이 정착되어 있는 토지 및 이와 연결된 그 부속 토지\n나. 참배로(參拜路)로 사용되는 토지\n다. 불교의식 행사를 위하여 사용되는 토지[불공용(佛供用)ㆍ수도용(修道用) 토지를 포함한다]\n라. 사찰 소유의 정원ㆍ산림ㆍ경작지 및 초지\n마. 사찰의 존엄 또는 경관의 보존을 위하여 사용되는 사찰 소유의 토지\n바. 역사나 기록 등에 의하여 해당 사찰과 밀접한 연고가 있다고 인정되는 토지로서 그 사찰의 관리에 속하는 토지\n사. 사찰 소유의 건조물과 가목부터 바목까지의 규정에 따른 토지의 재해방지를 위하여 사용되는 토지"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«문화유산» : LegalTerm .temples :=
  ⟨"문화유산", "제2조제4호", "“문화유산”이란 전통사찰에 속한 불교건축, 불교조각, 불교회화, 불교공예, 경전, 그 밖의 문서 등의 유형문화유산과 불교의례, 불교예능, 세시풍속, 전통문화행사 등 무형문화유산을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«동산» : LegalTerm .temples :=
  ⟨"동산", "제2조제5호", "“동산”이란 사찰에 있는 불상ㆍ화상(畵像)ㆍ석물(石物)ㆍ고문서ㆍ고서화ㆍ종류(鐘類)ㆍ경전, 그 밖에 사찰에 속하는 재산으로서 유서(由緖)가 있거나 학예, 기예(技藝) 또는 고고(考古) 자료로 인정되는 것으로 제작되거나 작성된 지 50년 이상 지난 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«부동산» : LegalTerm .temples :=
  ⟨"부동산", "제2조제6호", "“부동산”이란 사찰에 속하는 대지ㆍ전답ㆍ임야 및 건조물을 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«전통사찰보존위원회» : Institution .temples :=
  ⟨"전통사찰보존위원회", "제7조제1항", .required, "전통사찰 보존에 대한 다음 각 호의 사항을 심의하기 위하여 시ㆍ도지사 소속으로 전통사찰보존위원회를 둔다.\n1. 제5조제1항에 따른 전통사찰 지정의 해제 신청\n2. 제6조에 따른 전통사찰보존구역의 지정과 변경 및 해제\n3. 제10조에 따른 전통사찰 역사문화보존구역의 지정과 변경ㆍ해제 및 사업계획의 조정ㆍ보완의 권고\n4. 그 밖에 전통사찰의 보존에 관한 사항으로서 위원장이 회의에 부치는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제2항. 전통사찰보존위원회 구성ㆍ호선과 전문가 위촉. -/
abbrev boardSelection (electedFromMembers governorAppointsExperts : Prop) (members chairs : Nat) :
    Prop :=
  (chairs = 1 ∧ chairs ≤ members ∧ members ≤ 9) ∧ (electedFromMembers ∧ governorAppointsExperts)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제5호. ‘동산’의 정의 중 ‘50년 이상’. -/
abbrev bound2i5 (years : Nat) : Prop :=
  years ≥ 50

/-- 제4조제2항. 전통사찰의 지정 및 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제7조제2항. 전통사찰보존위원회 중 ‘9명 이내’. -/
abbrev bound7p2 (people : Nat) : Prop :=
  people ≤ 9

/-- 제9조의2제1항. 전통사찰보존지에서의 행위 허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조의2제3항. 전통사찰보존지에서의 행위 허가 중 ‘15일 이내’. -/
abbrev bound9s2p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제9조의3제1항. 허가 기준 및 허가 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조의3제2항. 허가 기준 및 허가 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s3p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조의3제1항. 전통사찰 내 건축물 사용승인에 대한 특례 중 각 호의 결합(모두). -/
abbrev allItems10s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제15조의2. 통지 사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem21 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount21 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.Temples
