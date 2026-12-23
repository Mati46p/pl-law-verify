import PlLaw.Ext

/-! DU/2011/529: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_529
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1978/130" => .obowiazujacy
  | "DU/1992/450" => .obowiazujacy
  | "DU/1993/249" => .uchylony
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/636" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨39, "DU/1992/450"⟩, ⟨39, "DU/1978/130"⟩, ⟨126, "DU/1960/168"⟩, ⟨127, "DU/1960/168"⟩, ⟨184, "DU/2009/100"⟩, ⟨195, "DU/2001/636"⟩, ⟨199, "DU/2009/1240"⟩, ⟨314, "DU/2018/646"⟩, ⟨321, "DU/2001/1148"⟩, ⟨335, "DU/1974/141"⟩, ⟨336, "DU/2008/1505"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨340, "DU/1993/249"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_529
