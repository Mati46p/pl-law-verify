import PlLaw.Ext

/-! DU/2021/2269: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_2269
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2018/317" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2021/1093" => .obowiazujacy
  | "DU/2021/110" => .uchylony
  | "DU/2021/1128" => .uchylony
  | "DU/2021/1129" => .uchylony
  | "DU/2021/1212" => .uchylony
  | "DU/2021/1420" => .uchylony
  | "DU/2021/1505" => .obowiazujacy
  | "DU/2021/1598" => .obowiazujacy
  | "DU/2021/1642" => .obowiazujacy
  | "DU/2021/1800" => .uchylony
  | "DU/2021/1873" => .obowiazujacy
  | "DU/2021/1927" => .obowiazujacy
  | "DU/2021/1973" => .uchylony
  | "DU/2021/1997" => .obowiazujacy
  | "DU/2021/2008" => .uchylony
  | "DU/2021/2052" => .obowiazujacy
  | "DU/2021/2054" => .obowiazujacy
  | "DU/2021/2095" => .uchylony
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2021/2106" => .obowiazujacy
  | "DU/2021/2120" => .obowiazujacy
  | "DU/2021/2127" => .obowiazujacy
  | "DU/2021/2133" => .obowiazujacy
  | "DU/2021/2262" => .obowiazujacy
  | "DU/2021/272" => .uchylony
  | "DU/2021/450" => .uchylony
  | "DU/2021/716" => .uchylony
  | "DU/2021/868" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/1093"⟩, ⟨0, "DU/2018/317"⟩, ⟨55, "DU/1997/602"⟩, ⟨83, "DU/1997/602"⟩, ⟨84, "DU/1997/602"⟩, ⟨90, "DU/2021/2052"⟩, ⟨90, "DU/1971/114"⟩, ⟨91, "DU/1991/350"⟩, ⟨96, "DU/2021/1927"⟩, ⟨96, "DU/2021/2105"⟩, ⟨96, "DU/2021/2106"⟩, ⟨96, "DU/1992/86"⟩, ⟨101, "DU/2021/868"⟩, ⟨101, "DU/2021/1093"⟩, ⟨101, "DU/2021/1505"⟩, ⟨101, "DU/2021/1642"⟩, ⟨101, "DU/2021/1873"⟩, ⟨101, "DU/1997/348"⟩, ⟨109, "DU/1997/602"⟩, ⟨110, "DU/2000/1321"⟩, ⟨115, "DU/2021/2127"⟩, ⟨115, "DU/2001/627"⟩, ⟨122, "DU/2021/1997"⟩, ⟨122, "DU/2011/151"⟩, ⟨123, "DU/2011/981"⟩, ⟨124, "DU/2021/1598"⟩, ⟨124, "DU/2021/2054"⟩, ⟨124, "DU/2019/2019"⟩, ⟨128, "DU/2021/2120"⟩, ⟨128, "DU/2021/2133"⟩, ⟨128, "DU/2021/2262"⟩, ⟨128, "DU/2020/374"⟩, ⟨129, "DU/2021/1093"⟩, ⟨129, "DU/2021/1505"⟩, ⟨129, "DU/2021/1642"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/110"⟩, ⟨90, "DU/2021/2008"⟩, ⟨91, "DU/2021/1128"⟩, ⟨96, "DU/2021/1800"⟩, ⟨101, "DU/2021/716"⟩, ⟨109, "DU/2021/450"⟩, ⟨110, "DU/2021/272"⟩, ⟨115, "DU/2021/1973"⟩, ⟨122, "DU/2021/1212"⟩, ⟨123, "DU/2021/1420"⟩, ⟨124, "DU/2021/1129"⟩, ⟨128, "DU/2021/2095"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_2269
