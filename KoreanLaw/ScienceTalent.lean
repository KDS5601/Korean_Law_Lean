import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국가과학기술 경쟁력 강화를 위한 이공계지원 특별법 -/

namespace KoreanLaw.ScienceTalent

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«이공계인력» : LegalTerm .scienceTalent :=
  ⟨"이공계인력", "제2조제1호", "“이공계인력”이란 이학(理學)ㆍ공학(工學) 분야와 이와 관련되는 학제(學際) 간 융합 분야(이하 “이공계”라 한다)를 전공한 사람으로서 대통령령으로 정하는 사람을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«대학» : LegalTerm .scienceTalent :=
  ⟨"대학", "제2조제2호", "“대학”이란 다음 각 목의 학교 및 기관을 말한다.\n가. 「고등교육법」 제2조 각 호의 학교\n나. 「한국과학기술원법」에 따른 한국과학기술원, 「광주과학기술원법」에 따른 광주과학기술원, 「울산과학기술원법」에 따른 울산과학기술원 및 「대구경북과학기술원법」에 따른 대구경북과학기술원\n다. 「국민 평생 직업능력 개발법」 제2조제5호에 따른 기능대학"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«연구기관» : LegalTerm .scienceTalent :=
  ⟨"연구기관", "제2조제3호", "“연구기관”이란 다음 각 목의 연구기관을 말한다.\n가. 국가나 지방자치단체로부터 출연금(出捐金) 또는 보조금을 받는 연구기관(이하 “출연연구기관”이라 한다) 중 이공계 분야의 연구기관\n나. 「특정연구기관 육성법」 제2조에 따른 연구기관\n다. 연구인력, 시설 등 대통령령으로 정하는 기준을 충족하는 기업부설연구소\n라. 이공계 대학의 부설연구기관\n마. 국공립연구기관\n바. 「산업기술혁신 촉진법」 제42조에 따른 전문생산기술연구소"⟩

/-- 제22조제1항. 설치 선언. -/
def «설치».«이공계인력 중개센터» : Institution .scienceTalent :=
  ⟨"이공계인력 중개센터", "제22조제1항", .optional, "정부는 이공계인력의 취업 또는 재취업을 알선하기 위하여 특별시ㆍ광역시ㆍ도 또는 특별자치도에 이공계인력 중개센터를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제24조의2제3항. 연구인력의 육아기 근로시간 단축 요청에 대한 자녀 연령 또는 초등 학년 요건과 허용기간. -/
abbrev reducedHours (elementary requested permitted : Prop) (age grade months : Nat) : Prop :=
  (age ≤ 8 ∨ (elementary ∧ grade ≥ 1 ∧ grade ≤ 2)) ∧ requested → permitted ∧ months ≤ 36

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제3항. 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems4p3 (item1 item1s2 item1s3 item2 item3 item4 item5 item6 item6s2 item6s3 item6s4 item7 : Prop) : Prop :=
  item1 ∧ item1s2 ∧ item1s3 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item6s2 ∧ item6s3 ∧ item6s4 ∧ item7

/-- 제5조제2항. 연도별 시행계획 중 ‘매년’의 주기. -/
abbrev annual5p2 (years : Nat) : Prop :=
  years = 1

/-- 제9조의2제1항. 연구장려금의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제2항. 산ㆍ학ㆍ연의 연계 강화 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제2항. 공무원 임용의 확대를 위한 개선방안 수립 중 ‘매년’의 주기. -/
abbrev annual13p2 (years : Nat) : Prop :=
  years = 1

/-- 제20조제1항. 핵심 이공계인력에 대한 지원 등 중 ‘매년’의 주기. -/
abbrev annual20p1 (years : Nat) : Prop :=
  years = 1

/-- 제24조의2제3항. 일ㆍ생활 균형 중 ‘8세 이하’. -/
abbrev bound24s2p3 (age : Nat) : Prop :=
  age ≤ 8

/-- 제24조의2제3항. 일ㆍ생활 균형 중 ‘3년 이내’. -/
abbrev bound24s2p3n2 (years : Nat) : Prop :=
  years ≤ 3

end KoreanLaw.ScienceTalent
