import PlLaw.Ext

/-! DU/2019/1798: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1798
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2005/551" => .obowiazujacy
  | "DU/2010/226" => .obowiazujacy
  | "DU/2015/1272" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2000/1037"⟩, ⟨79, "DU/1964/296"⟩, ⟨79, "DU/2000/1037"⟩, ⟨80, "DU/1966/151"⟩, ⟨90, "DU/1991/350"⟩, ⟨91, "DU/1992/86"⟩, ⟨92, "DU/1997/769"⟩, ⟨99, "DU/2005/551"⟩, ⟨101, "DU/2005/1538"⟩, ⟨101, "DU/2000/1037"⟩, ⟨102, "DU/2005/1538"⟩, ⟨106, "DU/2000/1037"⟩, ⟨115, "DU/2000/1037"⟩, ⟨117, "DU/2005/1539"⟩, ⟨125, "DU/2010/226"⟩, ⟨130, "DU/2015/238"⟩, ⟨133, "DU/2015/1272"⟩, ⟨134, "DU/2016/996"⟩, ⟨162, "DU/2016/2260"⟩, ⟨171, "DU/1964/296"⟩, ⟨171, "DU/1992/86"⟩, ⟨171, "DU/2005/1538"⟩, ⟨171, "DU/2010/226"⟩, ⟨171, "DU/2016/996"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1798
