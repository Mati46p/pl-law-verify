import PlLaw.Ext

/-! DU/2019/1571: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1571
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/59" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2017/1089"⟩, ⟨157, "DU/1960/168"⟩, ⟨262, "DU/1960/168"⟩, ⟨275, "DU/1990/95"⟩, ⟨275, "DU/2017/1089"⟩, ⟨276, "DU/1992/86"⟩, ⟨276, "DU/2017/1089"⟩, ⟨277, "DU/1994/591"⟩, ⟨280, "DU/1995/59"⟩, ⟨281, "DU/1998/578"⟩, ⟨281, "DU/2017/1089"⟩, ⟨282, "DU/1998/576"⟩, ⟨282, "DU/2017/1089"⟩, ⟨283, "DU/2006/1119"⟩, ⟨286, "DU/2006/1592"⟩, ⟨289, "DU/2007/331"⟩, ⟨290, "DU/2016/2259"⟩, ⟨299, "DU/1974/141"⟩, ⟨300, "DU/1974/141"⟩, ⟨301, "DU/2008/1505"⟩, ⟨311, "DU/1974/141"⟩, ⟨441, "DU/1990/95"⟩, ⟨441, "DU/1998/578"⟩, ⟨441, "DU/2007/331"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1571
