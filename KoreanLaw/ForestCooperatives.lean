import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 산림조합법 -/

namespace KoreanLaw.ForestCooperatives

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«조합» : LegalTerm .forestCooperatives :=
  ⟨"조합", "제2조제1호", "“조합”이란 지역조합과 전문조합을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«지역조합» : LegalTerm .forestCooperatives :=
  ⟨"지역조합", "제2조제2호", "“지역조합”이란 이 법에 따라 설립된 지역산림조합을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«전문조합» : LegalTerm .forestCooperatives :=
  ⟨"전문조합", "제2조제3호", "“전문조합”이란 이 법에 따라 설립된 품목별ㆍ업종별 산림조합을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«중앙회» : LegalTerm .forestCooperatives :=
  ⟨"중앙회", "제2조제4호", "“중앙회”란 이 법에 따라 설립된 산림조합중앙회를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«산림» : LegalTerm .forestCooperatives :=
  ⟨"산림", "제2조제5호", "“산림”이란 「산림자원의 조성 및 관리에 관한 법률」 제2조제1호에 따른 산림을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«임산물» : LegalTerm .forestCooperatives :=
  ⟨"임산물", "제2조제6호", "“임산물”이란 「산림자원의 조성 및 관리에 관한 법률」 제2조제7호에 따른 임산물을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«산림소유자» : LegalTerm .forestCooperatives :=
  ⟨"산림소유자", "제2조제7호", "“산림소유자”란 정당한 권원에 의하여 산림을 소유하는 자를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«특수산림사업지구» : LegalTerm .forestCooperatives :=
  ⟨"특수산림사업지구", "제2조제8호", "“특수산림사업지구”란 「산림자원의 조성 및 관리에 관한 법률」 제28조에 따른 특수산림사업지구를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«임업» : LegalTerm .forestCooperatives :=
  ⟨"임업", "제2조제9호", "“임업”이란 「임업 및 산촌 진흥촉진에 관한 법률」 제2조제1호에 따른 임업과 산림용 종자ㆍ묘목 또는 균류(버섯종균을 포함한다. 이하 같다)의 생산업을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«임업인» : LegalTerm .forestCooperatives :=
  ⟨"임업인", "제2조제10호", "“임업인”이란 임업에 종사하는 자로서 대통령령으로 정하는 자를 말한다."⟩

/-- 제40조의3제1항. 설치 선언. -/
def «설치».«조합선거관리위원회» : Institution .forestCooperatives :=
  ⟨"조합선거관리위원회", "제40조의3제1항", .required, "조합은 임원선거를 공정하게 관리하기 위하여 대통령령으로 정하는 바에 따라 조합선거관리위원회를 구성ㆍ운영한다."⟩

/-- 제98조의2제1항. 설치 선언. -/
def «설치».«인사추천위원회» : Institution .forestCooperatives :=
  ⟨"인사추천위원회", "제98조의2제1항", .required, "중앙회에 다음 각 호의 사람을 추천하기 위하여 인사추천위원회를 둔다.\n1. 제103조제3항에 따라 선출되는 감사위원\n2. 제104조제2항에 따라 선출되는 사업대표이사\n3. 제104조제3항에 따라 선출되는 회원조합장이 아닌 이사\n4. 제119조제1항에 따라 선출되는 조합감사위원장\n5. 제119조제2항제1호에 따라 선출되는 조합감사위원"⟩

/-- 제103조제1항. 설치 선언. -/
def «설치».«감사위원회» : Institution .forestCooperatives :=
  ⟨"감사위원회", "제103조제1항", .required, "중앙회는 재산과 업무집행상황을 감사하기 위하여 감사위원회를 둔다."⟩

/-- 제112조제1항. 설치 선언. -/
def «설치».«전문조합협의회» : Institution .forestCooperatives :=
  ⟨"전문조합협의회", "제112조제1항", .optional, "중앙회는 지역조합 및 전문조합의 공동사업개발과 전문조합의 권익 증진을 위하여 전문조합협의회(이하 이 조에서 “협의회”라 한다)를 둘 수 있다."⟩

/-- 제118조제1항. 설치 선언. -/
def «설치».«조합감사위원회» : Institution .forestCooperatives :=
  ⟨"조합감사위원회", "제118조제1항", .required, "회원의 건전한 발전을 도모하기 위하여 회장 소속으로 회원의 업무를 지도ㆍ감사할 수 있는 조합감사위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제121조의2제1항. 설치 선언. -/
