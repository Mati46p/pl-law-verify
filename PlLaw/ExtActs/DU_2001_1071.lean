import PlLaw.Ext

/-! DU/2001/1071: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1071
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/124" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | "DU/2026/26" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨90, "DU/2011/654"⟩, ⟨90, "DU/2017/59"⟩, ⟨90, "DU/2018/1668"⟩, ⟨136, "DU/1982/124"⟩, ⟨140, "DU/1982/124"⟩, ⟨163, "DU/1998/887"⟩, ⟨168, "DU/1997/555"⟩, ⟨179, "DU/1974/141"⟩, ⟨189, "DU/1998/887"⟩, ⟨201, "DU/1974/141"⟩, ⟨215, "DU/2010/523"⟩, ⟨224, "DU/1974/141"⟩, ⟨341, "DU/1997/557"⟩, ⟨570, "DU/1997/553"⟩, ⟨690, "DU/1982/124"⟩, ⟨711, "DU/1964/296"⟩, ⟨733, "DU/1974/141"⟩, ⟨743, "DU/2026/26"⟩, ⟨746, "DU/2025/620"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1071
