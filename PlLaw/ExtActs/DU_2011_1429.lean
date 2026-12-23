import PlLaw.Ext

/-! DU/2011/1429: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_1429
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1992/428" => .obowiazujacy
  | "DU/1995/59" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2001/577" => .uchylony
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2005/114" => .obowiazujacy
  | "DU/2006/696" => .uchylony
  | "DU/2007/1701" => .uchylony
  | "DU/2007/437" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/759" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2005/114"⟩, ⟨188, "DU/1992/428"⟩, ⟨189, "DU/1995/59"⟩, ⟨190, "DU/1997/943"⟩, ⟨193, "DU/2002/1112"⟩, ⟨197, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨188, "DU/2001/577"⟩, ⟨189, "DU/2007/1701"⟩, ⟨190, "DU/2007/437"⟩, ⟨193, "DU/2006/696"⟩, ⟨194, "DU/2010/759"⟩, ⟨194, "DU/2004/177"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_1429