def «설치».«분쟁조정위원회» : Institution .forestCooperatives :=
  ⟨"분쟁조정위원회", "제121조의2제1항", .optional, "회장은 조합과 조합, 조합과 중앙회 상호간의 업무구역, 사업영역 등에 대한 분쟁을 자율적으로 조정하기 위하여 중앙회에 분쟁조정위원회를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제31조의6제2항. 총회 의사록 기재사항과 선출 조합원 기명날인 수. -/
abbrev minutes (proceedings outcome chairSignedAndSealed electedMembersSignedAndSealed : Prop)
    (signers : Nat) : Prop :=
  proceedings ∧ outcome ∧ chairSignedAndSealed ∧ 3 ≤ signers ∧ electedMembersSignedAndSealed

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제14조제1항. 설립인가 등 중 ‘30인 이상’. -/
abbrev bound14p1 (people : Nat) : Prop :=
  people ≥ 30

/-- 제14조제5항. 설립인가 등 중 ‘60일 이내’. -/
abbrev bound14p5 (days : Nat) : Prop :=
  days ≤ 60

/-- 제15조제1항. 정관기재사항 중 각 호의 결합(모두). -/
abbrev allItems15p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14 ∧ item15 ∧ item16 ∧ item17

/-- 제18조제1항. 조합원의 자격 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제2항. 가입 및 탈퇴 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제27조제1항. 제명 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조제2항. 의결취소의 청구 등 중 ‘1개월 이내’. -/
abbrev bound30p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제30조제2항. 의결취소의 청구 등 중 ‘3개월 이내’. -/
abbrev bound30p2n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제30조제2항. 의결취소의 청구 등 중 ‘100분의 5 이상’. -/
abbrev ratio30p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 5 * base

/-- 제31조제2항. 총회 중 ‘매년’의 주기. -/
abbrev annual31p2 (years : Nat) : Prop :=
  years = 1

/-- 제31조제4항. 총회 중 ‘3분의 2 이상’. -/
abbrev ratio31p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제31조의2제1항. 총회 의결의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조의2제2항제1호. 총회 의결의 특례 중 ‘3분의 2 이상’. -/
abbrev ratio31s2p2i1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제31조의2제2항제3호. 총회 의결의 특례 중 ‘2명 이상’. -/
abbrev bound31s2p2i3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제31조의3제1항. 총회의 소집청구 중 ‘100분의 10 이상’. -/
abbrev ratio31s3p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제31조의3제2항. 총회의 소집청구 중 ‘2주 이내’. -/
abbrev bound31s3p2 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제31조의3제3항. 총회의 소집청구 중 ‘5일 이내’. -/
abbrev bound31s3p3 (days : Nat) : Prop :=
  days ≤ 5

/-- 제31조의5제1항. 의결권의 제한 등 중 ‘3분의 2 이상’. -/
abbrev ratio31s5p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제31조의5제3항. 의결권의 제한 등 중 ‘100분의 3 이상’. -/
abbrev ratio31s5p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 3 * base

/-- 제31조의6제2항. 총회의 의사록 중 ‘3인 이상’. -/
abbrev bound31s6p2 (people : Nat) : Prop :=
  people ≥ 3

/-- 제33조제3항제9호. 이사회 중 ‘3분의 1 이상’. -/
abbrev ratio33p3i9 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제34조제1항. 운영평가자문회의의 구성ㆍ운영 중 ‘15명 이내’. -/
abbrev bound34p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제35조제1항. 임원의 정수 및 선출 중 ‘7명 이상 15명 이하’. -/
abbrev bound35p1 (people : Nat) : Prop :=
  people ≥ 7 ∧ people ≤ 15

/-- 제35조제1항. 임원의 정수 및 선출 중 ‘2분의 1 이상’. -/
abbrev ratio35p1 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제35조제2항. 임원의 정수 및 선출 중 ‘2명 이내’. -/
abbrev bound35p2 (people : Nat) : Prop :=
  people ≤ 2

/-- 제35조제4항. 임원의 정수 및 선출 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조제8항. 임원의 정수 및 선출 중 ‘1명 이상’. -/
abbrev bound35p8 (people : Nat) : Prop :=
  people ≥ 1

/-- 제35조제8항. 임원의 정수 및 선출 중 ‘1명 이상’. -/
abbrev bound35p8n2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제35조제8항. 임원의 정수 및 선출 중 ‘100분의 30 이상’. -/
abbrev ratio35p8 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 30 * base

