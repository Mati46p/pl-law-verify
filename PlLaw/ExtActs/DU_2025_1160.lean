import PlLaw.Ext

/-! DU/2025/1160: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2025_1160
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/19" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2009/206" => .obowiazujacy
  | "DU/2009/800" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2024/1572" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1982/19"⟩, ⟨72, "DU/1991/24"⟩, ⟨73, "DU/1998/887"⟩, ⟨73, "DU/2011/814"⟩, ⟨73, "DU/1982/19"⟩, ⟨73, "DU/2017/59"⟩, ⟨74, "DU/2009/800"⟩, ⟨76, "DU/2017/59"⟩, ⟨77, "DU/2011/814"⟩, ⟨88, "DU/2017/59"⟩, ⟨122, "DU/2009/206"⟩, ⟨128, "DU/2024/1572"⟩, ⟨135, "DU/2017/2203"⟩, ⟨136, "DU/2017/2203"⟩, ⟨144, "DU/1991/24"⟩, ⟨144, "DU/2011/814"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2025_1160
