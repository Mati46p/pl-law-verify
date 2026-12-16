import PlLaw.Ext

/-! DU/2000/306: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_306
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1981/101" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2016/1202" => .obowiazujacy
  | "DU/2018/1252" => .uchylony
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2019/1074" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/152" => .uchylony
  | "DU/2019/1572" => .obowiazujacy
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2019/1649" => .obowiazujacy
  | "DU/2019/1820" => .obowiazujacy
  | "DU/2019/1885" => .uchylony
  | "DU/2019/492" => .obowiazujacy
  | "DU/2019/534" => .obowiazujacy
  | "DU/2019/869" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2000/306"⟩, ⟨1, "DU/2018/2215"⟩, ⟨2, "DU/2019/492"⟩, ⟨3, "DU/2019/534"⟩, ⟨5, "DU/2018/2215"⟩, ⟨6, "DU/2019/492"⟩, ⟨7, "DU/2019/534"⟩, ⟨16, "DU/2019/1622"⟩, ⟨16, "DU/2019/1649"⟩, ⟨16, "DU/2009/1240"⟩, ⟨20, "DU/2019/1820"⟩, ⟨20, "DU/1981/101"⟩, ⟨116, "DU/2018/2215"⟩, ⟨116, "DU/2019/1074"⟩, ⟨116, "DU/2019/1572"⟩, ⟨117, "DU/2016/1202"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/1252"⟩, ⟨16, "DU/2019/869"⟩, ⟨20, "DU/2019/152"⟩, ⟨117, "DU/2019/1885"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_306
