import PlLaw.Ext

/-! DU/1958/71: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1958_71
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1945/13" => .obowiazujacy
  | "DU/1945/321" => .uchylony
  | "DU/1946/279" => .obowiazujacy
  | "DU/1947/410" => .obowiazujacy
  | "DU/1949/339" => .uchylony
  | "DU/1952/31" => .uchylony
  | "DU/1957/173" => .obowiazujacy
  | "DU/1958/71" => .obowiazujacy
  | "DU/1963/168" => .uchylony
  | "DU/1968/6" => .uchylony
  | "DU/1971/250" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1989/56"⟩, ⟨0, "DU/1958/71"⟩, ⟨4, "DU/1989/56"⟩, ⟨6, "DU/1958/71"⟩, ⟨10, "DU/1989/56"⟩, ⟨96, "DU/1957/173"⟩, ⟨102, "DU/1945/13"⟩, ⟨107, "DU/1945/13"⟩, ⟨107, "DU/1946/279"⟩, ⟨107, "DU/1947/410"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/1963/168"⟩, ⟨2, "DU/1968/6"⟩, ⟨3, "DU/1971/250"⟩, ⟨7, "DU/1963/168"⟩, ⟨8, "DU/1968/6"⟩, ⟨9, "DU/1971/250"⟩, ⟨96, "DU/1952/31"⟩, ⟨104, "DU/1945/321"⟩, ⟨104, "DU/1949/339"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1958_71
