import PlLaw.Ext

/-! DU/2022/1002: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1002
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/602" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2017/2184" => .obowiazujacy
  | "DU/2018/957" => .obowiazujacy
  | "DU/2019/53" => .obowiazujacy
  | "DU/2019/848" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/1997" => .obowiazujacy
  | "DU/2021/2328" => .obowiazujacy
  | "DU/2022/583" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/602"⟩, ⟨6, "DU/2004/2135"⟩, ⟨11, "DU/2011/151"⟩, ⟨16, "DU/2017/2184"⟩, ⟨23, "DU/2018/957"⟩, ⟨24, "DU/2019/53"⟩, ⟨27, "DU/2019/848"⟩, ⟨28, "DU/2020/2320"⟩, ⟨38, "DU/2021/1997"⟩, ⟨39, "DU/2021/2328"⟩, ⟨40, "DU/2022/583"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1002
