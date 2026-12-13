import PlLaw.Ext

/-! DU/2008/730: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2008_730
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1984/268" => .obowiazujacy
  | "DU/1985/170" => .uchylony
  | "DU/1991/31" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2001/388" => .uchylony
  | "DU/2002/1682" => .obowiazujacy
  | "DU/2002/665" => .uchylony
  | "DU/2002/694" => .uchylony
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/2390" => .uchylony
  | "DU/2005/1484" => .uchylony
  | "DU/2006/723" => .uchylony
  | "DU/2006/844" => .uchylony
  | "DU/2006/969" => .uchylony
  | "DU/2007/275" => .uchylony
  | "DU/2007/404" => .uchylony
  | "DU/2008/585" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨32, "DU/2008/585"⟩, ⟨32, "DU/2004/1291"⟩, ⟨99, "DU/2004/1291"⟩, ⟨101, "DU/2004/1291"⟩, ⟨110, "DU/1994/591"⟩, ⟨112, "DU/1994/591"⟩, ⟨139, "DU/1997/939"⟩, ⟨151, "DU/2004/1546"⟩, ⟨165, "DU/2004/1546"⟩, ⟨224, "DU/1984/268"⟩, ⟨228, "DU/1991/31"⟩, ⟨231, "DU/2000/1158"⟩, ⟨234, "DU/2002/1682"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨6, "DU/2004/2390"⟩, ⟨12, "DU/2004/2390"⟩, ⟨17, "DU/2004/2390"⟩, ⟨32, "DU/2007/404"⟩, ⟨110, "DU/2002/694"⟩, ⟨139, "DU/2002/665"⟩, ⟨171, "DU/2001/388"⟩, ⟨171, "DU/1985/170"⟩, ⟨224, "DU/2006/969"⟩, ⟨227, "DU/2001/388"⟩, ⟨227, "DU/1985/170"⟩, ⟨228, "DU/2006/844"⟩, ⟨231, "DU/2007/275"⟩, ⟨237, "DU/2004/2390"⟩, ⟨238, "DU/2005/1484"⟩, ⟨238, "DU/2006/723"⟩, ⟨239, "DU/2005/1484"⟩, ⟨240, "DU/2005/1484"⟩, ⟨242, "DU/2005/1484"⟩, ⟨243, "DU/2005/1484"⟩, ⟨244, "DU/2005/1484"⟩, ⟨280, "DU/2005/1484"⟩, ⟨282, "DU/2005/1484"⟩, ⟨282, "DU/2006/723"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_730
