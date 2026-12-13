import PlLaw.Ext

/-! DU/1994/388: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1994_388
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1964/94" => .obowiazujacy
  | "DU/1974/142" => .obowiazujacy
  | "DU/1974/84" => .uchylony
  | "DU/1982/147" => .obowiazujacy
  | "DU/1985/99" => .uchylony
  | "DU/1987/165" => .uchylony
  | "DU/1989/108" => .uchylony
  | "DU/1989/178" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/57" => .uchylony
  | "DU/1990/19" => .uchylony
  | "DU/1990/190" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1991/127" => .uchylony
  | "DU/1991/446" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/496" => .obowiazujacy
  | "DU/1991/92" => .obowiazujacy
  | "DU/1992/128" => .uchylony
  | "DU/1993/212" => .obowiazujacy
  | "DU/1993/629" => .uchylony
  | "DU/1994/118" => .uchylony
  | "DU/1994/384" => .uchylony
  | "DU/1994/96" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/1964/93"⟩, ⟨55, "DU/1964/296"⟩, ⟨63, "DU/1964/93"⟩, ⟨107, "DU/1964/93"⟩, ⟨108, "DU/1964/94"⟩, ⟨108, "DU/1974/142"⟩, ⟨108, "DU/1982/147"⟩, ⟨108, "DU/1990/321"⟩, ⟨109, "DU/1989/178"⟩, ⟨109, "DU/1989/192"⟩, ⟨109, "DU/1990/198"⟩, ⟨109, "DU/1991/496"⟩, ⟨121, "DU/1982/147"⟩, ⟨121, "DU/1991/92"⟩, ⟨121, "DU/1991/496"⟩, ⟨122, "DU/1991/464"⟩, ⟨122, "DU/1993/212"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨109, "DU/1987/165"⟩, ⟨109, "DU/1989/57"⟩, ⟨109, "DU/1989/108"⟩, ⟨109, "DU/1990/19"⟩, ⟨109, "DU/1990/190"⟩, ⟨109, "DU/1974/84"⟩, ⟨122, "DU/1991/127"⟩, ⟨122, "DU/1991/446"⟩, ⟨122, "DU/1993/629"⟩, ⟨122, "DU/1994/96"⟩, ⟨122, "DU/1994/118"⟩, ⟨122, "DU/1994/384"⟩, ⟨122, "DU/1985/99"⟩, ⟨128, "DU/1992/128"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_388
