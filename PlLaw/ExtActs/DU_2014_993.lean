import PlLaw.Ext

/-! DU/2014/993: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_993
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1991/179" => .obowiazujacy
  | "DU/1991/27" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/2001/1083" => .uchylony
  | "DU/2001/42" => .obowiazujacy
  | "DU/2001/509" => .obowiazujacy
  | "DU/2008/856" => .uchylony
  | "DU/2009/767" => .uchylony
  | "DU/2011/1376" => .uchylony
  | "DU/2011/925" => .uchylony
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2013/932" => .uchylony
  | "DU/2014/164" => .uchylony
  | "DU/2014/174" => .uchylony
  | "DU/2014/635" => .uchylony
  | "DU/2014/637" => .uchylony
  | "DU/2014/768" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1982/124"⟩, ⟨9, "DU/1982/145"⟩, ⟨17, "DU/1991/27"⟩, ⟨29, "DU/1991/91"⟩, ⟨43, "DU/1991/179"⟩, ⟨63, "DU/2013/1650"⟩, ⟨63, "DU/2014/768"⟩, ⟨63, "DU/2001/42"⟩, ⟨69, "DU/2013/1650"⟩, ⟨69, "DU/2001/509"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2014/635"⟩, ⟨9, "DU/2014/637"⟩, ⟨17, "DU/2009/767"⟩, ⟨29, "DU/2014/164"⟩, ⟨43, "DU/2008/856"⟩, ⟨49, "DU/2011/1376"⟩, ⟨49, "DU/1997/882"⟩, ⟨63, "DU/2013/932"⟩, ⟨69, "DU/2011/925"⟩, ⟨82, "DU/2014/174"⟩, ⟨82, "DU/2001/1083"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_993
