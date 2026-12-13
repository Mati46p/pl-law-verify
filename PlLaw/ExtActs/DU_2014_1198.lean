import PlLaw.Ext

/-! DU/2014/1198: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_1198
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/685" => .uchylony
  | "DU/2003/2217" => .uchylony
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/595" => .uchylony
  | "DU/2004/1800" => .uchylony
  | "DU/2004/2572" => .uchylony
  | "DU/2005/1365" => .uchylony
  | "DU/2006/1354" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2010/615" => .uchylony
  | "DU/2010/616" => .obowiazujacy
  | "DU/2010/617" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2010/619" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2011/455" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/721" => .uchylony
  | "DU/2011/814" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2012/1228" => .uchylony
  | "DU/2012/461" => .uchylony
  | "DU/2012/572" => .uchylony
  | "DU/2012/591" => .uchylony
  | "DU/2012/592" => .uchylony
  | "DU/2012/90" => .uchylony
  | "DU/2012/951" => .obowiazujacy
  | "DU/2013/135" => .uchylony
  | "DU/2013/1456" => .uchylony
  | "DU/2013/2" => .obowiazujacy
  | "DU/2013/675" => .obowiazujacy
  | "DU/2014/1026" => .uchylony
  | "DU/2014/1027" => .uchylony
  | "DU/2014/1161" => .obowiazujacy
  | "DU/2014/191" => .uchylony
  | "DU/2014/243" => .uchylony
  | "DU/2014/827" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨328, "DU/1982/19"⟩, ⟨334, "DU/1991/425"⟩, ⟨366, "DU/1994/163"⟩, ⟨367, "DU/1997/776"⟩, ⟨395, "DU/2003/2255"⟩, ⟨396, "DU/2014/827"⟩, ⟨397, "DU/2012/951"⟩, ⟨397, "DU/2006/1354"⟩, ⟨398, "DU/2007/1378"⟩, ⟨400, "DU/2010/616"⟩, ⟨401, "DU/2010/617"⟩, ⟨402, "DU/2010/618"⟩, ⟨402, "DU/2011/654"⟩, ⟨402, "DU/2011/1092"⟩, ⟨407, "DU/2010/619"⟩, ⟨407, "DU/2011/455"⟩, ⟨407, "DU/2013/675"⟩, ⟨414, "DU/2011/814"⟩, ⟨423, "DU/2011/887"⟩, ⟨471, "DU/2013/2"⟩, ⟨471, "DU/2014/1161"⟩, ⟨471, "DU/1995/439"⟩, ⟨503, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2012/572"⟩, ⟨0, "DU/2005/1365"⟩, ⟨325, "DU/2012/461"⟩, ⟨325, "DU/1967/220"⟩, ⟨328, "DU/2014/191"⟩, ⟨334, "DU/2004/2572"⟩, ⟨366, "DU/2012/592"⟩, ⟨367, "DU/2011/721"⟩, ⟨368, "DU/2014/1026"⟩, ⟨368, "DU/1998/685"⟩, ⟨369, "DU/2003/595"⟩, ⟨391, "DU/2014/1027"⟩, ⟨391, "DU/2003/2217"⟩, ⟨395, "DU/2013/1456"⟩, ⟨396, "DU/2014/243"⟩, ⟨396, "DU/2004/1800"⟩, ⟨397, "DU/2012/90"⟩, ⟨398, "DU/2012/1228"⟩, ⟨399, "DU/2010/615"⟩, ⟨423, "DU/2013/135"⟩, ⟨471, "DU/2012/591"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_1198
