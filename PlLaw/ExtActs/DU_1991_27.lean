import PlLaw.Ext

/-! DU/1991/27: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1991_27
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1945/337" => .uchylony
  | "DU/1947/338" => .uchylony
  | "DU/1949/178" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1987/19" => .uchylony
  | "DU/1988/324" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨36, "DU/1960/168"⟩, ⟨37, "DU/1960/168"⟩, ⟨72, "DU/1974/141"⟩, ⟨121, "DU/1974/141"⟩, ⟨122, "DU/1974/141"⟩, ⟨289, "DU/1964/296"⟩, ⟨312, "DU/1990/198"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨312, "DU/1987/19"⟩, ⟨312, "DU/1988/324"⟩, ⟨314, "DU/1945/337"⟩, ⟨315, "DU/1947/338"⟩, ⟨316, "DU/1949/178"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_27
