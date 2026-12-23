import PlLaw.Ext

/-! DU/2024/227: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_227
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2010/616" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2022/1691" => .uchylony
  | "DU/2022/2279" => .uchylony
  | "DU/2023/1195" => .obowiazujacy
  | "DU/2023/1465" => .uchylony
  | "DU/2023/1598" => .obowiazujacy
  | "DU/2023/742" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2010/616"⟩, ⟨3, "DU/2018/1668"⟩, ⟨8, "DU/1974/141"⟩, ⟨9, "DU/2023/1195"⟩, ⟨9, "DU/2023/1598"⟩, ⟨9, "DU/2008/1505"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/2279"⟩, ⟨3, "DU/2023/742"⟩, ⟨8, "DU/2023/1465"⟩, ⟨9, "DU/2022/1691"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_227
