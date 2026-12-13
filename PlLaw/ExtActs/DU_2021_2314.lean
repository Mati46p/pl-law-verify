import PlLaw.Ext

/-! DU/2021/2314: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_2314
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1989/149" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2019/303" => .obowiazujacy
  | "DU/2020/111" => .uchylony
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/586" => .uchylony
  | "DU/2020/723" => .uchylony
  | "DU/2021/1128" => .uchylony
  | "DU/2021/1162" => .obowiazujacy
  | "DU/2021/1285" => .uchylony
  | "DU/2021/1535" => .obowiazujacy
  | "DU/2021/1621" => .obowiazujacy
  | "DU/2021/1981" => .obowiazujacy
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2021/2270" => .uchylony
  | "DU/2021/266" => .uchylony
  | "DU/2021/291" => .uchylony
  | "DU/2021/423" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/2021/1162"⟩, ⟨8, "DU/2021/1981"⟩, ⟨8, "DU/2021/2105"⟩, ⟨8, "DU/2003/2255"⟩, ⟨9, "DU/2003/2255"⟩, ⟨33, "DU/2003/2255"⟩, ⟨34, "DU/2003/2255"⟩, ⟨46, "DU/1991/350"⟩, ⟨47, "DU/2004/2135"⟩, ⟨48, "DU/1998/887"⟩, ⟨50, "DU/2021/1535"⟩, ⟨50, "DU/2021/1621"⟩, ⟨50, "DU/1991/24"⟩, ⟨51, "DU/2020/2320"⟩, ⟨51, "DU/1994/36"⟩, ⟨52, "DU/2020/2320"⟩, ⟨52, "DU/1994/214"⟩, ⟨53, "DU/1998/1118"⟩, ⟨66, "DU/2003/2255"⟩, ⟨71, "DU/2019/303"⟩, ⟨72, "DU/1998/1118"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨8, "DU/1989/149"⟩, ⟨8, "DU/2020/111"⟩, ⟨8, "DU/2021/2270"⟩, ⟨46, "DU/2021/1128"⟩, ⟨47, "DU/2021/1285"⟩, ⟨48, "DU/2021/423"⟩, ⟨50, "DU/2021/266"⟩, ⟨51, "DU/2020/586"⟩, ⟨52, "DU/2020/723"⟩, ⟨53, "DU/2021/291"⟩, ⟨72, "DU/2021/291"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_2314
