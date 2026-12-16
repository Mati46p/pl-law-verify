import PlLaw.Ext

/-! DU/2022/1250: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1250
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1995/243" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1361" => .uchylony
  | "DU/2009/666" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2015/1688" => .obowiazujacy
  | "DU/2022/1250" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨16, "DU/1995/243"⟩, ⟨17, "DU/2013/21"⟩, ⟨17, "DU/2001/627"⟩, ⟨22, "DU/2011/1368"⟩, ⟨24, "DU/1997/44"⟩, ⟨26, "DU/1997/44"⟩, ⟨36, "DU/2009/666"⟩, ⟨36, "DU/2015/1688"⟩, ⟨43, "DU/2002/1204"⟩, ⟨62, "DU/2002/1204"⟩, ⟨87, "DU/1997/44"⟩, ⟨119, "DU/1997/44"⟩, ⟨148, "DU/1996/622"⟩, ⟨158, "DU/1996/622"⟩, ⟨182, "DU/1997/44"⟩, ⟨193, "DU/1997/44"⟩, ⟨229, "DU/1997/44"⟩, ⟨255, "DU/2001/1148"⟩, ⟨271, "DU/1960/168"⟩, ⟨272, "DU/1991/131"⟩, ⟨272, "DU/2022/1250"⟩, ⟨273, "DU/1995/243"⟩, ⟨277, "DU/2022/1250"⟩, ⟨286, "DU/2013/21"⟩, ⟨286, "DU/2022/1250"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨277, "DU/2002/1361"⟩, ⟨280, "DU/2002/1361"⟩, ⟨300, "DU/2002/1361"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1250
