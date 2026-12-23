import PlLaw.Ext

/-! DU/2010/226: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_226
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2015/1513" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/1997/939"⟩, ⟨15, "DU/2005/1538"⟩, ⟨27, "DU/2000/1037"⟩, ⟨38, "DU/2005/1538"⟩, ⟨43, "DU/1997/939"⟩, ⟨46, "DU/2000/1037"⟩, ⟨49, "DU/1997/939"⟩, ⟨50, "DU/2005/1538"⟩, ⟨53, "DU/2016/996"⟩, ⟨85, "DU/2000/1037"⟩, ⟨99, "DU/2000/1037"⟩, ⟨103, "DU/1997/939"⟩, ⟨103, "DU/2005/1538"⟩, ⟨107, "DU/1997/939"⟩, ⟨110, "DU/2000/1037"⟩, ⟨112, "DU/2016/2259"⟩, ⟨118, "DU/2000/1037"⟩, ⟨132, "DU/1997/484"⟩, ⟨134, "DU/2016/996"⟩, ⟨140, "DU/2016/996"⟩, ⟨144, "DU/2016/996"⟩, ⟨145, "DU/1960/168"⟩, ⟨147, "DU/2005/1539"⟩, ⟨154, "DU/2016/996"⟩, ⟨170, "DU/1997/939"⟩, ⟨171, "DU/2016/2259"⟩, ⟨183, "DU/2000/1037"⟩, ⟨184, "DU/2016/996"⟩, ⟨184, "DU/2005/1538"⟩, ⟨184, "DU/2000/1037"⟩, ⟨191, "DU/2015/1513"⟩, ⟨192, "DU/2002/1270"⟩, ⟨194, "DU/2016/996"⟩, ⟨195, "DU/1960/168"⟩, ⟨198, "DU/2016/996"⟩, ⟨204, "DU/2005/1538"⟩, ⟨205, "DU/2005/1538"⟩, ⟨213, "DU/2016/996"⟩, ⟨214, "DU/2016/996"⟩, ⟨222, "DU/2016/996"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_226
