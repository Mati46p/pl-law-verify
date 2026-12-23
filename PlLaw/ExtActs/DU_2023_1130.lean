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
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/2009/1240"⟩, ⟨4, "DU/2009/1240"⟩, ⟨6, "DU/2004/76"⟩, ⟨7, "DU/2004/535"⟩, ⟨8, "DU/2004/535"⟩, ⟨12, "DU/1997/926"⟩, ⟨15, "DU/1960/168"⟩, ⟨16, "DU/1966/151"⟩, ⟨24, "DU/1966/151"⟩, ⟨28, "DU/1993/211"⟩, ⟨57, "DU/2000/983"⟩, ⟨58, "DU/2004/897"⟩, ⟨58, "DU/2004/386"⟩, ⟨59, "DU/2003/2221"⟩, ⟨60, "DU/2018/2073"⟩, ⟨61, "DU/1982/210"⟩, ⟨62, "DU/1982/217"⟩, ⟨71, "DU/2003/535"⟩, ⟨71, "DU/2015/978"⟩, ⟨73, "DU/2015/978"⟩, ⟨80, "DU/2003/535"⟩, ⟨85, "DU/2018/647"⟩, ⟨104, "DU/2018/649"⟩, ⟨117, "DU/1960/168"⟩, ⟨130, "DU/2004/1291"⟩, ⟨131, "DU/2004/1291"⟩, ⟨147, "DU/2003/535"⟩, ⟨151, "DU/1997/926"⟩, ⟨155, "DU/1966/151"⟩, ⟨159, "DU/2005/1398"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1130