/-- 제36조제3항. 임원의 직무 중 ‘60일 이상’. -/
abbrev bound36p3 (days : Nat) : Prop :=
  days ≥ 60

/-- 제39조제1항. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 item4 item5 item5s2 item6 item7 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제39조제1항제5호의2. 임원의 결격사유 중 ‘300만원 이상’(원 단위). -/
abbrev amount39p1i5s2 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제39조제1항제9호. 임원의 결격사유 중 ‘100만원 이상’(원 단위). -/
abbrev amount39p1i9 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제39조제1항제11호. 임원의 결격사유 중 ‘2년 이상’. -/
abbrev bound39p1i11 (years : Nat) : Prop :=
  years ≥ 2

/-- 제39조의2. 형의 분리 선고 중 각 호의 결합(어느 하나). -/
abbrev anyItem39s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조제1항. 선거운동의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제40조제9항. 선거운동의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p9 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조의2제2항. 기부행위의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem40s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제43조제1항. 임원의 해임 중 ‘5분의 1 이상’. -/
abbrev ratio43p1 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제43조제1항. 임원의 해임 중 ‘3분의 2 이상’. -/
abbrev ratio43p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제43조제2항. 임원의 해임 중 ‘3분의 1 이상’. -/
abbrev ratio43p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제43조제2항. 임원의 해임 중 ‘3분의 2 이상’. -/
abbrev ratio43p2n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제43조제3항. 임원의 해임 중 ‘3분의 1 이상’. -/
abbrev ratio43p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제44조. 「민법」ㆍ「상법」의 준용 중 ‘100분의 3 이상’. -/
abbrev ratio44 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 3 * base

/-- 제44조. 「민법」ㆍ「상법」의 준용 중 ‘100분의 1 이상’. -/
abbrev ratio44n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 1 * base

/-- 제44조. 「민법」ㆍ「상법」의 준용 중 ‘100분의 5 이상’. -/
abbrev ratio44n3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 5 * base

/-- 제55조의2제4항. 운영의 공개 중 ‘100분의 3 이상’. -/
abbrev ratio55s2p4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 3 * base

/-- 제55조의2제5항. 운영의 공개 중 ‘100분의 3 이상’. -/
abbrev ratio55s2p5 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 3 * base

/-- 제56조의2제1항. 법정적립금, 이월금 및 임의적립금 중 ‘100분의 10 이상’. -/
abbrev ratio56s2p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제56조의2제3항. 법정적립금, 이월금 및 임의적립금 중 ‘100분의 20 이상’. -/
abbrev ratio56s2p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 20 * base

/-- 제56조의5. 법정적립금의 사용 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem56s5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제58조제1항. 출자감소의 의결 중 ‘2주 이내’. -/
abbrev bound58p1 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제58조제2항. 출자감소의 의결 중 ‘1개월 이상’. -/
abbrev bound58p2 (months : Nat) : Prop :=
  months ≥ 1

/-- 제58조제3항. 출자감소의 의결 중 ‘2주 이내’. -/
abbrev bound58p3 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제60조의5제2항. 우선출자자총회 중 ‘3분의 2 이상’. -/
abbrev ratio60s5p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제61조제4항. 합병 중 ‘20명 이상’. -/
abbrev bound61p4 (people : Nat) : Prop :=
  people ≥ 20

/-- 제61조의2제2항. 합병에 따른 임원 임기에 관한 특례 중 ‘2년 미만’. -/
abbrev bound61s2p2 (years : Nat) : Prop :=
  years < 2

/-- 제67조. 해산 사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem67 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제75조제1항. 설립등기 중 ‘2주 이내’. -/
abbrev bound75p1 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제78조제2항. 변경등기 중 ‘3개월 이내’. -/
abbrev bound78p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제82조제1항. 청산인등기 중 ‘2주 이내’. -/
abbrev bound82p1 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제86조의4제2항. 회원의 자격 중 ‘100분의 50 미만’. -/
abbrev ratio86s4p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 50 * base

/-- 제86조의6제1항. 정관기재사항 중 각 호의 결합(모두). -/
abbrev allItems86s6p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제86조의7. 임원 중 ‘2명 이상’. -/
abbrev bound86s7 (people : Nat) : Prop :=
  people ≥ 2

