import PlLaw.Ext

/-! DU/2004/879: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_879
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2001/1354" => .uchylony
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2025/1661" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨15, "DU/2001/1371"⟩, ⟨17, "DU/2001/1371"⟩, ⟨28, "DU/1998/887"⟩, ⟨30, "DU/1974/141"⟩, ⟨53, "DU/2025/1661"⟩, ⟨92, "DU/2001/1371"⟩, ⟨107, "DU/1974/141"⟩, ⟨121, "DU/1974/141"⟩, ⟨123, "DU/1974/141"⟩, ⟨161, "DU/1974/141"⟩, ⟨162, "DU/1998/887"⟩, ⟨163, "DU/1998/887"⟩, ⟨171, "DU/1991/350"⟩, ⟨175, "DU/1991/350"⟩, ⟨178, "DU/1974/141"⟩, ⟨180, "DU/2002/1679"⟩, ⟨236, "DU/2025/1661"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨232, "DU/2001/1354"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_879
