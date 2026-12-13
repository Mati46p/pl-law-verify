import PlLaw.Ext

/-! DU/2005/1111: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_1111
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1987/127" => .uchylony
  | "DU/1991/493" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/1319" => .uchylony
  | "DU/2001/123" => .uchylony
  | "DU/2002/1396" => .uchylony
  | "DU/2003/1652" => .obowiazujacy
  | "DU/2003/513" => .uchylony
  | "DU/2003/804" => .uchylony
  | "DU/2004/27" => .uchylony
  | "DU/2004/2703" => .obowiazujacy
  | "DU/2004/891" => .obowiazujacy
  | "DU/2004/959" => .obowiazujacy
  | "DU/2005/1111" => .obowiazujacy
  | "DU/2005/60" => .uchylony
  | "DU/2005/727" => .obowiazujacy
  | "DU/2005/732" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨24, "DU/1964/93"⟩, ⟨87, "DU/1974/141"⟩, ⟨128, "DU/2004/2703"⟩, ⟨130, "DU/2005/1111"⟩, ⟨139, "DU/2003/1652"⟩, ⟨139, "DU/2004/891"⟩, ⟨139, "DU/2004/959"⟩, ⟨142, "DU/2005/727"⟩, ⟨142, "DU/1997/926"⟩, ⟨220, "DU/1991/493"⟩, ⟨221, "DU/1983/173"⟩, ⟨251, "DU/1991/493"⟩, ⟨252, "DU/2004/2703"⟩, ⟨268, "DU/1991/493"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨128, "DU/2004/27"⟩, ⟨130, "DU/2003/513"⟩, ⟨130, "DU/1987/127"⟩, ⟨139, "DU/2003/804"⟩, ⟨139, "DU/2000/1319"⟩, ⟨142, "DU/2005/60"⟩, ⟨142, "DU/2005/732"⟩, ⟨220, "DU/2001/123"⟩, ⟨221, "DU/2002/1396"⟩, ⟨225, "DU/2003/513"⟩, ⟨251, "DU/2001/123"⟩, ⟨252, "DU/2004/27"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_1111
