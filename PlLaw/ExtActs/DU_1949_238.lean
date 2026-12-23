import PlLaw.Ext

/-! DU/1949/238: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1949_238
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1946/192" => .uchylony
  | "DU/1946/237" => .obowiazujacy
  | "DU/1946/310" => .uchylony
  | "DU/1946/324" => .uchylony
  | "DU/1946/377" => .obowiazujacy
  | "DU/1946/64" => .uchylony
  | "DU/1947/131" => .obowiazujacy
  | "DU/1947/140" => .uchylony
  | "DU/1947/290" => .uchylony
  | "DU/1947/376" => .obowiazujacy
  | "DU/1947/390" => .uchylony
  | "DU/1947/73" => .uchylony
  | "DU/1948/124" => .obowiazujacy
  | "DU/1948/153" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨146, "DU/1929/303"⟩, ⟨149, "DU/1948/124"⟩, ⟨155, "DU/1946/327"⟩, ⟨155, "DU/1947/143"⟩, ⟨164, "DU/1948/123"⟩, ⟨169, "DU/1946/377"⟩, ⟨169, "DU/1948/124"⟩, ⟨183, "DU/1946/237"⟩, ⟨183, "DU/1947/131"⟩, ⟨183, "DU/1947/376"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨147, "DU/1946/192"⟩, ⟨147, "DU/1947/390"⟩, ⟨148, "DU/1946/324"⟩, ⟨160, "DU/1946/64"⟩, ⟨160, "DU/1948/153"⟩, ⟨163, "DU/1946/310"⟩, ⟨164, "DU/1947/140"⟩, ⟨168, "DU/1947/73"⟩, ⟨169, "DU/1947/290"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1949_238
