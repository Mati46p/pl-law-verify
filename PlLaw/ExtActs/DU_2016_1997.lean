import PlLaw.Ext

/-! DU/2016/1997: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1997
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2001/1351" => .obowiazujacy
  | "DU/2003/594" => .obowiazujacy
  | "DU/2004/1807" => .uchylony
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2013/1036" => .obowiazujacy
  | "DU/2013/908" => .uchylony
  | "DU/2015/1513" => .obowiazujacy
  | "DU/2015/855" => .obowiazujacy
  | "DU/2016/1224" => .uchylony
  | "DU/2016/1572" => .uchylony
  | "DU/2016/1636" => .uchylony
  | "DU/2016/174" => .uchylony
  | "DU/2016/1787" => .uchylony
  | "DU/2016/1823" => .obowiazujacy
  | "DU/2016/1829" => .uchylony
  | "DU/2016/1910" => .uchylony
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/1988" => .uchylony
  | "DU/2016/615" => .obowiazujacy
  | "DU/2016/888" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/1175"⟩, ⟨42, "DU/1997/553"⟩, ⟨56, "DU/2013/1036"⟩, ⟨56, "DU/2015/855"⟩, ⟨56, "DU/2015/1513"⟩, ⟨56, "DU/2016/996"⟩, ⟨56, "DU/1997/938"⟩, ⟨57, "DU/2016/1948"⟩, ⟨57, "DU/1997/939"⟩, ⟨71, "DU/2001/1351"⟩, ⟨103, "DU/2003/594"⟩, ⟨104, "DU/2016/1948"⟩, ⟨107, "DU/2016/1948"⟩, ⟨107, "DU/2005/1538"⟩, ⟨112, "DU/2016/615"⟩, ⟨112, "DU/2016/888"⟩, ⟨112, "DU/2016/996"⟩, ⟨112, "DU/2016/1823"⟩, ⟨112, "DU/2016/1948"⟩, ⟨112, "DU/2006/1119"⟩, ⟨113, "DU/2016/1948"⟩, ⟨113, "DU/2012/855"⟩, ⟨129, "DU/2016/996"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/1572"⟩, ⟨56, "DU/2013/908"⟩, ⟨57, "DU/2016/1988"⟩, ⟨71, "DU/2016/1224"⟩, ⟨103, "DU/2016/1787"⟩, ⟨104, "DU/2016/1829"⟩, ⟨104, "DU/2004/1807"⟩, ⟨107, "DU/2016/1636"⟩, ⟨112, "DU/2016/174"⟩, ⟨113, "DU/2016/1910"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1997
