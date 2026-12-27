import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 스토킹범죄의 처벌 등에 관한 법률 -/

namespace KoreanLaw.Stalking

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«스토킹행위» : LegalTerm .stalking :=
  ⟨"스토킹행위", "제2조제1호", "\"스토킹행위\"란 상대방의 의사에 반(反)하여 정당한 이유 없이 다음 각 목의 어느 하나에 해당하는 행위를 하여 상대방에게 불안감 또는 공포심을 일으키는 것을 말한다.\n가. 상대방 또는 그의 동거인, 가족(이하 \"상대방등\"이라 한다)에게 접근하거나 따라다니거나 진로를 막아서는 행위\n나. 상대방등의 주거, 직장, 학교, 그 밖에 일상적으로 생활하는 장소(이하 \"주거등\"이라 한다) 또는 그 부근에서 기다리거나 지켜보는 행위\n다. 상대방등에게 우편ㆍ전화ㆍ팩스 또는「정보통신망 이용촉진 및 정보보호 등에 관한 법률」 제2조제1항제1호의 정보통신망(이하 \"정보통신망\"이라 한다)을 이용하여 물건이나 글ㆍ말ㆍ부호ㆍ음향ㆍ그림ㆍ영상ㆍ화상(이하 \"물건등\"이라 한다)을 도달하게 하거나 정보통신망을 이용하는 프로그램 또는 전화의 기능에 의하여 글ㆍ말ㆍ부호ㆍ음향ㆍ그림ㆍ영상ㆍ화상이 상대방등에게 나타나게 하는 행위\n라. 상대방등에게 직접 또는 제3자를 통하여 물건등을 도달하게 하거나 주거등 또는 그 부근에 물건등을 두는 행위\n마. 상대방등의 주거등 또는 그 부근에 놓여져 있는 물건등을 훼손하는 행위\n바. 다음의 어느 하나에 해당하는 상대방등의 정보를 정보통신망을 이용하여 제3자에게 제공하거나 배포 또는 게시하는 행위\n1) 「개인정보 보호법」 제2조제1호의 개인정보\n2) 「위치정보의 보호 및 이용 등에 관한 법률」 제2조제2호의 개인위치정보\n3) 1) 또는 2)의 정보를 편집ㆍ합성 또는 가공한 정보(해당 정보주체를 식별할 수 있는 경우로 한정한다)\n사. 정보통신망을 통하여 상대방등의 이름, 명칭, 사진, 영상 또는 신분에 관한 정보를 이용하여 자신이 상대방등인 것처럼 가장하는 행위"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«스토킹범죄» : LegalTerm .stalking :=
  ⟨"스토킹범죄", "제2조제2호", "\"스토킹범죄\"란 지속적 또는 반복적으로 스토킹행위를 하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«피해자» : LegalTerm .stalking :=
  ⟨"피해자", "제2조제3호", "\"피해자\"란 스토킹범죄로 직접적인 피해를 입은 사람을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«피해자등» : LegalTerm .stalking :=
  ⟨"피해자등", "제2조제4호", "\"피해자등\"이란 피해자 및 스토킹행위의 상대방을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 긴급응급조치의 승인 신청 중 ‘48시간 이내’. -/
abbrev bound5p2 (hours : Nat) : Prop :=
  hours ≤ 48

/-- 제7조제6항. 긴급응급조치의 변경 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제1항. 스토킹행위자에 대한 잠정조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item3s2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4

/-- 제12조제1항. 항고 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제2항. 항고 중 ‘7일 이내’. -/
abbrev bound12p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제13조제2항. 항고장의 제출 중 ‘3일 이내’. -/
abbrev bound13p2 (days : Nat) : Prop :=
  days ≤ 3

/-- 제17조의3제1항. 피해자등의 신원과 사생활 비밀 누설 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s3p1 (item1 item2 item3 item3s2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4

/-- 제17조의6제1항. 피해자보호명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s6p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조의6제1항. 피해자보호명령 중 ‘90일 이내’. -/
abbrev bound17s6p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제17조의9제1항. 국선보조인 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s9p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제1항. 스토킹범죄 중 ‘3년 이하’. -/
abbrev bound18p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제18조제1항. 스토킹범죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount18p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제18조제2항. 스토킹범죄 중 ‘5년 이하’. -/
abbrev bound18p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제18조제2항. 스토킹범죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount18p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제19조제4항제2호. 형벌과 수강명령 등의 병과 중 ‘6개월 이내’. -/
abbrev bound19p4i2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제20조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound20p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제20조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount20p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제20조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound20p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제20조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount20p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제20조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound20p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제20조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount20p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제20조제4항제1호. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount20p4i1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제20조제4항제2호. 벌칙 중 ‘1년 이하’. -/
abbrev bound20p4i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제20조제4항제2호. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount20p4i2 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.Stalking
