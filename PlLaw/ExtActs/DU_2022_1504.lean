import PlLaw.Ext

/-! DU/2022/1504: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1504
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2009/206" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2021/1973" => .uchylony
  | "DU/2021/2127" => .obowiazujacy
  | "DU/2021/2269" => .obowiazujacy
  | "DU/2022/1072" => .uchylony
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/1260" => .obowiazujacy
  | "DU/2022/1261" => .obowiazujacy
  | "DU/2022/135" => .uchylony
  | "DU/2022/504" => .uchylony
  | "DU/2022/655" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/1261"⟩, ⟨0, "DU/2011/981"⟩, ⟨17, "DU/1998/1118"⟩, ⟨22, "DU/2021/2127"⟩, ⟨22, "DU/2021/2269"⟩, ⟨22, "DU/2022/1079"⟩, ⟨22, "DU/2022/1260"⟩, ⟨22, "DU/2001/627"⟩, ⟨23, "DU/2022/655"⟩, ⟨23, "DU/2009/206"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1072"⟩, ⟨17, "DU/2022/504"⟩, ⟨22, "DU/2021/1973"⟩, ⟨23, "DU/2022/135"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1504
