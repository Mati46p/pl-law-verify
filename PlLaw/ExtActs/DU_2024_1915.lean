import PlLaw.Ext

/-! DU/2024/1915: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1915
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1243" => .obowiazujacy
  | "DU/2024/1320" => .uchylony
  | "DU/2024/146" => .uchylony
  | "DU/2024/1593" => .obowiazujacy
  | "DU/2024/1615" => .obowiazujacy
  | "DU/2024/1871" => .obowiazujacy
  | "DU/2024/226" => .uchylony
  | "DU/2024/236" => .uchylony
  | "DU/2024/497" => .uchylony
  | "DU/2024/858" => .obowiazujacy
  | "DU/2024/863" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2024/858"⟩, ⟨0, "DU/2024/1222"⟩, ⟨0, "DU/2024/1593"⟩, ⟨0, "DU/2024/1615"⟩, ⟨0, "DU/2004/2135"⟩, ⟨9, "DU/2024/863"⟩, ⟨9, "DU/2024/1243"⟩, ⟨9, "DU/2024/1615"⟩, ⟨9, "DU/2024/1222"⟩, ⟨9, "DU/2024/1871"⟩, ⟨9, "DU/1998/887"⟩, ⟨9, "DU/2018/646"⟩, ⟨9, "DU/1991/350"⟩, ⟨19, "DU/2019/2019"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2024/146"⟩, ⟨9, "DU/2024/497"⟩, ⟨9, "DU/2024/236"⟩, ⟨9, "DU/2024/226"⟩, ⟨19, "DU/2024/1320"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1915
