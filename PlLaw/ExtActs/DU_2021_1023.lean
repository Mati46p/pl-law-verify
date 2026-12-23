import PlLaw.Ext

/-! DU/2021/1023: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1023
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/2020/1444" => .uchylony
  | "DU/2020/1517" => .obowiazujacy
  | "DU/2020/1842" => .uchylony
  | "DU/2020/374" => .obowiazujacy
  | "DU/2021/281" => .uchylony
  | "DU/2021/534" => .uchylony
  | "DU/2021/720" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/1517"⟩, ⟨0, "DU/1997/553"⟩, ⟨4, "DU/2021/720"⟩, ⟨4, "DU/1971/114"⟩, ⟨7, "DU/1997/555"⟩, ⟨27, "DU/2020/374"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/1444"⟩, ⟨4, "DU/2021/281"⟩, ⟨7, "DU/2021/534"⟩, ⟨27, "DU/2020/1842"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1023
