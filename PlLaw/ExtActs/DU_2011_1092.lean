import PlLaw.Ext

/-! DU/2011/1092: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_1092
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1967/220" => .uchylony
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/593" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1996/493" => .uchylony
  | "DU/1996/56" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/2000/1071" => .uchylony
  | "DU/2001/856" => .uchylony
  | "DU/2003/199" => .uchylony
  | "DU/2004/2416" => .uchylony
  | "DU/2005/1365" => .uchylony
  | "DU/2005/565" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1241" => .obowiazujacy
  | "DU/2009/1706" => .obowiazujacy
  | "DU/2009/206" => .obowiazujacy
  | "DU/2010/1014" => .obowiazujacy
  | "DU/2010/1367" => .uchylony
  | "DU/2010/1623" => .uchylony
  | "DU/2010/1726" => .obowiazujacy
  | "DU/2010/615" => .uchylony
  | "DU/2010/616" => .obowiazujacy
  | "DU/2010/617" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2011/1016" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/114" => .obowiazujacy
  | "DU/2011/451" => .obowiazujacy
  | "DU/2011/455" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨51, "DU/1960/168"⟩, ⟨247, "DU/1994/414"⟩, ⟨250, "DU/1994/593"⟩, ⟨253, "DU/2011/114"⟩, ⟨253, "DU/1995/433"⟩, ⟨256, "DU/1996/56"⟩, ⟨260, "DU/1996/492"⟩, ⟨266, "DU/1997/557"⟩, ⟨267, "DU/2005/565"⟩, ⟨276, "DU/2008/1505"⟩, ⟨276, "DU/2009/1241"⟩, ⟨276, "DU/2009/1706"⟩, ⟨276, "DU/2011/451"⟩, ⟨277, "DU/2009/206"⟩, ⟨280, "DU/2009/1240"⟩, ⟨281, "DU/2011/455"⟩, ⟨285, "DU/2010/616"⟩, ⟨285, "DU/2010/1726"⟩, ⟨285, "DU/2011/455"⟩, ⟨286, "DU/2010/617"⟩, ⟨286, "DU/2010/1726"⟩, ⟨287, "DU/2010/618"⟩, ⟨287, "DU/2011/654"⟩, ⟨296, "DU/2010/857"⟩, ⟨296, "DU/2010/1014"⟩, ⟨296, "DU/2011/1016"⟩, ⟨301, "DU/2011/654"⟩, ⟨301, "DU/2011/887"⟩, ⟨301, "DU/2011/1039"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨51, "DU/2000/1071"⟩, ⟨239, "DU/2004/2416"⟩, ⟨239, "DU/1967/220"⟩, ⟨247, "DU/2010/1623"⟩, ⟨250, "DU/2001/856"⟩, ⟨253, "DU/2010/1367"⟩, ⟨257, "DU/1996/493"⟩, ⟨260, "DU/2003/199"⟩, ⟨273, "DU/2005/1365"⟩, ⟨281, "DU/2010/615"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_1092
