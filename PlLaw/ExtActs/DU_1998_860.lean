import PlLaw.Ext

/-! DU/1998/860: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1998_860
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/214" => .obowiazujacy
  | "DU/1988/132" => .obowiazujacy
  | "DU/1989/178" => .obowiazujacy
  | "DU/1989/24" => .uchylony
  | "DU/1990/121" => .obowiazujacy
  | "DU/1990/180" => .uchylony
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/422" => .uchylony
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/461" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1995/163" => .uchylony
  | "DU/1995/17" => .uchylony
  | "DU/1995/515" => .obowiazujacy
  | "DU/1995/640" => .obowiazujacy
  | "DU/1996/269" => .obowiazujacy
  | "DU/1996/402" => .uchylony
  | "DU/1996/491" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/775" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/443" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/604" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/943" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨47, "DU/1982/214"⟩, ⟨47, "DU/1984/187"⟩, ⟨47, "DU/1988/132"⟩, ⟨47, "DU/1989/178"⟩, ⟨47, "DU/1990/121"⟩, ⟨47, "DU/1991/234"⟩, ⟨47, "DU/1991/400"⟩, ⟨47, "DU/1991/425"⟩, ⟨47, "DU/1992/254"⟩, ⟨47, "DU/1992/451"⟩, ⟨47, "DU/1994/704"⟩, ⟨47, "DU/1995/640"⟩, ⟨47, "DU/1996/496"⟩, ⟨47, "DU/1997/604"⟩, ⟨47, "DU/1997/943"⟩, ⟨50, "DU/1991/461"⟩, ⟨50, "DU/1992/254"⟩, ⟨50, "DU/1994/214"⟩, ⟨50, "DU/1995/515"⟩, ⟨50, "DU/1996/269"⟩, ⟨50, "DU/1996/496"⟩, ⟨50, "DU/1996/775"⟩, ⟨50, "DU/1997/554"⟩, ⟨50, "DU/1997/943"⟩, ⟨55, "DU/1996/491"⟩, ⟨55, "DU/1997/943"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1997/443"⟩, ⟨47, "DU/1989/24"⟩, ⟨47, "DU/1996/402"⟩, ⟨47, "DU/1997/882"⟩, ⟨50, "DU/1990/180"⟩, ⟨50, "DU/1991/422"⟩, ⟨50, "DU/1995/17"⟩, ⟨50, "DU/1995/163"⟩, ⟨50, "DU/1997/153"⟩, ⟨50, "DU/1997/443"⟩, ⟨52, "DU/1997/443"⟩, ⟨55, "DU/1997/443"⟩, ⟨56, "DU/1997/443"⟩, ⟨58, "DU/1997/443"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1998_860
