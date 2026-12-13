import PlLaw.Ext

/-! DU/2003/78: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_78
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/369" => .uchylony
  | "DU/1997/628" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/2000/272" => .uchylony
  | "DU/2000/960" => .uchylony
  | "DU/2001/1085" => .obowiazujacy
  | "DU/2001/1441" => .uchylony
  | "DU/2001/1793" => .obowiazujacy
  | "DU/2001/1800" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2001/610" => .obowiazujacy
  | "DU/2001/628" => .uchylony
  | "DU/2001/638" => .uchylony
  | "DU/2001/639" => .obowiazujacy
  | "DU/2001/811" => .obowiazujacy
  | "DU/2001/954" => .uchylony
  | "DU/2002/1143" => .uchylony
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2002/1196" => .obowiazujacy
  | "DU/2002/1671" => .uchylony
  | "DU/2002/1824" => .obowiazujacy
  | "DU/2002/365" => .obowiazujacy
  | "DU/2002/655" => .uchylony
  | "DU/2002/984" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2002/365"⟩, ⟨92, "DU/2001/639"⟩, ⟨128, "DU/2001/1085"⟩, ⟨128, "DU/2002/1196"⟩, ⟨156, "DU/1996/622"⟩, ⟨156, "DU/1997/770"⟩, ⟨156, "DU/2001/1085"⟩, ⟨156, "DU/2001/1800"⟩, ⟨168, "DU/1997/628"⟩, ⟨168, "DU/1998/1018"⟩, ⟨168, "DU/2000/986"⟩, ⟨168, "DU/2001/1085"⟩, ⟨168, "DU/2001/1793"⟩, ⟨173, "DU/2001/43"⟩, ⟨173, "DU/2001/610"⟩, ⟨173, "DU/2001/811"⟩, ⟨173, "DU/2001/1085"⟩, ⟨173, "DU/2002/1178"⟩, ⟨173, "DU/2002/1824"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2001/628"⟩, ⟨0, "DU/2002/984"⟩, ⟨0, "DU/2002/1671"⟩, ⟨76, "DU/2001/638"⟩, ⟨92, "DU/2002/984"⟩, ⟨156, "DU/1997/369"⟩, ⟨156, "DU/2000/272"⟩, ⟨156, "DU/2002/984"⟩, ⟨173, "DU/2000/960"⟩, ⟨173, "DU/2001/954"⟩, ⟨173, "DU/2001/1441"⟩, ⟨173, "DU/2002/655"⟩, ⟨173, "DU/2002/1143"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_78
