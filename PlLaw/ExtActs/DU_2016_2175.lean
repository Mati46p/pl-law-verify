import PlLaw.Ext

/-! DU/2016/2175: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_2175
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1920/178" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/2016/1061" => .uchylony
  | "DU/2016/1159" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/1796" => .uchylony
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/687" => .uchylony
  | "DU/2016/790" => .uchylony
  | "DU/2016/996" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1920/178"⟩, ⟨4, "DU/2016/996"⟩, ⟨4, "DU/2016/1159"⟩, ⟨4, "DU/2016/1948"⟩, ⟨4, "DU/1982/147"⟩, ⟨5, "DU/2016/1948"⟩, ⟨5, "DU/1991/91"⟩, ⟨11, "DU/2016/996"⟩, ⟨11, "DU/2016/1579"⟩, ⟨11, "DU/1997/769"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/1061"⟩, ⟨4, "DU/2016/790"⟩, ⟨5, "DU/2016/1796"⟩, ⟨11, "DU/2016/687"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_2175
