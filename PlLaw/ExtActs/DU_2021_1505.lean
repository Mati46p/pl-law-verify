import PlLaw.Ext

/-! DU/2021/1505: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1505
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/348" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2007/905" => .obowiazujacy
  | "DU/2018/9" => .obowiazujacy
  | "DU/2019/1874" => .uchylony
  | "DU/2019/312" => .uchylony
  | "DU/2020/1565" => .obowiazujacy
  | "DU/2020/247" => .uchylony
  | "DU/2021/1093" => .obowiazujacy
  | "DU/2021/234" => .obowiazujacy
  | "DU/2021/328" => .uchylony
  | "DU/2021/355" => .obowiazujacy
  | "DU/2021/680" => .obowiazujacy
  | "DU/2021/716" => .uchylony
  | "DU/2021/868" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/1565"⟩, ⟨0, "DU/2021/234"⟩, ⟨0, "DU/2021/1093"⟩, ⟨0, "DU/2018/9"⟩, ⟨103, "DU/2021/868"⟩, ⟨103, "DU/2021/1093"⟩, ⟨103, "DU/1997/348"⟩, ⟨104, "DU/2000/1099"⟩, ⟨113, "DU/2021/355"⟩, ⟨113, "DU/2021/680"⟩, ⟨113, "DU/2005/1538"⟩, ⟨114, "DU/2007/905"⟩, ⟨117, "DU/2021/1093"⟩, ⟨117, "DU/1997/348"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/247"⟩, ⟨103, "DU/2021/716"⟩, ⟨104, "DU/2019/312"⟩, ⟨113, "DU/2021/328"⟩, ⟨114, "DU/2019/1874"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1505
