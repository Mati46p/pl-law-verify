import PlLaw.Ext

/-! DU/2019/33: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_33
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1984/268" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/1984/268"⟩, ⟨7, "DU/1984/268"⟩, ⟨8, "DU/2003/535"⟩, ⟨8, "DU/2015/978"⟩, ⟨12, "DU/2015/978"⟩, ⟨70, "DU/2015/978"⟩, ⟨105, "DU/1997/741"⟩, ⟨106, "DU/2015/978"⟩, ⟨115, "DU/1991/464"⟩, ⟨128, "DU/1997/741"⟩, ⟨129, "DU/2015/978"⟩, ⟨139, "DU/1991/464"⟩, ⟨145, "DU/1991/464"⟩, ⟨148, "DU/1964/93"⟩, ⟨149, "DU/1991/464"⟩, ⟨167, "DU/2025/1056"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_33
