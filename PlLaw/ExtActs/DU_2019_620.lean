import PlLaw.Ext

/-! DU/2019/620: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_620
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/939" => .obowiazujacy
  | "DU/2001/1351" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/1997/939"⟩, ⟨13, "DU/1997/939"⟩, ⟨14, "DU/1997/939"⟩, ⟨14, "DU/2012/855"⟩, ⟨16, "DU/2011/1175"⟩, ⟨20, "DU/2011/1175"⟩, ⟨23, "DU/2001/1351"⟩, ⟨25, "DU/2015/1844"⟩, ⟨30, "DU/2015/1844"⟩, ⟨41, "DU/2015/1844"⟩, ⟨42, "DU/2015/1844"⟩, ⟨45, "DU/2005/1538"⟩, ⟨47, "DU/2005/1538"⟩, ⟨52, "DU/2005/1538"⟩, ⟨54, "DU/2004/1546"⟩, ⟨55, "DU/2004/1546"⟩, ⟨56, "DU/2004/1546"⟩, ⟨59, "DU/2006/1119"⟩, ⟨59, "DU/2005/1537"⟩, ⟨60, "DU/2015/1844"⟩, ⟨63, "DU/2006/1119"⟩, ⟨64, "DU/2006/1119"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_620
