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
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/848" => .obowiazujacy
  | "DU/2020/1517" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/1212" => .uchylony
  | "DU/2021/1285" => .uchylony
  | "DU/2021/1660" => .uchylony
  | "DU/2021/1997" => .obowiazujacy
  | "DU/2021/2269" => .obowiazujacy
  | "DU/2021/2328" => .obowiazujacy
  | "DU/2021/2490" => .obowiazujacy
  | "DU/2021/989" => .uchylony
  | "DU/2022/350" => .obowiazujacy
  | "DU/2022/569" => .uchylony
  | "DU/2022/583" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/682" => .obowiazujacy
  | "DU/2022/683" => .obowiazujacy
  | "DU/2022/684" => .obowiazujacy
  | "DU/2022/830" => .obowiazujacy
  | "DU/2022/930" => .obowiazujacy
  | "DU/2022/988" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/602"⟩, ⟨6, "DU/2004/2135"⟩, ⟨11, "DU/2021/1997"⟩, ⟨11, "DU/2021/2269"⟩, ⟨11, "DU/2021/2328"⟩, ⟨11, "DU/2021/2490"⟩, ⟨11, "DU/2022/655"⟩, ⟨11, "DU/2011/151"⟩, ⟨16, "DU/2017/2184"⟩, ⟨23, "DU/2018/957"⟩, ⟨23, "DU/2019/730"⟩, ⟨23, "DU/2020/1517"⟩, ⟨23, "DU/2021/1997"⟩, ⟨23, "DU/2021/2328"⟩, ⟨24, "DU/2021/1997"⟩, ⟨24, "DU/2022/350"⟩, ⟨24, "DU/2022/655"⟩, ⟨24, "DU/2022/830"⟩, ⟨24, "DU/2019/53"⟩, ⟨27, "DU/2019/848"⟩, ⟨28, "DU/2020/2320"⟩, ⟨38, "DU/2021/1997"⟩, ⟨39, "DU/2021/2328"⟩, ⟨40, "DU/2022/583"⟩, ⟨40, "DU/2022/682"⟩, ⟨40, "DU/2022/683"⟩, ⟨40, "DU/2022/684"⟩, ⟨40, "DU/2022/830"⟩, ⟨40, "DU/2022/930"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/988"⟩, ⟨6, "DU/2021/1285"⟩, ⟨11, "DU/2021/1212"⟩, ⟨16, "DU/2021/989"⟩, ⟨24, "DU/2021/1660"⟩, ⟨28, "DU/2022/569"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1002
