import PlLaw.Ext

/-! DU/2018/756: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_756
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1996/32" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2001/734" => .obowiazujacy
  | "DU/2002/1922" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1533" => .uchylony
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2006/1844" => .obowiazujacy
  | "DU/2011/1385" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2006/1844"⟩, ⟨12, "DU/1995/654"⟩, ⟨56, "DU/2001/733"⟩, ⟨67, "DU/2004/593"⟩, ⟨67, "DU/2011/887"⟩, ⟨114, "DU/1964/296"⟩, ⟨115, "DU/1995/433"⟩, ⟨118, "DU/1995/654"⟩, ⟨119, "DU/2001/734"⟩, ⟨122, "DU/2002/1922"⟩, ⟨123, "DU/2011/1385"⟩, ⟨128, "DU/2015/1777"⟩, ⟨128, "DU/2017/1529"⟩, ⟨129, "DU/2017/1529"⟩, ⟨157, "DU/2005/1539"⟩, ⟨227, "DU/1964/296"⟩, ⟨227, "DU/2001/734"⟩, ⟨227, "DU/2015/1777"⟩, ⟨229, "DU/1996/32"⟩, ⟨230, "DU/1996/32"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨209, "DU/2004/1533"⟩, ⟨229, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_756
