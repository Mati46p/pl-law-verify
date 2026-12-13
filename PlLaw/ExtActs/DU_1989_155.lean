import PlLaw.Ext

/-! DU/1989/155: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1989_155
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1961/160" => .uchylony
  | "DU/1968/63" => .uchylony
  | "DU/1971/115" => .obowiazujacy
  | "DU/1972/114" => .uchylony
  | "DU/1975/234" => .obowiazujacy
  | "DU/1984/129" => .uchylony
  | "DU/1984/253" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨165, "DU/1960/168"⟩, ⟨181, "DU/1960/168"⟩, ⟨190, "DU/1949/358"⟩, ⟨197, "DU/1971/115"⟩, ⟨197, "DU/1975/234"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨197, "DU/1961/160"⟩, ⟨197, "DU/1972/114"⟩, ⟨197, "DU/1984/253"⟩, ⟨198, "DU/1968/63"⟩, ⟨198, "DU/1984/129"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1989_155
