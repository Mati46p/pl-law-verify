import PlLaw.Ext

/-! DU/2018/1039: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1039
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/708" => .obowiazujacy
  | "DU/2017/768" => .obowiazujacy
  | "DU/2018/12" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2017/708"⟩, ⟨92, "DU/1990/179"⟩, ⟨93, "DU/1997/926"⟩, ⟨94, "DU/2001/1148"⟩, ⟨95, "DU/2001/1371"⟩, ⟨105, "DU/2001/1381"⟩, ⟨134, "DU/2009/11"⟩, ⟨135, "DU/2011/151"⟩, ⟨136, "DU/2016/1947"⟩, ⟨139, "DU/2017/708"⟩, ⟨139, "DU/2017/768"⟩, ⟨148, "DU/2018/12"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1039
