import PlLaw.Ext

/-! DU/2021/1192: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1192
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1996/492" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2020/1057" => .uchylony
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2020/1383" => .uchylony
  | "DU/2020/1842" => .uchylony
  | "DU/2020/2255" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/695" => .obowiazujacy
  | "DU/2020/875" => .obowiazujacy
  | "DU/2021/1038" => .obowiazujacy
  | "DU/2021/159" => .obowiazujacy
  | "DU/2021/178" => .uchylony
  | "DU/2021/737" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/374"⟩, ⟨76, "DU/1996/492"⟩, ⟨77, "DU/2010/618"⟩, ⟨78, "DU/1996/492"⟩, ⟨81, "DU/2020/695"⟩, ⟨82, "DU/2020/875"⟩, ⟨82, "DU/2020/1086"⟩, ⟨82, "DU/2020/2255"⟩, ⟨82, "DU/2020/2320"⟩, ⟨82, "DU/2021/159"⟩, ⟨82, "DU/2021/981"⟩, ⟨100, "DU/2021/1038"⟩, ⟨100, "DU/2003/873"⟩, ⟨104, "DU/2003/873"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/1842"⟩, ⟨76, "DU/2021/178"⟩, ⟨77, "DU/2020/1383"⟩, ⟨81, "DU/2021/737"⟩, ⟨100, "DU/2020/1057"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1192
