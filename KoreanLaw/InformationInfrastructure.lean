import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 정보통신기반 보호법 -/

namespace KoreanLaw.InformationInfrastructure

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«정보통신기반시설» : LegalTerm .informationInfrastructure :=
  ⟨"정보통신기반시설", "제2조제1호", "\"정보통신기반시설\"이라 함은 국가안전보장ㆍ행정ㆍ국방ㆍ치안ㆍ금융ㆍ통신ㆍ운송ㆍ에너지 등의 업무와 관련된 전자적 제어ㆍ관리시스템 및 「정보통신망 이용촉진 및 정보보호 등에 관한 법률」 제2조제1항제1호에 따른 정보통신망을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«전자적 침해행위» : LegalTerm .informationInfrastructure :=
  ⟨"전자적 침해행위", "제2조제2호", "\"전자적 침해행위\"란 다음 각 목의 방법으로 정보통신기반시설을 공격하는 행위를 말한다.\n가. 해킹, 컴퓨터바이러스, 논리ㆍ메일폭탄, 서비스거부 또는 고출력 전자기파 등의 방법\n나. 정상적인 보호ㆍ인증 절차를 우회하여 정보통신기반시설에 접근할 수 있도록 하는 프로그램이나 기술적 장치 등을 정보통신기반시설에 설치하는 방법"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«침해사고» : LegalTerm .informationInfrastructure :=
  ⟨"침해사고", "제2조제3호", "\"침해사고\"란 전자적 침해행위로 인하여 발생한 사태를 말한다."⟩

/-- 제3조제1항. 설치 선언. -/
def «설치».«정보통신기반보호위원회» : Institution .informationInfrastructure :=
  ⟨"정보통신기반보호위원회", "제3조제1항", .required, "제8조에 따라 지정된 주요정보통신기반시설(이하 \"주요정보통신기반시설\"이라 한다)의 보호에 관한 사항을 심의하기 위하여 국무총리 소속하에 정보통신기반보호위원회(이하 \"위원회\"라 한다)를 둔다."⟩

/-- 제3조제4항. 설치 선언. -/
def «설치».«실무위원회» : Institution .informationInfrastructure :=
  ⟨"실무위원회", "제3조제4항", .required, "위원회의 효율적인 운영을 위하여 위원회에 공공분야와 민간분야를 각각 담당하는 실무위원회를 둔다."⟩

/-- 제15조제1항. 설치 선언. -/
def «설치».«정보통신기반침해사고대책본부» : Institution .informationInfrastructure :=
  ⟨"정보통신기반침해사고대책본부", "제15조제1항", .optional, "위원회의 위원장은 주요정보통신기반시설에 대하여 침해사고가 광범위하게 발생한 경우 그에 필요한 응급대책, 기술지원 및 피해복구 등을 수행하기 위한 기간을 정하여 위원회에 정보통신기반침해사고대책본부(이하 \"대책본부\"라 한다)를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 정보통신기반보호위원회 중 ‘25인 이내’. -/
abbrev bound3p2 (people : Nat) : Prop :=
  people ≤ 25

/-- 제9조제2항. 취약점의 분석ㆍ평가 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제1항. 보호조치 명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조. 주요정보통신기반시설 침해행위 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem12 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제5항. 대책본부의 구성등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제27조. 비밀유지의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound28p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제28조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제29조. 벌칙 중 ‘5년 이하’. -/
abbrev bound29 (years : Nat) : Prop :=
  years ≤ 5

/-- 제29조. 벌칙 중 ‘10년 이하’. -/
abbrev bound29n2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제29조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount29 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제30조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조제1항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount30p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제30조제2항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount30p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제30조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount30p3 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.InformationInfrastructure
