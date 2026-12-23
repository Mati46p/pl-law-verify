import PlLaw.Ext

/-! DU/2021/2490: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_2490
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1989/104" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2002/1674" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/504" => .obowiazujacy
  | "DU/2014/616" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/658" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1989/104"⟩, ⟨7, "DU/1991/351"⟩, ⟨8, "DU/1991/400"⟩, ⟨11, "DU/1991/400"⟩, ⟨12, "DU/1991/400"⟩, ⟨13, "DU/1991/400"⟩, ⟨52, "DU/1974/141"⟩, ⟨66, "DU/1974/141"⟩, ⟨71, "DU/2006/1410"⟩, ⟨74, "DU/2006/1410"⟩, ⟨74, "DU/1991/400"⟩, ⟨77, "DU/1974/141"⟩, ⟨79, "DU/1991/351"⟩, ⟨88, "DU/2014/616"⟩, ⟨89, "DU/2002/1674"⟩, ⟨95, "DU/1991/351"⟩, ⟨98, "DU/2023/658"⟩, ⟨99, "DU/1991/400"⟩, ⟨109, "DU/1991/351"⟩, ⟨110, "DU/2002/1679"⟩, ⟨113, "DU/1999/636"⟩, ⟨121, "DU/1998/1118"⟩, ⟨135, "DU/1991/351"⟩, ⟨160, "DU/1960/168"⟩, ⟨178, "DU/1994/214"⟩, ⟨182, "DU/1998/1118"⟩, ⟨188, "DU/1998/1118"⟩, ⟨201, "DU/1997/553"⟩, ⟨203, "DU/1991/400"⟩, ⟨217, "DU/2023/1234"⟩, ⟨266, "DU/1991/351"⟩, ⟨277, "DU/2009/1240"⟩, ⟨284, "DU/2009/504"⟩, ⟨304, "DU/1989/104"⟩, ⟨320, "DU/1991/351"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_2490
