import PlLaw.Ext

/-! DU/2022/847: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_847
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2020/1320" => .uchylony
  | "DU/2021/1162" => .obowiazujacy
  | "DU/2021/1893" => .uchylony
  | "DU/2021/2368" => .obowiazujacy
  | "DU/2021/2469" => .obowiazujacy
  | "DU/2022/350" => .obowiazujacy
  | "DU/2022/574" => .uchylony
  | "DU/2022/583" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/682" => .obowiazujacy
  | "DU/2022/807" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨13, "DU/2021/1162"⟩, ⟨13, "DU/2022/655"⟩, ⟨13, "DU/1974/141"⟩, ⟨19, "DU/2022/583"⟩, ⟨19, "DU/2022/655"⟩, ⟨19, "DU/2022/682"⟩, ⟨19, "DU/2022/807"⟩, ⟨19, "DU/2018/1668"⟩, ⟨26, "DU/2018/1668"⟩, ⟨32, "DU/2021/2368"⟩, ⟨32, "DU/2021/2469"⟩, ⟨32, "DU/2022/350"⟩, ⟨32, "DU/2022/807"⟩, ⟨32, "DU/1997/943"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨13, "DU/2020/1320"⟩, ⟨19, "DU/2022/574"⟩, ⟨32, "DU/2021/1893"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_847
