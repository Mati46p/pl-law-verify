import PlLaw.Ext

/-! DU/1993/212: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1993_212
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1984/185" => .uchylony
  | "DU/1985/60" => .obowiazujacy
  | "DU/1985/99" => .uchylony
  | "DU/1988/132" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/178" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/99" => .uchylony
  | "DU/1990/149" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/504" => .uchylony
  | "DU/1990/505" => .obowiazujacy
  | "DU/1991/127" => .uchylony
  | "DU/1991/128" => .uchylony
  | "DU/1991/179" => .obowiazujacy
  | "DU/1991/321" => .uchylony
  | "DU/1991/332" => .uchylony
  | "DU/1991/446" => .uchylony
  | "DU/1991/452" => .uchylony
  | "DU/1991/457" => .uchylony
  | "DU/1991/460" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | "DU/1993/127" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1985/60"⟩, ⟨0, "DU/1988/132"⟩, ⟨0, "DU/1989/192"⟩, ⟨0, "DU/1990/198"⟩, ⟨11, "DU/1989/178"⟩, ⟨11, "DU/1989/192"⟩, ⟨11, "DU/1990/198"⟩, ⟨11, "DU/1990/505"⟩, ⟨12, "DU/1991/464"⟩, ⟨13, "DU/1990/198"⟩, ⟨13, "DU/1991/179"⟩, ⟨13, "DU/1993/127"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1991/332"⟩, ⟨11, "DU/1989/99"⟩, ⟨11, "DU/1984/185"⟩, ⟨12, "DU/1991/127"⟩, ⟨12, "DU/1991/446"⟩, ⟨12, "DU/1985/99"⟩, ⟨13, "DU/1988/324"⟩, ⟨13, "DU/1990/149"⟩, ⟨13, "DU/1990/504"⟩, ⟨13, "DU/1991/128"⟩, ⟨13, "DU/1991/321"⟩, ⟨13, "DU/1991/452"⟩, ⟨13, "DU/1991/457"⟩, ⟨13, "DU/1991/460"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1993_212
