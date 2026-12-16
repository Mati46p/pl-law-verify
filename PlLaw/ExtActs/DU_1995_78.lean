import PlLaw.Ext

/-! DU/1995/78: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1995_78
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/79" => .uchylony
  | "DU/1991/350" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2007/493" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/2187" => .obowiazujacy
  | "DU/2022/2409" => .uchylony
  | "DU/2022/2556" => .uchylony
  | "DU/2022/2647" => .uchylony
  | "DU/2023/1270" => .uchylony
  | "DU/2023/1597" => .obowiazujacy
  | "DU/2023/1610" => .uchylony
  | "DU/2023/1615" => .obowiazujacy
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/1890" => .obowiazujacy
  | "DU/2023/1933" => .obowiazujacy
  | "DU/2023/682" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1995/78"⟩, ⟨1, "DU/2023/1688"⟩, ⟨2, "DU/2023/1597"⟩, ⟨4, "DU/2023/1688"⟩, ⟨5, "DU/2023/1597"⟩, ⟨13, "DU/2023/1597"⟩, ⟨67, "DU/2001/627"⟩, ⟨71, "DU/2023/1615"⟩, ⟨71, "DU/2023/1890"⟩, ⟨71, "DU/2023/1933"⟩, ⟨71, "DU/1964/93"⟩, ⟨72, "DU/1991/350"⟩, ⟨125, "DU/1994/414"⟩, ⟨126, "DU/1994/414"⟩, ⟨153, "DU/1997/741"⟩, ⟨237, "DU/2020/2187"⟩, ⟨237, "DU/2007/493"⟩, ⟨238, "DU/2001/627"⟩, ⟨248, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/2409"⟩, ⟨67, "DU/2022/2556"⟩, ⟨71, "DU/2023/1610"⟩, ⟨72, "DU/2022/2647"⟩, ⟨125, "DU/2023/682"⟩, ⟨248, "DU/2023/1270"⟩, ⟨311, "DU/1982/79"⟩, ⟨333, "DU/1982/79"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1995_78
