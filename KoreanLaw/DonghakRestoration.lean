import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 동학농민혁명 참여자 등의 명예회복에 관한 특별법 -/

namespace KoreanLaw.DonghakRestoration

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«동학농민혁명 참여자» : LegalTerm .donghakRestoration :=
  ⟨"동학농민혁명 참여자", "제2조제1호", "\"동학농민혁명 참여자\"란 1894년 3월에 봉건체제를 개혁하기 위하여 1차로 봉기하고, 같은 해 9월에 일제의 침략으로부터 국권을 수호하기 위하여 2차로 봉기하여 항일무장투쟁을 전개한 농민 중심의 혁명 참여자를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«유족» : LegalTerm .donghakRestoration :=
  ⟨"유족", "제2조제2호", "\"유족\"이란 동학농민혁명 참여자의 자녀ㆍ손자녀(孫子女) 및 증손자녀ㆍ고손자녀를 말한다."⟩

/-- 제3조제1항. 설치 선언. -/
def «설치».«동학농민혁명 참여자 명예회복 심의위원회» : Institution .donghakRestoration :=
  ⟨"동학농민혁명 참여자 명예회복 심의위원회", "제3조제1항", .required, "동학농민혁명 참여자와 그 유족 여부의 결정 및 등록에 관한 사항을 심의ㆍ의결하기 위하여 문화체육관광부장관 소속으로 동학농민혁명 참여자 명예회복 심의위원회(이하 \"위원회\"라 한다)를 둔다."⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«동학농민혁명 기념재단» : Institution .donghakRestoration :=
  ⟨"동학농민혁명 기념재단", "제9조제1항", .required, "동학농민혁명 관련 기념사업을 추진하기 위하여 문화체육관광부의 인가를 받아 동학농민혁명 기념재단(이하 \"기념재단\"이라 한다)을 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제3항. 동학농민혁명 관련 위원회의 위원장 포함 정원과 문화체육관광부장관의 위원 중 위원장 임명. -/
abbrev composition (chairAmongMembers ministerAppointedChair : Prop) (chairs members : Nat) : Prop
    :=
  chairs = 1 ∧ chairs ≤ members ∧ members ≤ 9 ∧ chairAmongMembers ∧ ministerAppointedChair

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제3항. 동학농민혁명 참여자 명예회복 심의위원회 중 ‘9명 이내’. -/
abbrev bound3p3 (people : Nat) : Prop :=
  people ≤ 9

/-- 제4조. 위원의 해임 및 해촉 중 각 호의 결합(어느 하나). -/
abbrev anyItem4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

end KoreanLaw.DonghakRestoration
