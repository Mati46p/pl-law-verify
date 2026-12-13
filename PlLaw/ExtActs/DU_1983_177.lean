import PlLaw.Ext

/-! DU/1983/177: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1983_177
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1946/210" => .uchylony
  | "DU/1946/377" => .obowiazujacy
  | "DU/1947/390" => .uchylony
  | "DU/1948/124" => .obowiazujacy
  | "DU/1949/238" => .obowiazujacy
  | "DU/1952/114" => .uchylony
  | "DU/1981/124" => .uchylony
  | "DU/1981/154" => .uchylony
  | "DU/1981/99" => .uchylony
  | "DU/1982/18" => .uchylony
  | "DU/1982/243" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/1948/257"⟩, ⟨11, "DU/1953/239"⟩, ⟨32, "DU/1946/377"⟩, ⟨32, "DU/1948/124"⟩, ⟨32, "DU/1949/238"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/1981/154"⟩, ⟨1, "DU/1982/18"⟩, ⟨11, "DU/1946/210"⟩, ⟨11, "DU/1952/114"⟩, ⟨11, "DU/1981/99"⟩, ⟨32, "DU/1947/390"⟩, ⟨40, "DU/1982/243"⟩, ⟨40, "DU/1981/124"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1983_177
