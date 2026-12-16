import PlLaw.Ext

/-! DU/2003/1143: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_1143
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2022/1812" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/2025/620"⟩, ⟨32, "DU/2025/620"⟩, ⟨40, "DU/2022/1812"⟩, ⟨46, "DU/2003/873"⟩, ⟨49, "DU/2003/873"⟩, ⟨100, "DU/2003/873"⟩, ⟨102, "DU/1960/168"⟩, ⟨121, "DU/2003/873"⟩, ⟨136, "DU/2018/646"⟩, ⟨138, "DU/2025/620"⟩, ⟨149, "DU/2003/873"⟩, ⟨153, "DU/2003/873"⟩, ⟨180, "DU/2019/1818"⟩, ⟨181, "DU/2019/1818"⟩, ⟨182, "DU/2019/1818"⟩, ⟨184, "DU/2019/1818"⟩, ⟨205, "DU/1997/776"⟩, ⟨250, "DU/2004/1291"⟩, ⟨259, "DU/2025/620"⟩, ⟨267, "DU/2025/620"⟩, ⟨269, "DU/2022/1812"⟩, ⟨290, "DU/2003/873"⟩, ⟨303, "DU/1974/141"⟩, ⟨316, "DU/2025/620"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_1143
