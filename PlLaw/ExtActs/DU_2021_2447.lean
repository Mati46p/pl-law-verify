import PlLaw.Ext

/-! DU/2021/2447: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_2447
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/214" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2014/616" => .obowiazujacy
  | "DU/2018/1448" => .uchylony
  | "DU/2018/723" => .obowiazujacy
  | "DU/2019/2418" => .uchylony
  | "DU/2020/1400" => .uchylony
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/537" => .uchylony
  | "DU/2021/1023" => .obowiazujacy
  | "DU/2021/1132" => .uchylony
  | "DU/2021/1163" => .obowiazujacy
  | "DU/2021/1233" => .uchylony
  | "DU/2021/1535" => .obowiazujacy
  | "DU/2021/1844" => .uchylony
  | "DU/2021/1882" => .uchylony
  | "DU/2021/2140" => .obowiazujacy
  | "DU/2021/2333" => .obowiazujacy
  | "DU/2021/2345" => .uchylony
  | "DU/2021/2439" => .uchylony
  | "DU/2021/355" => .obowiazujacy
  | "DU/2021/534" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/2333"⟩, ⟨0, "DU/1990/179"⟩, ⟨46, "DU/1982/214"⟩, ⟨47, "DU/1997/553"⟩, ⟨48, "DU/2021/1023"⟩, ⟨48, "DU/1997/555"⟩, ⟨52, "DU/1997/939"⟩, ⟨56, "DU/2020/2320"⟩, ⟨56, "DU/2021/355"⟩, ⟨56, "DU/2021/2140"⟩, ⟨56, "DU/2005/1537"⟩, ⟨59, "DU/2008/1505"⟩, ⟨60, "DU/2021/2140"⟩, ⟨60, "DU/2012/855"⟩, ⟨64, "DU/2013/628"⟩, ⟨65, "DU/2014/616"⟩, ⟨68, "DU/2021/1163"⟩, ⟨68, "DU/2021/1535"⟩, ⟨68, "DU/2018/723"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/1882"⟩, ⟨46, "DU/2020/537"⟩, ⟨47, "DU/2021/2345"⟩, ⟨48, "DU/2021/534"⟩, ⟨52, "DU/2021/2439"⟩, ⟨56, "DU/2020/1400"⟩, ⟨59, "DU/2021/1233"⟩, ⟨60, "DU/2021/1844"⟩, ⟨64, "DU/2019/2418"⟩, ⟨65, "DU/2018/1448"⟩, ⟨68, "DU/2021/1132"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_2447
