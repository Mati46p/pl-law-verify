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
  | "DU/1955/107" => .obowiazujacy
  | "DU/1957/132" => .uchylony
  | "DU/1957/172" => .uchylony
  | "DU/1957/173" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/1945/13"⟩, ⟨2, "DU/1946/279"⟩, ⟨2, "DU/1947/410"⟩, ⟨32, "DU/1957/173"⟩, ⟨43, "DU/1945/13"⟩, ⟨48, "DU/1945/13"⟩, ⟨48, "DU/1946/279"⟩, ⟨48, "DU/1947/410"⟩, ⟨53, "DU/1946/279"⟩, ⟨53, "DU/1947/410"⟩, ⟨57, "DU/1955/107"⟩, ⟨57, "DU/1957/174"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/1957/132"⟩, ⟨6, "DU/1957/172"⟩, ⟨32, "DU/1952/31"⟩, ⟨45, "DU/1945/321"⟩, ⟨45, "DU/1949/339"⟩, ⟨53, "DU/1945/321"⟩, ⟨53, "DU/1949/339"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1958_71
