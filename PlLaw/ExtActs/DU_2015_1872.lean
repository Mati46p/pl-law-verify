import PlLaw.Ext

/-! DU/2015/1872: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1872
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/59" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1982/228" => .uchylony
  | "DU/1991/425" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2011/631" => .uchylony
  | "DU/2014/191" => .uchylony
  | "DU/2014/382" => .uchylony
  | "DU/2015/1418" => .obowiazujacy
  | "DU/2015/163" => .uchylony
  | "DU/2015/1707" => .obowiazujacy
  | "DU/2015/583" => .uchylony
  | "DU/2015/748" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨71, "DU/2015/1418"⟩, ⟨71, "DU/2015/1707"⟩, ⟨77, "DU/1964/59"⟩, ⟨96, "DU/1991/425"⟩, ⟨132, "DU/1982/19"⟩, ⟨133, "DU/1982/19"⟩, ⟨162, "DU/2004/593"⟩, ⟨238, "DU/1982/19"⟩, ⟨265, "DU/2004/593"⟩, ⟨414, "DU/1998/1118"⟩, ⟨417, "DU/2004/593"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨71, "DU/2014/382"⟩, ⟨71, "DU/1982/228"⟩, ⟨77, "DU/2015/583"⟩, ⟨132, "DU/2014/191"⟩, ⟨162, "DU/2015/163"⟩, ⟨414, "DU/2015/748"⟩, ⟨431, "DU/1982/228"⟩, ⟨432, "DU/1982/228"⟩, ⟨433, "DU/2011/631"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1872
