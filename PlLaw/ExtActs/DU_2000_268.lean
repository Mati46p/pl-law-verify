import PlLaw.Ext

/-! DU/2000/268: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_268
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1980/111" => .uchylony
  | "DU/1980/26" => .uchylony
  | "DU/1982/289" => .uchylony
  | "DU/1982/55" => .uchylony
  | "DU/1983/185" => .uchylony
  | "DU/1984/183" => .uchylony
  | "DU/1987/123" => .obowiazujacy
  | "DU/1989/107" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1991/513" => .uchylony
  | "DU/1994/593" => .obowiazujacy
  | "DU/1995/1" => .uchylony
  | "DU/1995/368" => .uchylony
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/643" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/944" => .uchylony
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/577" => .uchylony
  | "DU/1999/778" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1986/228"⟩, ⟨0, "DU/1987/123"⟩, ⟨0, "DU/1987/186"⟩, ⟨0, "DU/1989/107"⟩, ⟨0, "DU/1990/201"⟩, ⟨0, "DU/1994/593"⟩, ⟨0, "DU/1996/189"⟩, ⟨0, "DU/1996/496"⟩, ⟨0, "DU/1997/471"⟩, ⟨0, "DU/1997/926"⟩, ⟨0, "DU/1998/1126"⟩, ⟨0, "DU/1960/168"⟩, ⟨3, "DU/1999/778"⟩, ⟨3, "DU/2000/136"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1980/26"⟩, ⟨0, "DU/1980/111"⟩, ⟨0, "DU/1982/55"⟩, ⟨0, "DU/1982/289"⟩, ⟨0, "DU/1983/185"⟩, ⟨0, "DU/1984/183"⟩, ⟨0, "DU/1991/442"⟩, ⟨0, "DU/1991/513"⟩, ⟨0, "DU/1995/1"⟩, ⟨0, "DU/1995/368"⟩, ⟨0, "DU/1997/643"⟩, ⟨0, "DU/1997/944"⟩, ⟨3, "DU/1998/577"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_268
