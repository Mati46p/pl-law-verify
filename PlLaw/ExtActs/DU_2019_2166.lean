import PlLaw.Ext

/-! DU/2019/2166: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_2166
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/2001/25" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2018/2174" => .uchylony
  | "DU/2019/1186" => .uchylony
  | "DU/2019/1387" => .uchylony
  | "DU/2019/1396" => .uchylony
  | "DU/2019/1524" => .obowiazujacy
  | "DU/2019/1668" => .uchylony
  | "DU/2019/1696" => .obowiazujacy
  | "DU/2019/1712" => .obowiazujacy
  | "DU/2019/1815" => .obowiazujacy
  | "DU/2019/755" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/627"⟩, ⟨6, "DU/1991/350"⟩, ⟨7, "DU/2019/1309"⟩, ⟨7, "DU/2019/1524"⟩, ⟨7, "DU/2019/1696"⟩, ⟨7, "DU/2019/1712"⟩, ⟨7, "DU/2019/1815"⟩, ⟨7, "DU/1994/414"⟩, ⟨8, "DU/1997/348"⟩, ⟨11, "DU/2001/25"⟩, ⟨12, "DU/2004/535"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/1396"⟩, ⟨6, "DU/2019/1387"⟩, ⟨7, "DU/2019/1186"⟩, ⟨8, "DU/2019/755"⟩, ⟨11, "DU/2019/1668"⟩, ⟨12, "DU/2018/2174"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_2166
