import PlLaw.Ext

/-! DU/2017/777: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_777
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2014/1863" => .obowiazujacy
  | "DU/2015/1273" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/602"⟩, ⟨7, "DU/1997/776"⟩, ⟨9, "DU/2014/1863"⟩, ⟨10, "DU/1998/887"⟩, ⟨14, "DU/2003/2255"⟩, ⟨31, "DU/2004/593"⟩, ⟨36, "DU/2004/2135"⟩, ⟨40, "DU/2007/1378"⟩, ⟨56, "DU/2011/814"⟩, ⟨57, "DU/2014/1863"⟩, ⟨82, "DU/2015/1273"⟩, ⟨95, "DU/2016/195"⟩, ⟨99, "DU/2011/814"⟩, ⟨116, "DU/2011/814"⟩, ⟨130, "DU/1997/602"⟩, ⟨130, "DU/2003/2255"⟩, ⟨130, "DU/2014/1863"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨37, "DU/2005/1365"⟩, ⟨130, "DU/2005/1365"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_777
