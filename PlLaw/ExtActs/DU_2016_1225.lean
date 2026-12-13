import PlLaw.Ext

/-! DU/2016/1225: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1225
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/740" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2013/1414" => .uchylony
  | "DU/2014/1099" => .uchylony
  | "DU/2015/1505" => .obowiazujacy
  | "DU/2016/65" => .obowiazujacy
  | "DU/2016/904" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨81, "DU/2001/1371"⟩, ⟨89, "DU/2001/1371"⟩, ⟨97, "DU/2015/1505"⟩, ⟨97, "DU/2016/65"⟩, ⟨97, "DU/2016/904"⟩, ⟨97, "DU/1997/740"⟩, ⟨168, "DU/2001/1371"⟩, ⟨169, "DU/2001/1371"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨81, "DU/2013/1414"⟩, ⟨97, "DU/2014/1099"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1225
