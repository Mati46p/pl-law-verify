import PlLaw.Ext

/-! DU/2009/753: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_753
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1963/169" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1984/272" => .obowiazujacy
  | "DU/1985/91" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2003/2273" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/2507" => .obowiazujacy
  | "DU/2004/574" => .uchylony
  | "DU/2008/1505" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/1963/169"⟩, ⟨2, "DU/1984/272"⟩, ⟨2, "DU/1991/131"⟩, ⟨2, "DU/1996/622"⟩, ⟨2, "DU/1998/578"⟩, ⟨2, "DU/2001/1381"⟩, ⟨2, "DU/2004/2507"⟩, ⟨30, "DU/1985/91"⟩, ⟨44, "DU/1991/444"⟩, ⟨66, "DU/1998/578"⟩, ⟨69, "DU/2001/1381"⟩, ⟨70, "DU/2003/2273"⟩, ⟨94, "DU/2004/2135"⟩, ⟨121, "DU/1974/141"⟩, ⟨122, "DU/2008/1505"⟩, ⟨126, "DU/1974/141"⟩, ⟨137, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2, "DU/2004/574"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_753
