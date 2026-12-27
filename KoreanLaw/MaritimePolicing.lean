import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 해양경비법 -/

namespace KoreanLaw.MaritimePolicing

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«해양경비» : LegalTerm .maritimePolicing :=
  ⟨"해양경비", "제2조제1호", "“해양경비”란 해양경찰청장이 경비수역에서 해양주권의 수호를 목적으로 행하는 해양안보 및 해양치안의 확보, 해양수산자원 및 해양시설의 보호를 위한 경찰권의 행사를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«경비수역» : LegalTerm .maritimePolicing :=
  ⟨"경비수역", "제2조제2호", "“경비수역”이란 대한민국의 법령과 국제법에 따라 대한민국의 권리가 미치는 수역으로서 연안수역, 근해수역 및 원해수역을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«연안수역» : LegalTerm .maritimePolicing :=
  ⟨"연안수역", "제2조제3호", "“연안수역”이란 「영해 및 접속수역법」 제1조 및 제3조에 따른 영해 및 내수(「내수면어업법」 제2조제1호에 따른 내수면은 제외한다)를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«근해수역» : LegalTerm .maritimePolicing :=
  ⟨"근해수역", "제2조제4호", "“근해수역”이란 「영해 및 접속수역법」 제3조의2에 따른 접속수역을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«원해수역» : LegalTerm .maritimePolicing :=
  ⟨"원해수역", "제2조제5호", "“원해수역”이란 「해양수산발전 기본법」 제3조제1호에 따른 해양 중 연안수역과 근해수역을 제외한 수역을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«해양수산자원» : LegalTerm .maritimePolicing :=
  ⟨"해양수산자원", "제2조제6호", "“해양수산자원”이란 「해양수산발전 기본법」 제3조제2호에 따른 해양수산자원을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«해양시설» : LegalTerm .maritimePolicing :=
  ⟨"해양시설", "제2조제7호", "“해양시설”이란 「해양환경관리법」 제2조제17호에 따른 해양시설을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«경비세력» : LegalTerm .maritimePolicing :=
  ⟨"경비세력", "제2조제8호", "“경비세력”이란 해양경찰청장이 해양경비를 목적으로 투입하는 인력, 함정, 항공기 및 전기통신설비 등을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«해상검문검색» : LegalTerm .maritimePolicing :=
  ⟨"해상검문검색", "제2조제9호", "“해상검문검색”이란 해양경찰청장이 경비세력을 사용하여 경비수역에서 선박등을 대상으로 정선(停船) 요구, 승선(乘船), 질문, 사실 확인, 선체(船體) 수색이나 그 밖에 필요한 조치를 하는 것을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«선박등» : LegalTerm .maritimePolicing :=
  ⟨"선박등", "제2조제10호", "“선박등”이란 「선박법」 제1조의2제1항에 따른 선박(이하 “선박”이라 한다), 「수상레저안전법」 제2조제3호에 따른 수상레저기구, 「어선법」 제2조제1호에 따른 어선, 그 밖에 수상에서 사람이 탑승하여 이동 가능한 기구를 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«임해 중요시설» : LegalTerm .maritimePolicing :=
  ⟨"임해 중요시설", "제2조제11호", "“임해 중요시설”이란 바다와 인접하고 있는 공공기관, 공항, 항만, 발전소, 조선소 및 저유소(貯油所) 등 국민경제의 기간(基幹)이 되는 주요 산업시설로서 대통령령으로 정하는 시설을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«해양경비정보» : LegalTerm .maritimePolicing :=
  ⟨"해양경비정보", "제2조제12호", "“해양경비정보”란 해양경비 활동에 필요한 경비수역 내의 정보로서 다음 각 목의 어느 하나에 해당하는 정보를 말한다.\n가. 경비수역 및 경비세력 등에 관한 정보\n나. 선박등의 운항 및 보안ㆍ안전에 관한 정보(선박등의 위치, 입항ㆍ출항, 승선원 및 화물 등의 정보를 포함한다)\n다. 해양시설, 임해 중요시설 등의 보안ㆍ안전에 관한 정보\n라. 해양에서 수집한 영상ㆍ음성ㆍ음향ㆍ전기통신데이터 또는 이들의 조합으로 처리ㆍ가공ㆍ활용된 정보\n마. 수심ㆍ조류(潮流)ㆍ해양기상 등 해양 특성과 해저자원, 해양수산자원 등에 관한 정보\n바. 그 밖에 대통령령으로 정하는 정보\n사. 가목부터 바목까지의 정보를 결합ㆍ융합ㆍ분석ㆍ가공하여 생성된 정보"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제14조제4항. 제3항 조치 시 선장에 대한 고지 내용과 승선 불가 시 통신수단 이용 예외. -/
abbrev notice (idShown cannotBoard remoteId purpose reason destination : Prop) : Prop :=
  (idShown ∨ (cannotBoard ∧ remoteId)) ∧ purpose ∧ reason ∧ destination

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조. 적용 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제1항. 해양경비기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제2항. 해양경비기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제6조제4항. 해양경비기본계획의 수립 중 ‘매년’의 주기. -/
abbrev annual6p4 (years : Nat) : Prop :=
  years = 1

/-- 제7조. 해양경비 활동의 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem7 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제12조제1항. 해상검문검색 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item2s2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3

/-- 제13조. 추적ㆍ나포 중 각 호의 결합(어느 하나). -/
abbrev anyItem13 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제1항. 해상항행 보호조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제2항. 해상항행 보호조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제2항. 지원요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조의2제1항. 해양 대테러 계획의 수립 중 ‘5년마다’. -/
abbrev cycle16s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제16조의2제2항. 해양 대테러 계획의 수립 중 ‘매년’의 주기. -/
abbrev annual16s2p2 (years : Nat) : Prop :=
  years = 1

/-- 제17조제1항. 무기의 사용 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제2항. 무기의 사용 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제2항제3호. 무기의 사용 중 ‘3회 이상’. -/
abbrev bound17p2i3 (times : Nat) : Prop :=
  times ≥ 3

/-- 제18조제1항. 해양경찰장비 및 장구의 사용 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조. 협조요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation19 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제21조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound21p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제21조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제21조제2항. 벌칙 중 ‘6개월 이하’. -/
abbrev bound21p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제21조제2항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount21p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.MaritimePolicing
