import PlLaw.Ext

/-! DU/2026/1476: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_1476
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1973/225" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1975/232" => .uchylony
  | "DU/1976/235" => .uchylony
  | "DU/1986/202" => .uchylony
  | "DU/1989/156" => .uchylony
  | "DU/1991/457" => .uchylony
  | "DU/1994/1" => .uchylony
  | "DU/1995/1" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨28, "DU/1960/168"⟩, ⟨38, "DU/1998/1118"⟩, ⟨41, "DU/1974/141"⟩, ⟨42, "DU/1998/887"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/1986/202"⟩, ⟨3, "DU/1973/225"⟩, ⟨4, "DU/1975/232"⟩, ⟨5, "DU/1976/235"⟩, ⟨6, "DU/1989/156"⟩, ⟨10, "DU/1991/457"⟩, ⟨11, "DU/1995/1"⟩, ⟨11, "DU/1994/1"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_1476
