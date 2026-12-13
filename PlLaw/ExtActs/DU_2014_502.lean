import PlLaw.Ext

/-! DU/2014/502: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_502
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1750" => .uchylony
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2006/710" => .obowiazujacy
  | "DU/2010/154" => .uchylony
  | "DU/2010/523" => .obowiazujacy
  | "DU/2010/593" => .uchylony
  | "DU/2011/1687" => .uchylony
  | "DU/2011/675" => .uchylony
  | "DU/2012/621" => .uchylony
  | "DU/2013/1340" => .uchylony
  | "DU/2013/1351" => .obowiazujacy
  | "DU/2013/666" => .uchylony
  | "DU/2013/667" => .uchylony
  | "DU/2014/170" => .uchylony
  | "DU/2014/173" => .uchylony
  | "DU/2014/253" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1990/179"⟩, ⟨14, "DU/1990/462"⟩, ⟨20, "DU/2013/1351"⟩, ⟨20, "DU/1991/400"⟩, ⟨43, "DU/2002/676"⟩, ⟨67, "DU/2006/708"⟩, ⟨76, "DU/2006/710"⟩, ⟨85, "DU/2010/523"⟩, ⟨94, "DU/1994/36"⟩, ⟨97, "DU/1994/214"⟩, ⟨98, "DU/2006/709"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2011/1687"⟩, ⟨14, "DU/2011/675"⟩, ⟨20, "DU/2013/1340"⟩, ⟨35, "DU/2014/170"⟩, ⟨35, "DU/2001/298"⟩, ⟨43, "DU/2010/154"⟩, ⟨52, "DU/2010/593"⟩, ⟨52, "DU/2003/1750"⟩, ⟨67, "DU/2012/621"⟩, ⟨85, "DU/2014/173"⟩, ⟨94, "DU/2013/666"⟩, ⟨97, "DU/2013/667"⟩, ⟨98, "DU/2014/253"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_502
