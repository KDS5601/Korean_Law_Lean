import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 직능인 경제활동 지원에 관한 법률 -/

namespace KoreanLaw.ProfessionalGroups

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«직능인» : LegalTerm .professionalGroups :=
  ⟨"직능인", "제2조제1호", "“직능인”이란 직업상 전문적인 직무수행 능력을 가지고 전문 직능분야에서 경제활동에 참여하고 있는 사람을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«직능단체» : LegalTerm .professionalGroups :=
  ⟨"직능단체", "제2조제2호", "“직능단체”란 각 전문 직능분야에서의 활동을 위하여 직능인으로 구성되어 있는 단체로서 대통령령으로 정하는 기준에 해당하는 단체를 말한다."⟩

/-- 제4조제1항. 설치 선언. -/
def «설치».«직능단체 연합회» : Institution .professionalGroups :=
  ⟨"직능단체 연합회", "제4조제1항", .optional, "직능인 및 직능단체의 공동 이익의 증진과 건전한 발전을 도모하고 직능인의 경제활동 촉진에 도움을 주기 위하여 직능단체 연합회(이하 “연합회”라 한다)를 설립할 수 있다."⟩

/-- 제6조. 설치 선언. -/
def «설치».«직능인종합지원센터» : Institution .professionalGroups :=
  ⟨"직능인종합지원센터", "제6조", .optional, "연합회는 직능인의 경제활동을 적극 촉진하기 위하여 각종 정보ㆍ교육ㆍ연수ㆍ상담 등의 서비스를 제공할 수 있는 직능인종합지원센터를 설치할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제3항. 직능단체 연합회 정관에 따른 주된 사무소와 필요시 지회·지부 설치 허용. -/
abbrev offices (headquartersInSeoul needed mayOpenBranches : Prop) : Prop :=
  headquartersInSeoul ∧ (needed → mayOpenBranches)

end KoreanLaw.ProfessionalGroups