/-- 제86조의7. 임원 중 ‘1명 이상’. -/
abbrev bound86s7n2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제86조의10제1항. 준용규정 중 ‘3분의 2 이상’. -/
abbrev ratio86s10p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제86조의10제1항. 준용규정 중 ‘3분의 2 이상’. -/
abbrev ratio86s10p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제86조의10제1항. 준용규정 중 ‘3분의 2 이상’. -/
abbrev ratio86s10p1n3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제86조의10제1항. 준용규정 중 ‘3분의 2 이상’. -/
abbrev ratio86s10p1n4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제89조제3항. 회원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem89p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제89조제3항. 회원 등 중 ‘60일 이내’. -/
abbrev bound89p3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제92조제1항. 정관기재사항 중 각 호의 결합(모두). -/
abbrev allItems92p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14 ∧ item15 ∧ item16 ∧ item17

/-- 제95조제3항. 총회 중 ‘매년’의 주기. -/
abbrev annual95p3 (years : Nat) : Prop :=
  years = 1

/-- 제98조제2항. 이사회 중 ‘2분의 1 이상’. -/
abbrev ratio98p2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제98조제3항제11호. 이사회 중 ‘3분의 1 이상’. -/
abbrev ratio98p3i11 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제100조제1항. 임원 중 ‘18명 이내’. -/
abbrev bound100p1 (people : Nat) : Prop :=
  people ≤ 18

/-- 제101조제4항. 회장의 직무 중 ‘30일 이상’. -/
abbrev bound101p4 (days : Nat) : Prop :=
  days ≥ 30

/-- 제104조의2제1항. 사업대표이사의 해임 중 ‘3분의 2 이상’. -/
abbrev ratio104s2p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제111조제3항. 사업의 공동운영 등 중 ‘100분의 20 이내’. -/
abbrev ratio111p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 20 * base

/-- 제115조. 결산 중 ‘2개월 이내’. -/
abbrev bound115 (months : Nat) : Prop :=
  months ≤ 2

/-- 제121조제1항. 회원에 대한 감사 등 중 ‘2년마다’. -/
abbrev cycle121p1 (years : Nat) : Prop :=
  years = 2

/-- 제121조제4항. 회원에 대한 감사 등 중 ‘2개월 이내’. -/
abbrev bound121p4 (months : Nat) : Prop :=
  months ≤ 2

/-- 제121조제5항. 회원에 대한 감사 등 중 ‘1개월 이내’. -/
abbrev bound121p5 (months : Nat) : Prop :=
  months ≤ 1

/-- 제122조. 준용규정 중 ‘100분의 10 이상’. -/
abbrev ratio122 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제122조. 준용규정 중 ‘100분의 10 이상’. -/
abbrev ratio122n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제125조제2항. 위법행위에 대한 행정처분 중 ‘6개월 이내’. -/
abbrev bound125p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제126조제1항. 경영지도 중 각 호의 결합(어느 하나). -/
abbrev anyItem126p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제126조제5항. 경영지도 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation126p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제127조제1항. 설립인가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem127p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제127조제1항제2호. 설립인가의 취소 등 중 ‘1년 이상’. -/
abbrev bound127p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제130조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound130p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제130조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount130p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제131조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem131 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제131조. 벌칙 중 ‘3년 이하’. -/
abbrev bound131 (years : Nat) : Prop :=
  years ≤ 3

/-- 제131조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount131 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제132조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem132p1 (item1 item2 item2s2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3

/-- 제132조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound132p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제132조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount132p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제132조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound132p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제132조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount132p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제132조제3항. 벌칙 중 ‘500만원 이상’(원 단위). -/
abbrev amount132p3 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제132조제3항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount132p3n2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제133조제1항. 선거범죄로 인한 당선무효 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem133p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제133조제1항제1호. 선거범죄로 인한 당선무효 등 중 ‘100만원 이상’(원 단위). -/
abbrev amount133p1i1 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제133조제1항제2호. 선거범죄로 인한 당선무효 등 중 ‘300만원 이상’(원 단위). -/
abbrev amount133p1i2 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제133조제2항. 선거범죄로 인한 당선무효 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem133p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제134조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount134p1 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제134조제2항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount134p2 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제134조제4항. 과태료 중 ‘10배 이상 50배 이하’. -/
abbrev bound134p4 (multiple : Nat) : Prop :=
  multiple ≥ 10 ∧ multiple ≤ 50

end KoreanLaw.ForestCooperatives
