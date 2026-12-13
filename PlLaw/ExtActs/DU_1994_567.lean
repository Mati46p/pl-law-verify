import PlLaw.Ext

/-! DU/1994/567: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1994_567
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1981/122" => .obowiazujacy
  | "DU/1985/99" => .uchylony
  | "DU/1989/10" => .obowiazujacy
  | "DU/1990/298" => .uchylony
  | "DU/1990/464" => .uchylony
  | "DU/1991/127" => .uchylony
  | "DU/1991/253" => .uchylony
  | "DU/1991/329" => .obowiazujacy
  | "DU/1991/373" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/446" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/480" => .uchylony
  | "DU/1991/80" => .uchylony
  | "DU/1992/27" => .uchylony
  | "DU/1992/455" => .uchylony
  | "DU/1993/212" => .obowiazujacy
  | "DU/1993/629" => .uchylony
  | "DU/1993/82" => .obowiazujacy
  | "DU/1994/118" => .uchylony
  | "DU/1994/201" => .uchylony
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/368" => .uchylony
  | "DU/1994/369" => .uchylony
  | "DU/1994/384" => .uchylony
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/415" => .uchylony
  | "DU/1994/547" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/1991/329"⟩, ⟨5, "DU/1991/444"⟩, ⟨5, "DU/1991/464"⟩, ⟨5, "DU/1993/82"⟩, ⟨5, "DU/1993/280"⟩, ⟨5, "DU/1994/3"⟩, ⟨5, "DU/1994/547"⟩, ⟨5, "DU/1981/122"⟩, ⟨22, "DU/1993/82"⟩, ⟨22, "DU/1989/10"⟩, ⟨27, "DU/1991/373"⟩, ⟨27, "DU/1991/464"⟩, ⟨27, "DU/1993/212"⟩, ⟨27, "DU/1994/388"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨5, "DU/1991/80"⟩, ⟨5, "DU/1994/368"⟩, ⟨22, "DU/1992/27"⟩, ⟨27, "DU/1990/464"⟩, ⟨27, "DU/1992/455"⟩, ⟨27, "DU/1994/201"⟩, ⟨27, "DU/1994/369"⟩, ⟨27, "DU/1994/384"⟩, ⟨27, "DU/1991/127"⟩, ⟨27, "DU/1991/446"⟩, ⟨27, "DU/1993/629"⟩, ⟨27, "DU/1994/96"⟩, ⟨27, "DU/1994/118"⟩, ⟨27, "DU/1994/415"⟩, ⟨27, "DU/1985/99"⟩, ⟨37, "DU/1990/298"⟩, ⟨37, "DU/1991/253"⟩, ⟨37, "DU/1991/480"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_567
