import PlLaw.Ext

/-! DU/2026/1709: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_1709
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/340" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2010/963" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨15, "DU/1994/414"⟩, ⟨20, "DU/2003/789"⟩, ⟨29, "DU/2008/1227"⟩, ⟨31, "DU/2017/1566"⟩, ⟨32, "DU/2017/1566"⟩, ⟨33, "DU/1994/414"⟩, ⟨37, "DU/1989/163"⟩, ⟨39, "DU/2003/1568"⟩, ⟨40, "DU/2003/1568"⟩, ⟨48, "DU/2004/880"⟩, ⟨48, "DU/2003/1568"⟩, ⟨49, "DU/1995/78"⟩, ⟨52, "DU/1960/168"⟩, ⟨54, "DU/1991/131"⟩, ⟨56, "DU/2003/721"⟩, ⟨60, "DU/2003/721"⟩, ⟨62, "DU/2003/721"⟩, ⟨63, "DU/2003/721"⟩, ⟨65, "DU/2003/721"⟩, ⟨65, "DU/2017/1566"⟩, ⟨66, "DU/2017/1566"⟩, ⟨68, "DU/1991/444"⟩, ⟨68, "DU/2004/880"⟩, ⟨73, "DU/2003/789"⟩, ⟨76, "DU/2010/963"⟩, ⟨77, "DU/2010/963"⟩, ⟨79, "DU/2009/340"⟩, ⟨84, "DU/2008/1227"⟩, ⟨84, "DU/1960/168"⟩, ⟨86, "DU/1997/348"⟩, ⟨93, "DU/1997/741"⟩, ⟨96, "DU/1985/60"⟩, ⟨97, "DU/2010/675"⟩, ⟨103, "DU/1997/741"⟩, ⟨111, "DU/1997/741"⟩, ⟨113, "DU/1997/553"⟩, ⟨121, "DU/1994/414"⟩, ⟨124, "DU/1997/348"⟩, ⟨134, "DU/2011/981"⟩, ⟨139, "DU/2003/789"⟩, ⟨143, "DU/1997/741"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_1709
