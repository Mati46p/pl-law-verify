import PlLaw.Ext

/-! DU/2007/1172: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_1172
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/408" => .uchylony
  | "DU/1991/75" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/681" => .obowiazujacy
  | "DU/1998/756" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2001/1050" => .uchylony
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/1382" => .obowiazujacy
  | "DU/2002/1661" => .obowiazujacy
  | "DU/2002/371" => .uchylony
  | "DU/2003/2215" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/533" => .uchylony
  | "DU/2005/1943" => .uchylony
  | "DU/2005/267" => .uchylony
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2006/1615" => .obowiazujacy
  | "DU/2007/318" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2007/792" => .obowiazujacy
  | "DU/2007/849" => .obowiazujacy
  | "DU/2007/89" => .uchylony
  | "DU/2007/922" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/2135"⟩, ⟨211, "DU/1991/75"⟩, ⟨212, "DU/2007/849"⟩, ⟨217, "DU/1995/439"⟩, ⟨218, "DU/1997/152"⟩, ⟨219, "DU/1997/681"⟩, ⟨219, "DU/1998/756"⟩, ⟨219, "DU/2001/1382"⟩, ⟨219, "DU/2003/2215"⟩, ⟨228, "DU/2001/1381"⟩, ⟨231, "DU/2002/1661"⟩, ⟨232, "DU/2006/1410"⟩, ⟨232, "DU/2007/590"⟩, ⟨233, "DU/2007/922"⟩, ⟨249, "DU/2006/1615"⟩, ⟨249, "DU/2007/318"⟩, ⟨249, "DU/2007/792"⟩, ⟨249, "DU/1999/636"⟩, ⟨260, "DU/2004/2135"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨211, "DU/2002/371"⟩, ⟨212, "DU/2007/89"⟩, ⟨212, "DU/1991/408"⟩, ⟨218, "DU/2005/1943"⟩, ⟨220, "DU/2001/1050"⟩, ⟨228, "DU/2004/533"⟩, ⟨249, "DU/2005/267"⟩, ⟨261, "DU/2001/1050"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_1172
