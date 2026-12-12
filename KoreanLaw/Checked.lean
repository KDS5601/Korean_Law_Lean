import KoreanLaw
import KoreanLaw.DefinitionCheck

namespace KoreanLaw.Consistency

set_option maxHeartbeats 10000000 in
def definitions : DefinitionReport := checkLawDefinitions%

def checkAll : Report :=
  let report := scan (Code.all.map edition)
  { report with
    definitions := definitions.examined
    findings := report.findings ++ definitions.findings }

end KoreanLaw.Consistency
