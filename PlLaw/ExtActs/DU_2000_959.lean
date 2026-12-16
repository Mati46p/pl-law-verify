import PlLaw.Ext

/-! DU/2000/959: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_959
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1983/207" => .obowiazujacy
  | "DU/1989/23" => .uchylony
  | "DU/2000/960" => .uchylony
  | "DU/2001/733" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/1418" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2007/1379" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2025/1556" => .obowiazujacy
  | "DU/2025/680" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨49, "DU/2004/535"⟩, ⟨69, "DU/2004/535"⟩, ⟨183, "DU/2018/723"⟩, ⟨205, "DU/2005/1538"⟩, ⟨210, "DU/1983/207"⟩, ⟨233, "DU/2005/1418"⟩, ⟨234, "DU/2007/1379"⟩, ⟨284, "DU/2025/680"⟩, ⟨285, "DU/2025/1556"⟩, ⟨286, "DU/2001/733"⟩, ⟨286, "DU/1964/93"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨281, "DU/1989/23"⟩, ⟨289, "DU/2000/960"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_959
