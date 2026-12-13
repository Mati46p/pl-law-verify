import PlLaw.Ext

/-! DU/2016/1498: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1498
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/117" => .uchylony
  | "DU/1999/1063" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2014/1504" => .uchylony
  | "DU/2016/1108" => .uchylony
  | "DU/2016/1113" => .uchylony
  | "DU/2016/1250" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/2004/622"⟩, ⟨47, "DU/1999/1063"⟩, ⟨56, "DU/2016/1250"⟩, ⟨56, "DU/2012/1529"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨6, "DU/1997/117"⟩, ⟨7, "DU/1997/117"⟩, ⟨8, "DU/1997/117"⟩, ⟨9, "DU/1997/117"⟩, ⟨15, "DU/1997/117"⟩, ⟨47, "DU/2016/1108"⟩, ⟨52, "DU/1997/117"⟩, ⟨56, "DU/2016/1113"⟩, ⟨72, "DU/1997/117"⟩, ⟨166, "DU/2014/1504"⟩, ⟨172, "DU/2014/1504"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1498
