import PlLaw.Ext

/-! DU/1991/75: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1991_75
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/117" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/122" => .uchylony
  | "DU/1992/450" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2007/1280" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨84, "DU/1974/141"⟩, ⟨106, "DU/1974/117"⟩, ⟨116, "DU/1998/1118"⟩, ⟨123, "DU/1998/1118"⟩, ⟨135, "DU/1998/1118"⟩, ⟨136, "DU/1998/1118"⟩, ⟨140, "DU/1998/1118"⟩, ⟨156, "DU/1998/1118"⟩, ⟨182, "DU/2004/593"⟩, ⟨183, "DU/2004/593"⟩, ⟨183, "DU/1998/1118"⟩, ⟨184, "DU/1960/168"⟩, ⟨217, "DU/1992/450"⟩, ⟨240, "DU/1997/602"⟩, ⟨252, "DU/2019/2019"⟩, ⟨260, "DU/2007/1280"⟩, ⟨285, "DU/1960/168"⟩, ⟨296, "DU/2003/873"⟩, ⟨297, "DU/2003/873"⟩, ⟨318, "DU/2010/1427"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨345, "DU/1982/122"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_75
