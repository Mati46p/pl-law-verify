import PlLaw.Ext

/-! DU/2009/753: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_753
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1963/169" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1978/130" => .obowiazujacy
  | "DU/1982/80" => .obowiazujacy
  | "DU/1984/272" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1985/91" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/75" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/2000/1156" => .uchylony
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/763" => .obowiazujacy
  | "DU/2003/2273" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/2507" => .obowiazujacy
  | "DU/2004/574" => .uchylony
  | "DU/2004/593" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2005/202" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1963/169"⟩, ⟨1, "DU/1978/130"⟩, ⟨2, "DU/1982/80"⟩, ⟨3, "DU/1984/272"⟩, ⟨4, "DU/1985/49"⟩, ⟨27, "DU/1985/91"⟩, ⟨39, "DU/1991/75"⟩, ⟨40, "DU/1991/131"⟩, ⟨41, "DU/1991/444"⟩, ⟨44, "DU/1995/713"⟩, ⟨54, "DU/1996/622"⟩, ⟨55, "DU/1997/602"⟩, ⟨58, "DU/1997/724"⟩, ⟨63, "DU/1998/578"⟩, ⟨65, "DU/2001/763"⟩, ⟨66, "DU/2001/1381"⟩, ⟨67, "DU/2003/2273"⟩, ⟨69, "DU/2004/593"⟩, ⟨72, "DU/2004/880"⟩, ⟨91, "DU/2004/2135"⟩, ⟨92, "DU/2004/2507"⟩, ⟨104, "DU/2005/202"⟩, ⟨107, "DU/2005/1485"⟩, ⟨118, "DU/1974/141"⟩, ⟨119, "DU/2008/1505"⟩, ⟨123, "DU/1974/141"⟩, ⟨129, "DU/1998/576"⟩, ⟨134, "DU/1960/168"⟩, ⟨146, "DU/2009/1240"⟩, ⟨147, "DU/2004/2135"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨64, "DU/2000/1156"⟩, ⟨68, "DU/2004/574"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_753
