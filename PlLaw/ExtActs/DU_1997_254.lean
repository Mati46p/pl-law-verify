import PlLaw.Ext

/-! DU/1997/254: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_254
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/59" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/254" => .obowiazujacy
  | "DU/1998/375" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/756" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2010/673" => .obowiazujacy
  | "DU/2011/1172" => .uchylony
  | "DU/2011/1378" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2014/498" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/1378"⟩, ⟨0, "DU/1997/254"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/1998/756"⟩, ⟨2, "DU/1998/375"⟩, ⟨3, "DU/1998/668"⟩, ⟨4, "DU/2010/673"⟩, ⟨5, "DU/2011/654"⟩, ⟨6, "DU/2014/498"⟩, ⟨8, "DU/1998/756"⟩, ⟨9, "DU/1998/375"⟩, ⟨10, "DU/1998/668"⟩, ⟨11, "DU/2010/673"⟩, ⟨12, "DU/2011/654"⟩, ⟨13, "DU/2014/498"⟩, ⟨73, "DU/1964/59"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2011/1172"⟩, ⟨1, "DU/1997/153"⟩, ⟨8, "DU/1997/153"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_254
