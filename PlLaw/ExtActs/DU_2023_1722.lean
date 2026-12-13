import PlLaw.Ext

/-! DU/2023/1722: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1722
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2021/1990" => .uchylony
  | "DU/2022/1846" => .obowiazujacy
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2023/1113" => .obowiazujacy
  | "DU/2023/1463" => .obowiazujacy
  | "DU/2023/1506" => .obowiazujacy
  | "DU/2023/1615" => .obowiazujacy
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/344" => .uchylony
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/2022/1846"⟩, ⟨5, "DU/2022/2185"⟩, ⟨5, "DU/2023/803"⟩, ⟨5, "DU/2023/1615"⟩, ⟨5, "DU/2023/1688"⟩, ⟨5, "DU/1989/163"⟩, ⟨17, "DU/2023/1113"⟩, ⟨17, "DU/2023/1463"⟩, ⟨17, "DU/2023/1506"⟩, ⟨17, "DU/2023/1688"⟩, ⟨17, "DU/1997/741"⟩, ⟨17, "DU/1989/163"⟩, ⟨20, "DU/1997/741"⟩, ⟨43, "DU/1997/741"⟩, ⟨81, "DU/1997/741"⟩, ⟨86, "DU/2023/803"⟩, ⟨86, "DU/1960/168"⟩, ⟨87, "DU/1997/741"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨5, "DU/2021/1990"⟩, ⟨17, "DU/2023/344"⟩, ⟨86, "DU/2023/775"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1722
