import PlLaw.Ext

/-! DU/2006/1353: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1353
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1992/86" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2006/1353" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/1252" => .uchylony
  | "DU/2020/1406" => .uchylony
  | "DU/2020/1443" => .uchylony
  | "DU/2020/170" => .uchylony
  | "DU/2020/2123" => .obowiazujacy
  | "DU/2020/2255" => .obowiazujacy
  | "DU/2021/170" => .obowiazujacy
  | "DU/2021/802" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2020/2123"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2006/1353"⟩, ⟨1, "DU/2020/2123"⟩, ⟨8, "DU/1992/86"⟩, ⟨10, "DU/2020/2255"⟩, ⟨10, "DU/2018/649"⟩, ⟨21, "DU/2021/170"⟩, ⟨21, "DU/2018/1629"⟩, ⟨55, "DU/2021/802"⟩, ⟨55, "DU/1995/702"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/1443"⟩, ⟨8, "DU/2020/1406"⟩, ⟨10, "DU/2020/1252"⟩, ⟨55, "DU/2020/170"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1353
