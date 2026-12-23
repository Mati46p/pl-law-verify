import PlLaw.Ext

/-! DU/2015/277: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_277
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/49" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/25" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/811" => .obowiazujacy
  | "DU/2002/1661" => .obowiazujacy
  | "DU/2004/1807" => .uchylony
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2007/233" => .uchylony
  | "DU/2007/493" => .obowiazujacy
  | "DU/2007/589" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/271" => .uchylony
  | "DU/2009/97" => .obowiazujacy
  | "DU/2011/1263" => .uchylony
  | "DU/2012/404" => .uchylony
  | "DU/2013/1232" => .uchylony
  | "DU/2013/1235" => .uchylony
  | "DU/2013/672" => .uchylony
  | "DU/2013/686" => .uchylony
  | "DU/2013/743" => .uchylony
  | "DU/2013/888" => .obowiazujacy
  | "DU/2014/1101" => .obowiazujacy
  | "DU/2014/1417" => .uchylony
  | "DU/2014/148" => .uchylony
  | "DU/2014/1628" => .uchylony
  | "DU/2014/1789" => .uchylony
  | "DU/2015/28" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2009/97"⟩, ⟨0, "DU/2001/811"⟩, ⟨69, "DU/1985/49"⟩, ⟨73, "DU/2013/888"⟩, ⟨73, "DU/2014/1101"⟩, ⟨73, "DU/1991/335"⟩, ⟨74, "DU/1997/943"⟩, ⟨75, "DU/2014/1101"⟩, ⟨75, "DU/2001/25"⟩, ⟨76, "DU/2001/627"⟩, ⟨79, "DU/2001/1381"⟩, ⟨80, "DU/2015/28"⟩, ⟨80, "DU/2002/1661"⟩, ⟨82, "DU/2006/1635"⟩, ⟨83, "DU/2007/493"⟩, ⟨84, "DU/2007/589"⟩, ⟨85, "DU/2008/1227"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2007/233"⟩, ⟨69, "DU/2011/1263"⟩, ⟨73, "DU/2013/686"⟩, ⟨74, "DU/2013/743"⟩, ⟨75, "DU/2014/148"⟩, ⟨76, "DU/2013/1232"⟩, ⟨79, "DU/2008/271"⟩, ⟨80, "DU/2014/1417"⟩, ⟨81, "DU/2013/672"⟩, ⟨81, "DU/2004/1807"⟩, ⟨82, "DU/2014/1628"⟩, ⟨83, "DU/2014/1789"⟩, ⟨84, "DU/2012/404"⟩, ⟨85, "DU/2013/1235"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_277
