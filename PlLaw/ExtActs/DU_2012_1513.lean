import PlLaw.Ext

/-! DU/2012/1513: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_1513
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2001/1229" => .uchylony
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/628" => .uchylony
  | "DU/2001/747" => .obowiazujacy
  | "DU/2006/858" => .uchylony
  | "DU/2007/493" => .obowiazujacy
  | "DU/2008/150" => .uchylony
  | "DU/2008/865" => .obowiazujacy
  | "DU/2010/1243" => .uchylony
  | "DU/2010/145" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2012/145" => .uchylony
  | "DU/2012/951" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2008/865"⟩, ⟨0, "DU/2010/145"⟩, ⟨0, "DU/2011/981"⟩, ⟨71, "DU/2001/627"⟩, ⟨82, "DU/2001/747"⟩, ⟨83, "DU/2012/951"⟩, ⟨84, "DU/2007/493"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨71, "DU/2008/150"⟩, ⟨77, "DU/2010/1243"⟩, ⟨77, "DU/2001/628"⟩, ⟨82, "DU/2006/858"⟩, ⟨83, "DU/2012/145"⟩, ⟨83, "DU/2001/1229"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_1513
