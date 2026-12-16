import PlLaw.Ext

/-! DU/1997/940: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_940
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/871" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/344" => .uchylony
  | "DU/2021/1899" => .uchylony
  | "DU/2021/1983" => .uchylony
  | "DU/2021/2140" => .obowiazujacy
  | "DU/2022/1302" => .uchylony
  | "DU/2022/133" => .uchylony
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2022/1500" => .uchylony
  | "DU/2022/1520" => .uchylony
  | "DU/2022/1634" => .uchylony
  | "DU/2022/1846" => .obowiazujacy
  | "DU/2022/1933" => .obowiazujacy
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2244" => .uchylony
  | "DU/2022/2253" => .uchylony
  | "DU/2022/2324" => .uchylony
  | "DU/2022/2339" => .obowiazujacy
  | "DU/2022/581" => .uchylony
  | "DU/2022/872" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/872"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1997/940"⟩, ⟨1, "DU/2022/872"⟩, ⟨13, "DU/2022/1488"⟩, ⟨13, "DU/2022/1933"⟩, ⟨13, "DU/2022/2185"⟩, ⟨13, "DU/2005/1538"⟩, ⟨15, "DU/2016/996"⟩, ⟨19, "DU/2003/535"⟩, ⟨34, "DU/2009/1240"⟩, ⟨40, "DU/2005/1538"⟩, ⟨41, "DU/2005/1538"⟩, ⟨54, "DU/2003/535"⟩, ⟨56, "DU/2003/535"⟩, ⟨57, "DU/2003/535"⟩, ⟨60, "DU/2003/535"⟩, ⟨66, "DU/2021/2140"⟩, ⟨66, "DU/2022/872"⟩, ⟨66, "DU/2022/1488"⟩, ⟨66, "DU/2005/1539"⟩, ⟨68, "DU/2005/1538"⟩, ⟨69, "DU/2015/238"⟩, ⟨94, "DU/2022/2339"⟩, ⟨94, "DU/1997/939"⟩, ⟨95, "DU/1997/939"⟩, ⟨97, "DU/1997/939"⟩, ⟨98, "DU/1997/939"⟩, ⟨147, "DU/1997/939"⟩, ⟨159, "DU/1997/939"⟩, ⟨169, "DU/1997/939"⟩, ⟨169, "DU/2005/1538"⟩, ⟨173, "DU/2003/535"⟩, ⟨174, "DU/2016/996"⟩, ⟨175, "DU/2003/535"⟩, ⟨205, "DU/2022/1846"⟩, ⟨205, "DU/2022/2185"⟩, ⟨205, "DU/1997/741"⟩, ⟨217, "DU/2004/871"⟩, ⟨226, "DU/2003/535"⟩, ⟨256, "DU/2017/1089"⟩, ⟨283, "DU/1974/141"⟩, ⟨286, "DU/1997/939"⟩, ⟨307, "DU/2003/535"⟩, ⟨308, "DU/2002/1204"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/581"⟩, ⟨13, "DU/2022/1500"⟩, ⟨15, "DU/2022/2253"⟩, ⟨19, "DU/2022/1520"⟩, ⟨34, "DU/2022/1634"⟩, ⟨66, "DU/2021/1983"⟩, ⟨69, "DU/2022/2244"⟩, ⟨94, "DU/2022/2324"⟩, ⟨205, "DU/2021/1899"⟩, ⟨217, "DU/2022/133"⟩, ⟨256, "DU/2022/1302"⟩, ⟨308, "DU/2020/344"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_940
