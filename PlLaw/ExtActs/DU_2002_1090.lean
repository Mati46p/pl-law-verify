import PlLaw.Ext

/-! DU/2002/1090: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1090
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1991/161" => .uchylony
  | "DU/1992/78" => .obowiazujacy
  | "DU/1993/127" => .obowiazujacy
  | "DU/1995/426" => .obowiazujacy
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/32" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/680" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1126" => .obowiazujacy
  | "DU/2000/1118" => .obowiazujacy
  | "DU/2000/1193" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1310" => .obowiazujacy
  | "DU/2000/1315" => .obowiazujacy
  | "DU/2001/1068" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/1368" => .obowiazujacy
  | "DU/2001/1403" => .uchylony
  | "DU/2001/1508" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/475" => .uchylony
  | "DU/2001/809" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/365" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/804" => .obowiazujacy
  | "DU/2002/984" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1996/32"⟩, ⟨0, "DU/1996/496"⟩, ⟨0, "DU/1997/508"⟩, ⟨0, "DU/1997/652"⟩, ⟨0, "DU/2000/27"⟩, ⟨0, "DU/2000/1310"⟩, ⟨0, "DU/2001/27"⟩, ⟨0, "DU/2001/1508"⟩, ⟨0, "DU/2002/253"⟩, ⟨32, "DU/1992/78"⟩, ⟨32, "DU/1993/127"⟩, ⟨32, "DU/1995/426"⟩, ⟨32, "DU/1996/189"⟩, ⟨32, "DU/1996/680"⟩, ⟨32, "DU/1997/926"⟩, ⟨32, "DU/1997/943"⟩, ⟨32, "DU/1998/1126"⟩, ⟨32, "DU/2000/1193"⟩, ⟨32, "DU/2000/1268"⟩, ⟨32, "DU/2000/1315"⟩, ⟨32, "DU/2001/809"⟩, ⟨32, "DU/2001/1068"⟩, ⟨32, "DU/2001/1353"⟩, ⟨32, "DU/2001/1368"⟩, ⟨32, "DU/2002/365"⟩, ⟨32, "DU/2002/676"⟩, ⟨32, "DU/2002/804"⟩, ⟨32, "DU/1966/151"⟩, ⟨33, "DU/2000/1118"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨32, "DU/1991/161"⟩, ⟨32, "DU/2002/984"⟩, ⟨33, "DU/2001/475"⟩, ⟨33, "DU/2001/1403"⟩, ⟨33, "DU/2002/984"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1090
