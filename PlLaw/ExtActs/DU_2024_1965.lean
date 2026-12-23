import PlLaw.Ext

/-! DU/2024/1965: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1965
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1951/28" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/2018/305" => .obowiazujacy
  | "DU/2020/1920" => .uchylony
  | "DU/2023/1465" => .uchylony
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1228" => .obowiazujacy
  | "DU/2024/17" => .uchylony
  | "DU/2024/1871" => .obowiazujacy
  | "DU/2024/1907" => .obowiazujacy
  | "DU/2024/449" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1951/28"⟩, ⟨1, "DU/2024/878"⟩, ⟨1, "DU/2024/1222"⟩, ⟨1, "DU/2024/1871"⟩, ⟨1, "DU/1974/141"⟩, ⟨2, "DU/2024/1228"⟩, ⟨2, "DU/2024/1907"⟩, ⟨2, "DU/1997/553"⟩, ⟨3, "DU/2018/305"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/1920"⟩, ⟨1, "DU/2023/1465"⟩, ⟨2, "DU/2024/17"⟩, ⟨3, "DU/2024/449"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1965
