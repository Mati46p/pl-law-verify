import PlLaw.Ext

/-! DU/2022/684: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_684
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1984/201" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2020/1320" => .uchylony
  | "DU/2021/1162" => .obowiazujacy
  | "DU/2021/1212" => .uchylony
  | "DU/2021/1984" => .uchylony
  | "DU/2021/1997" => .obowiazujacy
  | "DU/2021/2269" => .obowiazujacy
  | "DU/2021/2328" => .obowiazujacy
  | "DU/2021/2490" => .obowiazujacy
  | "DU/2021/305" => .uchylony
  | "DU/2021/450" => .uchylony
  | "DU/2021/576" => .uchylony
  | "DU/2022/180" => .uchylony
  | "DU/2022/209" => .obowiazujacy
  | "DU/2022/501" => .obowiazujacy
  | "DU/2022/515" => .uchylony
  | "DU/2022/583" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/682" => .obowiazujacy
  | "DU/2022/683" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/2003/789"⟩, ⟨6, "DU/2021/1162"⟩, ⟨6, "DU/2022/655"⟩, ⟨6, "DU/1974/141"⟩, ⟨7, "DU/1974/141"⟩, ⟨11, "DU/2003/789"⟩, ⟨14, "DU/2003/789"⟩, ⟨15, "DU/2003/789"⟩, ⟨16, "DU/2003/789"⟩, ⟨27, "DU/2022/583"⟩, ⟨27, "DU/2022/682"⟩, ⟨27, "DU/2022/683"⟩, ⟨37, "DU/2009/1240"⟩, ⟨91, "DU/2022/209"⟩, ⟨91, "DU/2001/1371"⟩, ⟨97, "DU/2021/1997"⟩, ⟨98, "DU/2001/1371"⟩, ⟨102, "DU/2001/1371"⟩, ⟨104, "DU/2021/1997"⟩, ⟨104, "DU/2021/2269"⟩, ⟨104, "DU/2021/2328"⟩, ⟨104, "DU/2021/2490"⟩, ⟨104, "DU/2022/655"⟩, ⟨104, "DU/2011/151"⟩, ⟨106, "DU/1997/602"⟩, ⟨108, "DU/1984/201"⟩, ⟨108, "DU/2011/1368"⟩, ⟨115, "DU/2011/1368"⟩, ⟨116, "DU/2022/501"⟩, ⟨119, "DU/2022/583"⟩, ⟨120, "DU/2022/583"⟩, ⟨120, "DU/2022/682"⟩, ⟨120, "DU/2022/683"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨5, "DU/2021/1984"⟩, ⟨6, "DU/2020/1320"⟩, ⟨37, "DU/2021/305"⟩, ⟨91, "DU/2022/180"⟩, ⟨104, "DU/2021/1212"⟩, ⟨106, "DU/2021/450"⟩, ⟨108, "DU/2022/515"⟩, ⟨116, "DU/2021/576"⟩, ⟨116, "DU/2004/1800"⟩, ⟨117, "DU/2004/1800"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_684
