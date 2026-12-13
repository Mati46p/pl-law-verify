import PlLaw.Ext

/-! DU/1997/569: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_569
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/267" => .uchylony
  | "DU/1984/268" => .obowiazujacy
  | "DU/1986/1" => .uchylony
  | "DU/1989/190" => .obowiazujacy
  | "DU/1990/206" => .obowiazujacy
  | "DU/1990/390" => .obowiazujacy
  | "DU/1990/506" => .uchylony
  | "DU/1990/58" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/422" => .uchylony
  | "DU/1992/321" => .uchylony
  | "DU/1992/84" => .obowiazujacy
  | "DU/1993/60" => .uchylony
  | "DU/1994/339" => .uchylony
  | "DU/1994/516" => .uchylony
  | "DU/1995/1" => .uchylony
  | "DU/1995/17" => .uchylony
  | "DU/1995/681" => .obowiazujacy
  | "DU/1996/459" => .uchylony
  | "DU/1996/461" => .obowiazujacy
  | "DU/1996/636" => .uchylony
  | "DU/1996/687" => .uchylony
  | "DU/1997/128" => .uchylony
  | "DU/1997/153" => .uchylony
  | "DU/1997/255" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1995/681"⟩, ⟨44, "DU/1984/268"⟩, ⟨44, "DU/1989/190"⟩, ⟨44, "DU/1990/206"⟩, ⟨44, "DU/1990/390"⟩, ⟨44, "DU/1991/24"⟩, ⟨44, "DU/1991/350"⟩, ⟨44, "DU/1992/84"⟩, ⟨44, "DU/1996/461"⟩, ⟨45, "DU/1994/265"⟩, ⟨83, "DU/1997/255"⟩, ⟨83, "DU/1997/403"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1995/17"⟩, ⟨44, "DU/1982/267"⟩, ⟨44, "DU/1986/1"⟩, ⟨44, "DU/1990/58"⟩, ⟨44, "DU/1990/506"⟩, ⟨44, "DU/1991/422"⟩, ⟨44, "DU/1992/321"⟩, ⟨44, "DU/1994/339"⟩, ⟨44, "DU/1994/516"⟩, ⟨44, "DU/1995/17"⟩, ⟨44, "DU/1996/636"⟩, ⟨44, "DU/1996/687"⟩, ⟨44, "DU/1997/153"⟩, ⟨45, "DU/1993/60"⟩, ⟨45, "DU/1996/459"⟩, ⟨45, "DU/1996/687"⟩, ⟨45, "DU/1997/153"⟩, ⟨45, "DU/1990/506"⟩, ⟨83, "DU/1997/128"⟩, ⟨83, "DU/1997/153"⟩, ⟨83, "DU/1995/1"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_569
