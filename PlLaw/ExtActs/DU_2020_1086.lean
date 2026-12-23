import PlLaw.Ext

/-! DU/2020/1086: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_1086
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/230" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/2018/646"⟩, ⟨10, "DU/1997/939"⟩, ⟨14, "DU/2018/646"⟩, ⟨27, "DU/1997/939"⟩, ⟨60, "DU/2020/568"⟩, ⟨64, "DU/2009/1240"⟩, ⟨97, "DU/2015/978"⟩, ⟨100, "DU/2015/978"⟩, ⟨108, "DU/2015/978"⟩, ⟨110, "DU/2015/978"⟩, ⟨111, "DU/2015/978"⟩, ⟨116, "DU/2015/978"⟩, ⟨120, "DU/2015/978"⟩, ⟨121, "DU/2015/978"⟩, ⟨130, "DU/2015/978"⟩, ⟨132, "DU/2015/978"⟩, ⟨139, "DU/2015/978"⟩, ⟨143, "DU/2003/535"⟩, ⟨144, "DU/2000/1037"⟩, ⟨145, "DU/1997/926"⟩, ⟨145, "DU/2003/535"⟩, ⟨146, "DU/2003/535"⟩, ⟨211, "DU/1982/230"⟩, ⟨212, "DU/1982/230"⟩, ⟨227, "DU/2018/1668"⟩, ⟨227, "DU/2016/2259"⟩, ⟨227, "DU/2018/1669"⟩, ⟨241, "DU/2003/873"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_1086
