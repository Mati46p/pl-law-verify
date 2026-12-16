import PlLaw.Ext

/-! DU/2025/1017: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2025_1017
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2018/1560" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2021/2333" => .obowiazujacy
  | "DU/2025/1017" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/2010/618"⟩, ⟨17, "DU/2010/618"⟩, ⟨20, "DU/1998/1118"⟩, ⟨126, "DU/2016/542"⟩, ⟨134, "DU/2016/542"⟩, ⟨181, "DU/1960/168"⟩, ⟨183, "DU/1960/168"⟩, ⟨188, "DU/1960/168"⟩, ⟨189, "DU/1960/168"⟩, ⟨194, "DU/1960/168"⟩, ⟨195, "DU/1960/168"⟩, ⟨207, "DU/1960/168"⟩, ⟨208, "DU/1960/168"⟩, ⟨234, "DU/1960/168"⟩, ⟨248, "DU/2018/646"⟩, ⟨248, "DU/2018/1560"⟩, ⟨249, "DU/2011/1092"⟩, ⟨289, "DU/2021/2333"⟩, ⟨293, "DU/2010/618"⟩, ⟨294, "DU/2018/1560"⟩, ⟨295, "DU/2021/2333"⟩, ⟨295, "DU/2025/1017"⟩, ⟨330, "DU/2010/618"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2025_1017
