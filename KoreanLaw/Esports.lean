import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 이스포츠(전자스포츠) 진흥에 관한 법률 -/

namespace KoreanLaw.Esports

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«이스포츠» : LegalTerm .esports :=
  ⟨"이스포츠", "제2조제1호", "“이스포츠”란 「게임산업진흥에 관한 법률」 제2조제1호에 따른 게임물을 매개(媒介)로 하여 사람과 사람 간에 기록 또는 승부를 겨루는 경기 및 부대활동을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«전문 이스포츠» : LegalTerm .esports :=
  ⟨"전문 이스포츠", "제2조제2호", "“전문 이스포츠”란 이스포츠 선수들이 행하는 이스포츠 경기 활동을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«생활 이스포츠» : LegalTerm .esports :=
  ⟨"생활 이스포츠", "제2조제3호", "“생활 이스포츠”란 여가와 친목도모를 위하여 행하는 자발적이고 일상적인 이스포츠 활동을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«이스포츠산업» : LegalTerm .esports :=
  ⟨"이스포츠산업", "제2조제4호", "“이스포츠산업”이란 이스포츠와 관련된 재화와 서비스를 통하여 부가가치를 창출하는 산업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«이스포츠시설» : LegalTerm .esports :=
  ⟨"이스포츠시설", "제2조제5호", "“이스포츠시설”이란 이스포츠와 관련된 경기 및 관람, 중계 등의 부대활동을 할 수 있는 시설을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«이스포츠 선수» : LegalTerm .esports :=
  ⟨"이스포츠 선수", "제2조제6호", "“이스포츠 선수”란 이스포츠 단체의 정하여진 바에 따라 등록된 사람을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«이스포츠 단체» : LegalTerm .esports :=
  ⟨"이스포츠 단체", "제2조제7호", "“이스포츠 단체”란 이스포츠에 관한 활동이나 사업을 목적으로 설립된 법인이나 단체를 말한다."⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«이스포츠진흥자문위원회» : Institution .esports :=
  ⟨"이스포츠진흥자문위원회", "제9조제1항", .optional, "이스포츠 진흥에 관하여 문화체육관광부장관의 자문에 응하기 위하여 문화체육관광부장관 소속으로 이스포츠진흥자문위원회(이하 “위원회”라 한다)를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제2조. 제3호 생활 이스포츠 활동의 목적과 자발성·일상성. -/
abbrev recreational (esports leisure friendship voluntary routine : Prop) : Prop :=
  esports ∧ leisure ∧ friendship ∧ voluntary ∧ routine

/-- 제15조. 전문 이스포츠와 생활 이스포츠 양쪽의 육성 시책. -/
abbrev policies (professional recreationalPolicy : Prop) : Prop :=
  professional ∧ recreationalPolicy

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제2항. 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제7조제1항. 실태조사 중 ‘매년’의 주기. -/
abbrev annual7p1 (years : Nat) : Prop :=
  years = 1

/-- 제7조제2항. 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제5항. 자금지원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제1항. 이스포츠산업지원센터의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.Esports
