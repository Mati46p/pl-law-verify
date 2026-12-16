import PlLaw.Ext

/-! DU/2015/1240: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1240
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1989/92" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/235" => .obowiazujacy
  | "DU/1991/236" => .obowiazujacy
  | "DU/2001/1080" => .uchylony
  | "DU/2020/568" => .obowiazujacy
  | "DU/2021/2445" => .uchylony
  | "DU/2023/1586" => .obowiazujacy
  | "DU/2023/1723" => .obowiazujacy
  | "DU/2025/1661" => .obowiazujacy
  | "DU/2025/39" => .obowiazujacy
  | "DU/2026/426" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1991/234"⟩, ⟨74, "DU/2025/1661"⟩, ⟨104, "DU/1991/234"⟩, ⟨110, "DU/1991/235"⟩, ⟨110, "DU/1989/92"⟩, ⟨111, "DU/1991/234"⟩, ⟨121, "DU/1964/296"⟩, ⟨149, "DU/1974/141"⟩, ⟨263, "DU/1991/236"⟩, ⟨269, "DU/1991/236"⟩, ⟨292, "DU/1974/141"⟩, ⟨354, "DU/2025/39"⟩, ⟨356, "DU/2025/1661"⟩, ⟨359, "DU/2026/426"⟩, ⟨364, "DU/2020/568"⟩, ⟨367, "DU/2023/1586"⟩, ⟨368, "DU/2023/1723"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨320, "DU/2001/1080"⟩, ⟨321, "DU/2001/1080"⟩, ⟨324, "DU/2001/1080"⟩, ⟨325, "DU/2001/1080"⟩, ⟨326, "DU/2001/1080"⟩, ⟨328, "DU/2001/1080"⟩, ⟨352, "DU/2001/1080"⟩, ⟨366, "DU/2021/2445"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1240
