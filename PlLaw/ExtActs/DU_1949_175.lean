import PlLaw.Ext

/-! DU/1949/175: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1949_175
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1923/726" => .uchylony
  | "DU/1924/576" => .uchylony
  | "DU/1932/808" => .uchylony
  | "DU/1934/976" => .uchylony
  | "DU/1947/389" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/1928/232"⟩, ⟨4, "DU/1928/56"⟩, ⟨5, "DU/1927/354"⟩, ⟨5, "DU/1928/359"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/1923/726"⟩, ⟨1, "DU/1924/576"⟩, ⟨1, "DU/1932/808"⟩, ⟨1, "DU/1934/976"⟩, ⟨1, "DU/1947/389"⟩, ⟨2, "DU/1924/576"⟩, ⟨2, "DU/1947/389"⟩, ⟨7, "DU/1934/976"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1949_175
