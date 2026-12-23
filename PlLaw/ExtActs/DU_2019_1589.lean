import PlLaw.Ext

/-! DU/2019/1589: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1589
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨17, "DU/1989/163"⟩, ⟨19, "DU/2019/2019"⟩, ⟨20, "DU/1997/741"⟩, ⟨22, "DU/1997/741"⟩, ⟨31, "DU/2008/1227"⟩, ⟨32, "DU/2003/1568"⟩, ⟨45, "DU/1994/414"⟩, ⟨48, "DU/1997/741"⟩, ⟨55, "DU/1995/78"⟩, ⟨55, "DU/2017/1566"⟩, ⟨58, "DU/1985/60"⟩, ⟨59, "DU/2003/789"⟩, ⟨61, "DU/1997/44"⟩, ⟨62, "DU/1991/131"⟩, ⟨64, "DU/1989/163"⟩, ⟨80, "DU/1997/741"⟩, ⟨82, "DU/2003/717"⟩, ⟨90, "DU/1960/168"⟩, ⟨91, "DU/1994/414"⟩, ⟨92, "DU/2015/1777"⟩, ⟨115, "DU/1997/741"⟩, ⟨125, "DU/1960/168"⟩, ⟨127, "DU/2008/1227"⟩, ⟨128, "DU/2008/1227"⟩, ⟨130, "DU/2003/717"⟩, ⟨140, "DU/2004/880"⟩, ⟨150, "DU/2017/1566"⟩, ⟨151, "DU/2017/1566"⟩, ⟨157, "DU/2008/1227"⟩, ⟨172, "DU/1997/44"⟩, ⟨173, "DU/1997/741"⟩, ⟨191, "DU/1997/741"⟩, ⟨194, "DU/2017/1566"⟩, ⟨196, "DU/1995/78"⟩, ⟨198, "DU/1997/741"⟩, ⟨204, "DU/1960/168"⟩, ⟨206, "DU/1960/168"⟩, ⟨208, "DU/2002/1270"⟩, ⟨212, "DU/1960/168"⟩, ⟨213, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1589
