import PlLaw.Ext

/-! DU/2017/2422: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_2422
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1996/622" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2009/666" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2014/1322" => .obowiazujacy
  | "DU/2015/1688" => .obowiazujacy
  | "DU/2016/1954" => .obowiazujacy
  | "DU/2016/1987" => .uchylony
  | "DU/2017/1289" => .uchylony
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/2056" => .obowiazujacy
  | "DU/2017/2361" => .obowiazujacy
  | "DU/2017/519" => .uchylony
  | "DU/2017/785" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/1954"⟩, ⟨0, "DU/2017/785"⟩, ⟨0, "DU/2017/1566"⟩, ⟨0, "DU/2017/2056"⟩, ⟨0, "DU/2013/21"⟩, ⟨56, "DU/2017/2056"⟩, ⟨56, "DU/2017/2361"⟩, ⟨56, "DU/1996/622"⟩, ⟨59, "DU/2017/2056"⟩, ⟨64, "DU/2001/627"⟩, ⟨72, "DU/2015/1688"⟩, ⟨72, "DU/2017/2056"⟩, ⟨73, "DU/2015/1688"⟩, ⟨76, "DU/2009/666"⟩, ⟨78, "DU/2009/666"⟩, ⟨79, "DU/2014/1322"⟩, ⟨79, "DU/2009/666"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/1987"⟩, ⟨56, "DU/2017/1289"⟩, ⟨64, "DU/2017/519"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_2422
