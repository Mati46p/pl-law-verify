import PlLaw.Ext

/-! DU/2023/1963: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1963
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/91" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2007/493" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/963" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨125, "DU/2017/1566"⟩, ⟨125, "DU/2009/1240"⟩, ⟨127, "DU/2010/963"⟩, ⟨128, "DU/2010/963"⟩, ⟨129, "DU/2020/2320"⟩, ⟨132, "DU/2017/1566"⟩, ⟨134, "DU/2017/1566"⟩, ⟨139, "DU/2020/2320"⟩, ⟨140, "DU/2017/1566"⟩, ⟨147, "DU/2017/1566"⟩, ⟨188, "DU/1994/414"⟩, ⟨189, "DU/1997/553"⟩, ⟨190, "DU/2001/627"⟩, ⟨198, "DU/2001/1148"⟩, ⟨199, "DU/2013/628"⟩, ⟨200, "DU/2017/1566"⟩, ⟨291, "DU/1985/91"⟩, ⟨292, "DU/2007/493"⟩, ⟨347, "DU/2017/1566"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1963
