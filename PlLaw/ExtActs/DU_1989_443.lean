import PlLaw.Ext

/-! DU/1989/443: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1989_443
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1972/338" => .uchylony
  | "DU/1972/339" => .uchylony
  | "DU/1975/230" => .uchylony
  | "DU/1980/111" => .uchylony
  | "DU/1982/55" => .uchylony
  | "DU/1983/207" => .obowiazujacy
  | "DU/1984/268" => .obowiazujacy
  | "DU/1985/50" => .uchylony
  | "DU/1987/126" => .uchylony
  | "DU/1989/12" => .uchylony
  | "DU/1989/23" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨61, "DU/1983/207"⟩, ⟨104, "DU/1984/268"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1972/339"⟩, ⟨28, "DU/1972/338"⟩, ⟨41, "DU/1975/230"⟩, ⟨42, "DU/1982/55"⟩, ⟨130, "DU/1985/50"⟩, ⟨139, "DU/1987/126"⟩, ⟨146, "DU/1989/12"⟩, ⟨171, "DU/1989/23"⟩, ⟨191, "DU/1980/111"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1989_443
