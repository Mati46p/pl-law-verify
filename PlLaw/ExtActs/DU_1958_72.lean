import PlLaw.Ext

/-! DU/1958/72: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1958_72
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1944/82" => .uchylony
  | "DU/1945/13" => .obowiazujacy
  | "DU/1946/233" => .obowiazujacy
  | "DU/1946/279" => .obowiazujacy
  | "DU/1947/318" => .uchylony
  | "DU/1947/410" => .obowiazujacy
  | "DU/1948/384" => .uchylony
  | "DU/1950/87" => .obowiazujacy
  | "DU/1951/279" => .uchylony
  | "DU/1952/172" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/1949/404"⟩, ⟨6, "DU/1946/233"⟩, ⟨6, "DU/1947/410"⟩, ⟨11, "DU/1950/87"⟩, ⟨11, "DU/1950/111"⟩, ⟨12, "DU/1945/13"⟩, ⟨12, "DU/1946/279"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2, "DU/1947/318"⟩, ⟨2, "DU/1952/172"⟩, ⟨3, "DU/1944/82"⟩, ⟨4, "DU/1951/279"⟩, ⟨7, "DU/1944/82"⟩, ⟨8, "DU/1952/172"⟩, ⟨17, "DU/1948/384"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1958_72
