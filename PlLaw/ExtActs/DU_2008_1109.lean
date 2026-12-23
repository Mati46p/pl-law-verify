import PlLaw.Ext

/-! DU/2008/1109: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2008_1109
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/675" => .uchylony
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/24" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨4, "DU/1996/561"⟩, ⟨7, "DU/2003/535"⟩, ⟨8, "DU/1996/561"⟩, ⟨19, "DU/2000/1037"⟩, ⟨37, "DU/1974/141"⟩, ⟨54, "DU/2012/1529"⟩, ⟨76, "DU/1997/939"⟩, ⟨78, "DU/1997/939"⟩, ⟨79, "DU/1997/939"⟩, ⟨80, "DU/1997/939"⟩, ⟨89, "DU/1997/939"⟩, ⟨90, "DU/1997/939"⟩, ⟨95, "DU/1997/939"⟩, ⟨99, "DU/2017/1529"⟩, ⟨99, "DU/2018/1089"⟩, ⟨100, "DU/2001/24"⟩, ⟨102, "DU/1996/561"⟩, ⟨103, "DU/2001/1371"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1997/675"⟩, ⟨114, "DU/1997/675"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_1109
