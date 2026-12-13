import PlLaw.Ext

/-! DU/1997/24: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_24
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1962/48" => .uchylony
  | "DU/1983/173" => .obowiazujacy
  | "DU/1985/170" => .uchylony
  | "DU/1985/99" => .uchylony
  | "DU/1989/192" => .obowiazujacy
  | "DU/1990/198" => .obowiazujacy
  | "DU/1991/127" => .uchylony
  | "DU/1991/194" => .uchylony
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/446" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/493" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/212" => .obowiazujacy
  | "DU/1993/629" => .uchylony
  | "DU/1994/118" => .uchylony
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/384" => .uchylony
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/415" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1994/601" => .uchylony
  | "DU/1994/96" => .uchylony
  | "DU/1996/175" => .uchylony
  | "DU/1996/33" => .uchylony
  | "DU/1996/402" => .uchylony
  | "DU/1996/405" => .uchylony
  | "DU/1996/409" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/704" => .obowiazujacy
  | "DU/1996/775" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨16, "DU/1991/493"⟩, ⟨16, "DU/1994/591"⟩, ⟨16, "DU/1996/407"⟩, ⟨150, "DU/1991/464"⟩, ⟨150, "DU/1992/254"⟩, ⟨150, "DU/1994/3"⟩, ⟨150, "DU/1994/163"⟩, ⟨153, "DU/1983/173"⟩, ⟨153, "DU/1989/192"⟩, ⟨153, "DU/1990/198"⟩, ⟨153, "DU/1990/322"⟩, ⟨153, "DU/1996/496"⟩, ⟨164, "DU/1991/464"⟩, ⟨164, "DU/1993/212"⟩, ⟨164, "DU/1994/388"⟩, ⟨164, "DU/1995/486"⟩, ⟨164, "DU/1996/496"⟩, ⟨164, "DU/1996/775"⟩, ⟨165, "DU/1991/31"⟩, ⟨165, "DU/1991/444"⟩, ⟨165, "DU/1992/86"⟩, ⟨165, "DU/1994/600"⟩, ⟨165, "DU/1996/409"⟩, ⟨165, "DU/1996/704"⟩, ⟨166, "DU/1991/493"⟩, ⟨166, "DU/1994/591"⟩, ⟨166, "DU/1996/407"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨150, "DU/1991/194"⟩, ⟨150, "DU/1996/175"⟩, ⟨150, "DU/1996/402"⟩, ⟨150, "DU/1985/170"⟩, ⟨153, "DU/1962/48"⟩, ⟨164, "DU/1991/127"⟩, ⟨164, "DU/1991/446"⟩, ⟨164, "DU/1993/629"⟩, ⟨164, "DU/1994/96"⟩, ⟨164, "DU/1994/118"⟩, ⟨164, "DU/1994/384"⟩, ⟨164, "DU/1994/415"⟩, ⟨164, "DU/1994/601"⟩, ⟨164, "DU/1996/33"⟩, ⟨164, "DU/1996/405"⟩, ⟨164, "DU/1985/99"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_24
