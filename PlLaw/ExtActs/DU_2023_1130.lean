import PlLaw.Ext

/-! DU/2023/1130: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1130
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1982/217" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/983" => .obowiazujacy
  | "DU/2003/2221" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/386" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/76" => .obowiazujacy
  | "DU/2004/897" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2018/2073" => .obowiazujacy
  | "DU/2018/647" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2024/1964" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/2009/1240"⟩, ⟨4, "DU/2009/1240"⟩, ⟨6, "DU/2004/76"⟩, ⟨7, "DU/2004/535"⟩, ⟨8, "DU/2004/535"⟩, ⟨11, "DU/1997/926"⟩, ⟨14, "DU/1960/168"⟩, ⟨15, "DU/1966/151"⟩, ⟨23, "DU/1966/151"⟩, ⟨26, "DU/1993/211"⟩, ⟨51, "DU/2000/983"⟩, ⟨52, "DU/2004/897"⟩, ⟨52, "DU/2004/386"⟩, ⟨53, "DU/2003/2221"⟩, ⟨54, "DU/2018/2073"⟩, ⟨55, "DU/1982/210"⟩, ⟨56, "DU/1982/217"⟩, ⟨59, "DU/2003/535"⟩, ⟨59, "DU/2015/978"⟩, ⟨61, "DU/2015/978"⟩, ⟨68, "DU/2003/535"⟩, ⟨72, "DU/2018/647"⟩, ⟨72, "DU/2003/535"⟩, ⟨90, "DU/2018/649"⟩, ⟨97, "DU/1960/168"⟩, ⟨101, "DU/2004/1291"⟩, ⟨111, "DU/2003/535"⟩, ⟨115, "DU/1997/926"⟩, ⟨119, "DU/1966/151"⟩, ⟨123, "DU/2005/1398"⟩, ⟨145, "DU/2024/1964"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1130
