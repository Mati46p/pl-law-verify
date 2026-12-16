import PlLaw.Ext

/-! DU/2012/891: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_891
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2012/891" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2018/2014" => .uchylony
  | "DU/2018/2244" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1123" => .obowiazujacy
  | "DU/2019/1145" => .uchylony
  | "DU/2019/1186" => .uchylony
  | "DU/2019/1292" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2019/1649" => .obowiazujacy
  | "DU/2019/1843" => .uchylony
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/2020" => .obowiazujacy
  | "DU/2019/2217" => .obowiazujacy
  | "DU/2019/243" => .uchylony
  | "DU/2019/2473" => .obowiazujacy
  | "DU/2019/498" => .uchylony
  | "DU/2019/580" => .uchylony
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/869" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2012/891"⟩, ⟨1, "DU/2019/730"⟩, ⟨2, "DU/2019/2020"⟩, ⟨4, "DU/2019/730"⟩, ⟨5, "DU/2019/2020"⟩, ⟨8, "DU/2019/1495"⟩, ⟨8, "DU/1964/93"⟩, ⟨10, "DU/2019/2019"⟩, ⟨12, "DU/2019/2019"⟩, ⟨15, "DU/2019/1495"⟩, ⟨15, "DU/2018/646"⟩, ⟨19, "DU/1994/414"⟩, ⟨20, "DU/2019/2019"⟩, ⟨20, "DU/1994/414"⟩, ⟨24, "DU/2003/535"⟩, ⟨35, "DU/2003/535"⟩, ⟨40, "DU/2003/535"⟩, ⟨41, "DU/2015/978"⟩, ⟨42, "DU/2015/978"⟩, ⟨50, "DU/2019/2019"⟩, ⟨59, "DU/2019/2019"⟩, ⟨64, "DU/2018/2244"⟩, ⟨64, "DU/2019/730"⟩, ⟨64, "DU/2019/1123"⟩, ⟨64, "DU/2019/2020"⟩, ⟨64, "DU/2019/2217"⟩, ⟨64, "DU/1994/627"⟩, ⟨69, "DU/2019/1622"⟩, ⟨69, "DU/2019/1649"⟩, ⟨69, "DU/2019/2020"⟩, ⟨69, "DU/2019/2473"⟩, ⟨69, "DU/2009/1240"⟩, ⟨70, "DU/1994/627"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/580"⟩, ⟨8, "DU/2019/1145"⟩, ⟨9, "DU/2019/1843"⟩, ⟨9, "DU/2004/177"⟩, ⟨11, "DU/2019/1186"⟩, ⟨11, "DU/2004/177"⟩, ⟨12, "DU/2019/1186"⟩, ⟨15, "DU/2019/1292"⟩, ⟨19, "DU/2004/177"⟩, ⟨24, "DU/2019/498"⟩, ⟨41, "DU/2019/243"⟩, ⟨49, "DU/2004/177"⟩, ⟨58, "DU/2004/177"⟩, ⟨64, "DU/2018/2014"⟩, ⟨69, "DU/2019/869"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_891
