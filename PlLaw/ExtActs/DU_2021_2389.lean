import PlLaw.Ext

/-! DU/2021/2389: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_2389
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/340" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨10, "DU/1997/43"⟩, ⟨14, "DU/2003/721"⟩, ⟨15, "DU/1997/741"⟩, ⟨15, "DU/2003/717"⟩, ⟨17, "DU/2019/2019"⟩, ⟨22, "DU/1993/211"⟩, ⟨41, "DU/2009/1240"⟩, ⟨42, "DU/2009/1240"⟩, ⟨45, "DU/2009/1240"⟩, ⟨47, "DU/1998/576"⟩, ⟨56, "DU/2015/978"⟩, ⟨62, "DU/1994/414"⟩, ⟨63, "DU/2008/1227"⟩, ⟨69, "DU/2000/1037"⟩, ⟨96, "DU/1997/43"⟩, ⟨114, "DU/2008/1227"⟩, ⟨116, "DU/2005/1399"⟩, ⟨119, "DU/2003/1568"⟩, ⟨123, "DU/2004/880"⟩, ⟨125, "DU/2002/1112"⟩, ⟨135, "DU/1989/163"⟩, ⟨135, "DU/2003/717"⟩, ⟨152, "DU/2003/789"⟩, ⟨153, "DU/2009/340"⟩, ⟨154, "DU/2010/675"⟩, ⟨155, "DU/2008/1227"⟩, ⟨157, "DU/1985/60"⟩, ⟨158, "DU/1994/414"⟩, ⟨159, "DU/1997/741"⟩, ⟨161, "DU/2003/717"⟩, ⟨164, "DU/1994/414"⟩, ⟨167, "DU/2002/1270"⟩, ⟨172, "DU/1960/168"⟩, ⟨173, "DU/1960/168"⟩, ⟨175, "DU/2008/1227"⟩, ⟨180, "DU/1997/741"⟩, ⟨182, "DU/1960/168"⟩, ⟨191, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_2389
