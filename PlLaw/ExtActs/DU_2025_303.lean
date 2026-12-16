import PlLaw.Ext

/-! DU/2025/303: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2025_303
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2015/1223" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2018/317" => .obowiazujacy
  | "DU/2019/1123" => .obowiazujacy
  | "DU/2023/1762" => .obowiazujacy
  | "DU/2025/303" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2006/1199"⟩, ⟨18, "DU/1997/348"⟩, ⟨18, "DU/2013/21"⟩, ⟨26, "DU/2018/317"⟩, ⟨86, "DU/2015/478"⟩, ⟨88, "DU/2015/478"⟩, ⟨101, "DU/2015/478"⟩, ⟨101, "DU/2001/627"⟩, ⟨159, "DU/2018/317"⟩, ⟨165, "DU/2015/478"⟩, ⟨194, "DU/1997/348"⟩, ⟨197, "DU/2013/21"⟩, ⟨200, "DU/2001/627"⟩, ⟨206, "DU/2006/1199"⟩, ⟨207, "DU/2006/1200"⟩, ⟨224, "DU/2015/478"⟩, ⟨246, "DU/2015/478"⟩, ⟨249, "DU/2015/478"⟩, ⟨251, "DU/2006/1199"⟩, ⟨253, "DU/2006/1199"⟩, ⟨254, "DU/2006/1199"⟩, ⟨255, "DU/2006/1199"⟩, ⟨256, "DU/2006/1199"⟩, ⟨266, "DU/2015/1223"⟩, ⟨272, "DU/2019/1123"⟩, ⟨272, "DU/2006/1199"⟩, ⟨273, "DU/2023/1762"⟩, ⟨296, "DU/1960/168"⟩, ⟨327, "DU/2025/303"⟩, ⟨327, "DU/2015/478"⟩, ⟨328, "DU/2011/981"⟩, ⟨342, "DU/2011/981"⟩, ⟨347, "DU/2015/478"⟩, ⟨347, "DU/2006/1199"⟩, ⟨348, "DU/2011/981"⟩, ⟨350, "DU/2011/981"⟩, ⟨355, "DU/2006/1199"⟩, ⟨355, "DU/2011/981"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2025_303
