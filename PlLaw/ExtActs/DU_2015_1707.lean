import PlLaw.Ext

/-! DU/2015/1707: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1707
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/1982/228" => .uchylony
  | "DU/1997/553" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2009/504" => .obowiazujacy
  | "DU/2013/395" => .uchylony
  | "DU/2013/611" => .uchylony
  | "DU/2014/382" => .uchylony
  | "DU/2015/1094" => .uchylony
  | "DU/2015/1418" => .obowiazujacy
  | "DU/2015/1485" => .obowiazujacy
  | "DU/2015/1634" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2009/504"⟩, ⟨51, "DU/2015/1485"⟩, ⟨51, "DU/2015/1634"⟩, ⟨51, "DU/1971/114"⟩, ⟨54, "DU/2015/1418"⟩, ⟨55, "DU/1997/553"⟩, ⟨56, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2013/611"⟩, ⟨51, "DU/2015/1094"⟩, ⟨54, "DU/2014/382"⟩, ⟨54, "DU/1982/228"⟩, ⟨56, "DU/2013/395"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1707
