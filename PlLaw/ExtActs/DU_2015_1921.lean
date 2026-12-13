import PlLaw.Ext

/-! DU/2015/1921: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1921
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1996/492" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/154" => .uchylony
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2014/1411" => .uchylony
  | "DU/2014/253" => .uchylony
  | "DU/2015/1224" => .obowiazujacy
  | "DU/2015/1255" => .obowiazujacy
  | "DU/2015/1269" => .uchylony
  | "DU/2015/21" => .obowiazujacy
  | "DU/2015/812" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/2002/676"⟩, ⟨9, "DU/2002/676"⟩, ⟨9, "DU/2006/709"⟩, ⟨10, "DU/2002/676"⟩, ⟨15, "DU/2010/1228"⟩, ⟨15, "DU/2015/21"⟩, ⟨15, "DU/2015/1224"⟩, ⟨16, "DU/2010/1228"⟩, ⟨20, "DU/2011/1092"⟩, ⟨21, "DU/2010/1228"⟩, ⟨22, "DU/2002/676"⟩, ⟨22, "DU/2006/708"⟩, ⟨40, "DU/2002/676"⟩, ⟨41, "DU/2002/676"⟩, ⟨42, "DU/1996/492"⟩, ⟨43, "DU/2002/676"⟩, ⟨44, "DU/2002/676"⟩, ⟨44, "DU/2006/708"⟩, ⟨47, "DU/2002/676"⟩, ⟨48, "DU/2015/1255"⟩, ⟨48, "DU/1997/943"⟩, ⟨49, "DU/2006/708"⟩, ⟨52, "DU/2006/708"⟩, ⟨54, "DU/2010/1228"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/2010/154"⟩, ⟨9, "DU/2014/1411"⟩, ⟨9, "DU/2014/253"⟩, ⟨48, "DU/2015/812"⟩, ⟨48, "DU/2015/1269"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1921
