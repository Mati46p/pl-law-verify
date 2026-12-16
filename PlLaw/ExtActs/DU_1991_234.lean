import PlLaw.Ext

/-! DU/1991/234: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1991_234
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/216" => .uchylony
  | "DU/1991/236" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/2004/879" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2025/1661" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/1974/141"⟩, ⟨7, "DU/1974/141"⟩, ⟨23, "DU/1974/141"⟩, ⟨24, "DU/1964/296"⟩, ⟨41, "DU/2015/1240"⟩, ⟨105, "DU/1974/141"⟩, ⟨121, "DU/1964/296"⟩, ⟨131, "DU/1964/296"⟩, ⟨151, "DU/1974/141"⟩, ⟨152, "DU/1974/141"⟩, ⟨153, "DU/1974/141"⟩, ⟨154, "DU/1974/141"⟩, ⟨155, "DU/1974/141"⟩, ⟨156, "DU/1974/141"⟩, ⟨156, "DU/2025/1661"⟩, ⟨183, "DU/1974/141"⟩, ⟨191, "DU/1974/141"⟩, ⟨192, "DU/1974/141"⟩, ⟨193, "DU/2004/879"⟩, ⟨220, "DU/1994/163"⟩, ⟨242, "DU/1964/296"⟩, ⟨283, "DU/1964/296"⟩, ⟨288, "DU/1991/236"⟩, ⟨299, "DU/2025/1661"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨294, "DU/1982/216"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_234
