import PlLaw.Ext

/-! DU/2023/535: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_535
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/1493" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2021/2490" => .obowiazujacy
  | "DU/2022/1" => .obowiazujacy
  | "DU/2023/289" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2005/1493"⟩, ⟨57, "DU/1964/296"⟩, ⟨61, "DU/1971/114"⟩, ⟨64, "DU/1982/230"⟩, ⟨65, "DU/1990/179"⟩, ⟨73, "DU/1997/555"⟩, ⟨74, "DU/1999/549"⟩, ⟨78, "DU/2001/1353"⟩, ⟨91, "DU/2004/535"⟩, ⟨94, "DU/2004/593"⟩, ⟨97, "DU/2011/887"⟩, ⟨101, "DU/2019/1622"⟩, ⟨101, "DU/2022/1"⟩, ⟨101, "DU/2021/2490"⟩, ⟨102, "DU/2023/289"⟩, ⟨104, "DU/1997/555"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_535
