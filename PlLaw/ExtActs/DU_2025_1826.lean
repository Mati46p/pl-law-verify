import PlLaw.Ext

/-! DU/2025/1826: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2025_1826
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/2001/25" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2003/2275" => .uchylony
  | "DU/2009/740" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨70, "DU/1960/168"⟩, ⟨105, "DU/2018/646"⟩, ⟨106, "DU/2001/25"⟩, ⟨107, "DU/2018/646"⟩, ⟨151, "DU/2012/1529"⟩, ⟨151, "DU/2002/1204"⟩, ⟨152, "DU/2018/646"⟩, ⟨198, "DU/2001/25"⟩, ⟨208, "DU/2017/59"⟩, ⟨273, "DU/1960/168"⟩, ⟨276, "DU/1960/168"⟩, ⟨285, "DU/1960/168"⟩, ⟨293, "DU/1960/168"⟩, ⟨350, "DU/1960/168"⟩, ⟨357, "DU/2001/25"⟩, ⟨360, "DU/2002/1360"⟩, ⟨361, "DU/2009/740"⟩, ⟨362, "DU/2018/646"⟩, ⟨389, "DU/2001/25"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨11, "DU/1997/117"⟩, ⟨386, "DU/2003/2275"⟩, ⟨389, "DU/2003/2275"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2025_1826
