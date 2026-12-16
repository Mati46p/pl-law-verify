import PlLaw.Ext

/-! DU/2001/1351: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1351
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1999/999" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1351" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2021/672" => .uchylony
  | "DU/2022/1520" => .uchylony
  | "DU/2022/1581" => .uchylony
  | "DU/2022/2309" => .uchylony
  | "DU/2023/1672" => .obowiazujacy
  | "DU/2023/1723" => .obowiazujacy
  | "DU/2023/1843" => .obowiazujacy
  | "DU/2023/1860" => .obowiazujacy
  | "DU/2023/1941" => .uchylony
  | "DU/2023/2488" => .uchylony
  | "DU/2023/646" => .uchylony
  | "DU/2023/825" => .obowiazujacy
  | "DU/2024/30" => .uchylony
  | "DU/2024/512" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/1723"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2001/1351"⟩, ⟨1, "DU/2023/1723"⟩, ⟨12, "DU/1997/939"⟩, ⟨12, "DU/2012/855"⟩, ⟨13, "DU/2023/825"⟩, ⟨13, "DU/2023/1723"⟩, ⟨13, "DU/2005/1538"⟩, ⟨21, "DU/2011/1175"⟩, ⟨33, "DU/2023/825"⟩, ⟨33, "DU/2023/1723"⟩, ⟨33, "DU/2023/1843"⟩, ⟨33, "DU/2023/1860"⟩, ⟨33, "DU/2003/535"⟩, ⟨33, "DU/2015/978"⟩, ⟨41, "DU/2005/1538"⟩, ⟨53, "DU/2003/535"⟩, ⟨56, "DU/2003/535"⟩, ⟨62, "DU/2003/535"⟩, ⟨64, "DU/2003/535"⟩, ⟨91, "DU/2003/535"⟩, ⟨91, "DU/2005/1538"⟩, ⟨92, "DU/2003/535"⟩, ⟨94, "DU/2003/535"⟩, ⟨98, "DU/2005/1538"⟩, ⟨99, "DU/2005/1538"⟩, ⟨150, "DU/1960/168"⟩, ⟨153, "DU/2023/1672"⟩, ⟨153, "DU/1999/999"⟩, ⟨156, "DU/2000/1037"⟩, ⟨183, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1581"⟩, ⟨12, "DU/2023/2488"⟩, ⟨12, "DU/2024/512"⟩, ⟨13, "DU/2023/646"⟩, ⟨13, "DU/2023/1941"⟩, ⟨21, "DU/2024/30"⟩, ⟨33, "DU/2022/1520"⟩, ⟨33, "DU/2022/2309"⟩, ⟨153, "DU/2021/672"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1351
