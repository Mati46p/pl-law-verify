import PlLaw.Ext

/-! DU/2016/1265: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1265
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1999/636" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/177" => .uchylony
  | "DU/2007/589" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2013/395" => .uchylony
  | "DU/2013/885" => .uchylony
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2015/2008" => .uchylony
  | "DU/2015/2164" => .uchylony
  | "DU/2015/640" => .uchylony
  | "DU/2016/1020" => .obowiazujacy
  | "DU/2016/1165" => .obowiazujacy
  | "DU/2016/1250" => .obowiazujacy
  | "DU/2016/372" => .uchylony
  | "DU/2016/542" => .obowiazujacy
  | "DU/2016/645" => .uchylony
  | "DU/2016/691" => .obowiazujacy
  | "DU/2016/831" => .obowiazujacy
  | "DU/2016/868" => .obowiazujacy
  | "DU/2016/960" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2002/1679"⟩, ⟨17, "DU/2016/960"⟩, ⟨17, "DU/1999/636"⟩, ⟨18, "DU/2001/1148"⟩, ⟨19, "DU/2016/831"⟩, ⟨19, "DU/2016/996"⟩, ⟨19, "DU/2016/1020"⟩, ⟨19, "DU/2016/1250"⟩, ⟨22, "DU/2016/691"⟩, ⟨22, "DU/2016/868"⟩, ⟨25, "DU/2015/1240"⟩, ⟨25, "DU/2016/542"⟩, ⟨25, "DU/2016/691"⟩, ⟨25, "DU/2016/868"⟩, ⟨25, "DU/2016/1165"⟩, ⟨25, "DU/2007/589"⟩, ⟨43, "DU/2009/1240"⟩, ⟨48, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2015/2008"⟩, ⟨17, "DU/2016/372"⟩, ⟨18, "DU/2013/395"⟩, ⟨19, "DU/2015/2164"⟩, ⟨19, "DU/2004/177"⟩, ⟨22, "DU/2016/645"⟩, ⟨22, "DU/2004/1001"⟩, ⟨25, "DU/2015/640"⟩, ⟨43, "DU/2013/885"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1265
