import PlLaw.Ext

/-! DU/2002/365: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_365
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1961/318" => .uchylony
  | "DU/1966/151" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1990/344" => .uchylony
  | "DU/1991/442" => .uchylony
  | "DU/1993/50" => .uchylony
  | "DU/1997/117" => .uchylony
  | "DU/1997/449" => .uchylony
  | "DU/1997/739" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/577" => .uchylony
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/483" => .uchylony
  | "DU/1999/802" => .uchylony
  | "DU/1999/930" => .obowiazujacy
  | "DU/2000/1216" => .uchylony
  | "DU/2000/1250" => .obowiazujacy
  | "DU/2001/1352" => .uchylony
  | "DU/2001/1545" => .obowiazujacy
  | "DU/2001/628" => .uchylony
  | "DU/2001/811" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨31, "DU/1966/151"⟩, ⟨34, "DU/1985/60"⟩, ⟨64, "DU/1997/939"⟩, ⟨65, "DU/1997/943"⟩, ⟨69, "DU/1998/887"⟩, ⟨115, "DU/1999/930"⟩, ⟨119, "DU/2000/1250"⟩, ⟨127, "DU/2001/811"⟩, ⟨131, "DU/2001/1545"⟩, ⟨135, "DU/1997/926"⟩, ⟨138, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨20, "DU/1997/117"⟩, ⟨21, "DU/1997/117"⟩, ⟨28, "DU/1961/318"⟩, ⟨37, "DU/1990/344"⟩, ⟨38, "DU/1991/442"⟩, ⟨39, "DU/1993/50"⟩, ⟨40, "DU/1997/117"⟩, ⟨62, "DU/1997/449"⟩, ⟨63, "DU/1997/739"⟩, ⟨68, "DU/1998/577"⟩, ⟨70, "DU/1998/1014"⟩, ⟨73, "DU/1999/802"⟩, ⟨118, "DU/2000/1216"⟩, ⟨126, "DU/2001/628"⟩, ⟨128, "DU/2001/1352"⟩, ⟨153, "DU/1999/483"⟩, ⟨158, "DU/1997/117"⟩, ⟨167, "DU/1997/117"⟩, ⟨178, "DU/1997/117"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_365
