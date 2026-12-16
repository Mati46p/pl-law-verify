import PlLaw.Ext

/-! DU/2002/1386: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1386
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1993/251" => .uchylony
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2002/1386" => .obowiazujacy
  | "DU/2004/2703" => .obowiazujacy
  | "DU/2005/1110" => .obowiazujacy
  | "DU/2006/1217" => .uchylony
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2011/1172" => .uchylony
  | "DU/2011/1378" => .obowiazujacy
  | "DU/2013/254" => .uchylony
  | "DU/2014/1662" => .obowiazujacy
  | "DU/2014/782" => .uchylony
  | "DU/2015/1045" => .obowiazujacy
  | "DU/2015/1224" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/1378"⟩, ⟨0, "DU/2015/1045"⟩, ⟨0, "DU/2015/1224"⟩, ⟨0, "DU/2002/1386"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/2004/2703"⟩, ⟨2, "DU/2005/1110"⟩, ⟨4, "DU/2008/1505"⟩, ⟨6, "DU/2004/2703"⟩, ⟨7, "DU/2005/1110"⟩, ⟨9, "DU/2008/1505"⟩, ⟨45, "DU/2014/1662"⟩, ⟨45, "DU/2015/1240"⟩, ⟨45, "DU/2001/1198"⟩, ⟨118, "DU/2001/1198"⟩, ⟨141, "DU/1964/93"⟩, ⟨147, "DU/2000/306"⟩, ⟨151, "DU/2001/1198"⟩, ⟨156, "DU/1964/93"⟩, ⟨168, "DU/1964/93"⟩, ⟨226, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2011/1172"⟩, ⟨3, "DU/2006/1217"⟩, ⟨8, "DU/2006/1217"⟩, ⟨45, "DU/2014/782"⟩, ⟨147, "DU/2013/254"⟩, ⟨230, "DU/1993/251"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1386
