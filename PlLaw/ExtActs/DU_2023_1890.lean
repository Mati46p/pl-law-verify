import PlLaw.Ext

/-! DU/2023/1890: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1890
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2003/592" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2007/859" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/340" => .obowiazujacy
  | "DU/2010/963" => .obowiazujacy
  | "DU/2011/789" => .obowiazujacy
  | "DU/2015/1265" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2008/1227"⟩, ⟨9, "DU/2003/717"⟩, ⟨10, "DU/2004/880"⟩, ⟨29, "DU/2015/1265"⟩, ⟨84, "DU/1964/93"⟩, ⟨85, "DU/1994/414"⟩, ⟨86, "DU/2001/18"⟩, ⟨91, "DU/2001/627"⟩, ⟨94, "DU/2003/717"⟩, ⟨96, "DU/2008/1227"⟩, ⟨102, "DU/2003/721"⟩, ⟨103, "DU/1960/168"⟩, ⟨118, "DU/2003/592"⟩, ⟨119, "DU/2018/1089"⟩, ⟨120, "DU/2018/1089"⟩, ⟨121, "DU/2018/1089"⟩, ⟨122, "DU/2018/1089"⟩, ⟨123, "DU/2004/880"⟩, ⟨138, "DU/2007/859"⟩, ⟨149, "DU/1997/602"⟩, ⟨165, "DU/2010/963"⟩, ⟨169, "DU/2011/789"⟩, ⟨181, "DU/2001/18"⟩, ⟨181, "DU/2008/1227"⟩, ⟨186, "DU/2017/1566"⟩, ⟨190, "DU/2008/1227"⟩, ⟨191, "DU/2018/1089"⟩, ⟨198, "DU/2009/340"⟩, ⟨240, "DU/1964/93"⟩, ⟨240, "DU/2003/721"⟩, ⟨240, "DU/2007/859"⟩, ⟨240, "DU/2011/789"⟩, ⟨240, "DU/2018/1089"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1890
