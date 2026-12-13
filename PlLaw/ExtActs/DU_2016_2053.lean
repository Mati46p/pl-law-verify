import PlLaw.Ext

/-! DU/2016/2053: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_2053
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1975/49" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2003/129" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/23" => .uchylony
  | "DU/2016/868" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/2001/508"⟩, ⟨9, "DU/2003/129"⟩, ⟨9, "DU/2003/130"⟩, ⟨11, "DU/1975/49"⟩, ⟨11, "DU/1975/50"⟩, ⟨125, "DU/2016/868"⟩, ⟨125, "DU/2016/996"⟩, ⟨125, "DU/2016/1579"⟩, ⟨125, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨125, "DU/2016/23"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_2053
