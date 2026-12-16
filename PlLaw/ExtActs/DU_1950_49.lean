import PlLaw.Ext

/-! DU/1950/49: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1950_49
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1923/726" => .uchylony
  | "DU/1924/576" => .uchylony
  | "DU/1924/636" => .uchylony
  | "DU/1934/976" => .uchylony
  | "DU/1945/236" => .uchylony
  | "DU/1947/389" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/1928/232"⟩, ⟨6, "DU/1928/56"⟩, ⟨7, "DU/1927/354"⟩, ⟨7, "DU/1928/359"⟩, ⟨9, "DU/1936/18"⟩, ⟨10, "DU/1928/267"⟩, ⟨12, "DU/1931/773"⟩, ⟨12, "DU/1948/182"⟩, ⟨14, "DU/1949/175"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/1923/726"⟩, ⟨2, "DU/1934/976"⟩, ⟨3, "DU/1947/389"⟩, ⟨4, "DU/1924/576"⟩, ⟨9, "DU/1934/976"⟩, ⟨12, "DU/1924/636"⟩, ⟨12, "DU/1945/236"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1950_49
