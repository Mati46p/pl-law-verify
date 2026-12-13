import PlLaw.Ext

/-! DU/2005/1418: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_1418
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1983/207" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/176" => .uchylony
  | "DU/2000/959" => .obowiazujacy
  | "DU/2000/960" => .uchylony
  | "DU/2002/1397" => .uchylony
  | "DU/2004/1514" => .uchylony
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/2532" => .uchylony
  | "DU/2004/2603" => .uchylony
  | "DU/2004/2722" => .obowiazujacy
  | "DU/2004/2782" => .obowiazujacy
  | "DU/2004/39" => .uchylony
  | "DU/2005/1087" => .obowiazujacy
  | "DU/2005/1199" => .obowiazujacy
  | "DU/2005/399" => .uchylony
  | "DU/2005/60" => .uchylony
  | "DU/2005/727" => .obowiazujacy
  | "DU/2005/732" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨41, "DU/2004/2782"⟩, ⟨41, "DU/2005/1087"⟩, ⟨41, "DU/1997/741"⟩, ⟨58, "DU/1997/741"⟩, ⟨62, "DU/1997/741"⟩, ⟨76, "DU/1997/741"⟩, ⟨82, "DU/1997/741"⟩, ⟨96, "DU/1997/741"⟩, ⟨98, "DU/1997/741"⟩, ⟨107, "DU/2005/727"⟩, ⟨107, "DU/2005/1199"⟩, ⟨107, "DU/1997/926"⟩, ⟨113, "DU/1997/741"⟩, ⟨125, "DU/1964/93"⟩, ⟨141, "DU/1960/168"⟩, ⟨142, "DU/2004/1546"⟩, ⟨142, "DU/2005/1199"⟩, ⟨142, "DU/1983/207"⟩, ⟨143, "DU/1991/350"⟩, ⟨144, "DU/1996/561"⟩, ⟨145, "DU/2005/1199"⟩, ⟨145, "DU/2000/959"⟩, ⟨149, "DU/2004/2722"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨41, "DU/2004/2603"⟩, ⟨107, "DU/2005/60"⟩, ⟨107, "DU/2005/732"⟩, ⟨142, "DU/2004/1514"⟩, ⟨143, "DU/2000/176"⟩, ⟨144, "DU/2002/1397"⟩, ⟨145, "DU/2005/399"⟩, ⟨146, "DU/2004/2532"⟩, ⟨146, "DU/2000/960"⟩, ⟨149, "DU/2004/39"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_1418
